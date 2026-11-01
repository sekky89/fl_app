import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:fl_app/infrastructure/api/runtime/api_request_cancellation.dart';
import 'package:fl_app/infrastructure/api/runtime/api_transport_exception.dart';
import 'package:flutter/foundation.dart' show immutable;

/// One application-issued update identity within an authentication lifetime.
@immutable
final class ApiRequestIdentity {
  /// Does not issue or replace the application's logical request ID.
  const ApiRequestIdentity({required this.authenticationGeneration, required this.logicalRequestId});

  /// Authentication lifetime that owns this request.
  final int authenticationGeneration;

  /// Stable identity retained for explicit retries of the same operation.
  final String logicalRequestId;

  @override
  bool operator ==(Object other) =>
      other is ApiRequestIdentity &&
      authenticationGeneration == other.authenticationGeneration &&
      logicalRequestId == other.logicalRequestId;

  @override
  int get hashCode => Object.hash(authenticationGeneration, logicalRequestId);
}

/// Detached transport input with credential headers excluded from comparison.
final class ApiRequestSnapshot {
  /// Rejects bodies that cannot be replayed from a detached in-memory value.
  factory ApiRequestSnapshot({
    required String method,
    required Uri target,
    required Object? body,
    Map<String, Object?> headers = const {},
  }) {
    final detached = _snapshot(body);
    final wireHeaders = <String, Object?>{
      for (final entry in headers.entries)
        entry.key.toLowerCase(): entry.value is Iterable
            ? List<String>.unmodifiable((entry.value! as Iterable).map((value) => value.toString()))
            : entry.value?.toString(),
    };
    final semanticHeaders = <String, Object?>{};
    for (final entry in wireHeaders.entries) {
      final name = entry.key.toLowerCase();
      if (!_excludedHeaders.contains(name)) semanticHeaders[name] = _snapshot(entry.value);
    }
    final canonicalQuery = <String, Object?>{
      for (final key in target.queryParametersAll.keys) key: target.queryParametersAll[key],
    };
    final fingerprint = jsonEncode(
      _canonical([
        method.toUpperCase(),
        target.replace(query: '').toString(),
        canonicalQuery,
        semanticHeaders,
        if (detached is Uint8List) ['bytes', base64Encode(detached)] else ['value', detached],
      ]),
    );
    return ApiRequestSnapshot._(detached, fingerprint, Map.unmodifiable(wireHeaders));
  }

  const ApiRequestSnapshot._(this._body, this.fingerprint, this.headers);

  /// Detached header values matching their wire representation.
  final Map<String, Object?> headers;
  final Object? _body;

  /// Private comparison value, never suitable for diagnostic output.
  final String fingerprint;

  /// Produces detached transport data, including a fresh copy of binary input.
  Object? get body => _snapshot(_body);
}

const _excludedHeaders = {
  'authorization',
  'cookie',
  'set-cookie',
  'x-api-key',
  'proxy-authorization',
  'idempotency-key',
  'traceparent',
  'tracestate',
  'x-request-id',
  'x-correlation-id',
  'date',
  'content-length',
  'transfer-encoding',
};

Object? _snapshot(Object? value) {
  if (value == null || value is String || value is bool || value is int) return value;
  if (value is double && value.isFinite) return value;
  if (value is Uint8List) return Uint8List.fromList(value);
  if (value is List) return List<Object?>.unmodifiable(value.map(_snapshot));
  if (value is Map && value.keys.every((key) => key is String)) {
    return Map<String, Object?>.unmodifiable({
      for (final entry in value.entries) entry.key as String: _snapshot(entry.value),
    });
  }
  throw const ApiTransportException(ApiTransportFailureKind.requestSnapshotUnsupported);
}

Object? _canonical(Object? value) {
  if (value is Map<String, Object?>) {
    final keys = value.keys.toList()..sort();
    return {for (final key in keys) key: _canonical(value[key])};
  }
  if (value is List) return value.map(_canonical).toList();
  return value;
}

/// Shared execution boundary, independently replaceable in transport tests.
abstract interface class ApiRequestCoordinator {
  /// Shares in-flight work, while keeping each caller's wait independently cancellable.
  Future<T> execute<T>({
    required ApiRequestIdentity identity,
    required ApiRequestSnapshot snapshot,
    required Future<T> Function(ApiRequestCancellation cancellation) send,
    ApiRequestCancellation? ownerCancellation,
    ApiRequestCancellation? waiterCancellation,
  });

  /// Cancels all shared work belonging to an ended authentication lifetime.
  void cancelGeneration(int generation);

  /// Cancels outstanding work and rejects future use.
  void dispose();
}

/// In-memory registry: completion results and request bodies are not cached.
final class InMemoryApiRequestCoordinator implements ApiRequestCoordinator {
  final Map<ApiRequestIdentity, _PendingRequest> _pending = {};
  bool _disposed = false;

  @override
  Future<T> execute<T>({
    required ApiRequestIdentity identity,
    required ApiRequestSnapshot snapshot,
    required Future<T> Function(ApiRequestCancellation cancellation) send,
    ApiRequestCancellation? ownerCancellation,
    ApiRequestCancellation? waiterCancellation,
  }) {
    if (_disposed || (waiterCancellation?.isCancelled ?? false)) {
      return Future.error(const ApiTransportException(ApiTransportFailureKind.cancelled));
    }
    var entry = _pending[identity];
    if (entry != null && entry.fingerprint != snapshot.fingerprint) {
      return Future.error(const ApiTransportException(ApiTransportFailureKind.requestIdentityConflict));
    }
    if (entry == null) {
      entry = _PendingRequest(snapshot.fingerprint, ApiRequestCancellationScope(parent: ownerCancellation));
      _pending[identity] = entry;
      final current = entry;
      // Register before invoking send, including synchronous/re-entrant callers.
      unawaited(_run(identity, current, send));
    }
    return _waitFor(entry.result.future, waiterCancellation).then((value) => value as T);
  }

  Future<void> _run<T>(
    ApiRequestIdentity identity,
    _PendingRequest entry,
    Future<T> Function(ApiRequestCancellation cancellation) send,
  ) async {
    try {
      if (entry.scope.isCancelled) throw const ApiTransportException(ApiTransportFailureKind.cancelled);
      final result = await _waitFor(Future<T>.sync(() => send(entry.scope.cancellation)), entry.scope.cancellation);
      entry.result.complete(result);
    } on Object catch (error, stackTrace) {
      entry.result.completeError(error, stackTrace);
    } finally {
      if (identical(_pending[identity], entry)) _pending.remove(identity);
      entry.scope.dispose();
    }
  }

  @override
  void cancelGeneration(int generation) {
    for (final entry in _pending.entries.toList()) {
      if (entry.key.authenticationGeneration == generation) entry.value.scope.cancel();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    for (final entry in _pending.values.toList()) {
      entry.scope.cancel();
    }
  }
}

final class _PendingRequest {
  _PendingRequest(this.fingerprint, this.scope);
  final String fingerprint;
  final ApiRequestCancellationScope scope;
  final Completer<Object?> result = Completer<Object?>();
}

Future<T> _waitFor<T>(Future<T> result, ApiRequestCancellation? cancellation) async {
  if (cancellation == null) return await result;
  final cancelled = Completer<T>();
  final remove = cancellation.addListener(() {
    if (!cancelled.isCompleted) cancelled.completeError(const ApiTransportException(ApiTransportFailureKind.cancelled));
  });
  try {
    return await Future.any([result, cancelled.future]);
  } finally {
    remove();
  }
}
