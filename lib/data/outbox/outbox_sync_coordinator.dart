// Constructor parameters intentionally initialize mutable scheduling state after validation.
// ignore_for_file: prefer_initializing_formals

import 'dart:async';
import 'dart:math' as math;

import 'package:clock/clock.dart';
import 'package:fl_app/domain/outbox/outbox_operation.dart';
import 'package:fl_app/domain/outbox/outbox_repository.dart';
import 'package:fl_app/domain/outbox/outbox_retry_policy.dart';
import 'package:fl_app/domain/outbox/outbox_sender.dart';
import 'package:fl_app/domain/outbox/outbox_sync_trigger.dart';
import 'package:fl_app/domain/observability/app_observability.dart';

abstract interface class OutboxScheduledWake {
  void cancel();
}

abstract interface class OutboxWakeScheduler {
  OutboxScheduledWake schedule(Duration delay, void Function() callback);
}

typedef OutboxJitterSource = double Function();

final math.Random _outboxJitterRandom = math.Random();

double _nextOutboxJitter() => _outboxJitterRandom.nextDouble();

final class TimerOutboxWakeScheduler implements OutboxWakeScheduler {
  const TimerOutboxWakeScheduler();

  @override
  OutboxScheduledWake schedule(Duration delay, void Function() callback) => _TimerScheduledWake(Timer(delay, callback));
}

final class _TimerScheduledWake implements OutboxScheduledWake {
  _TimerScheduledWake(this._timer);

  final Timer _timer;

  @override
  void cancel() => _timer.cancel();
}

final class OutboxSyncSummary {
  const OutboxSyncSummary({this.succeeded = 0, this.scheduledForRetry = 0, this.failed = 0, this.conflicted = 0});

  final int succeeded;
  final int scheduledForRetry;
  final int failed;
  final int conflicted;

  OutboxSyncSummary operator +(OutboxSyncSummary other) => OutboxSyncSummary(
    succeeded: succeeded + other.succeeded,
    scheduledForRetry: scheduledForRetry + other.scheduledForRetry,
    failed: failed + other.failed,
    conflicted: conflicted + other.conflicted,
  );
}

/// Login-session-scoped coordinator for one user's durable outbox.
///
/// Connectivity and lifecycle notifications only wake this coordinator. The
/// [OutboxSender] result remains the source of truth for reachability and retry.
final class OutboxSyncCoordinator {
  OutboxSyncCoordinator({
    required this.userId,
    required OutboxRepository repository,
    required OutboxSender sender,
    required OutboxRetryPolicyRegistry retryPolicies,
    OutboxSyncTrigger trigger = const NoOpOutboxSyncTrigger(),
    Clock? clock,
    OutboxWakeScheduler scheduler = const TimerOutboxWakeScheduler(),
    AppLogger? logger,
    AppPerformanceLogger? performanceLogger,
    OutboxJitterSource jitterSource = _nextOutboxJitter,
    this.batchSize = 20,
  }) : _repository = repository,
       _sender = sender,
       _retryPolicies = retryPolicies,
       _trigger = trigger,
       _clock = clock ?? const Clock(),
       _scheduler = scheduler,
       _logger = logger,
       _performanceLogger = performanceLogger,
       _jitterSource = jitterSource {
    if (userId.isEmpty) throw ArgumentError.value(userId, 'userId', 'must not be empty');
    if (batchSize < 1) throw ArgumentError.value(batchSize, 'batchSize', 'must be at least one');
  }

  final String userId;
  final int batchSize;
  final OutboxRepository _repository;
  final OutboxSender _sender;
  final OutboxRetryPolicyRegistry _retryPolicies;
  final OutboxSyncTrigger _trigger;
  final Clock _clock;
  final OutboxWakeScheduler _scheduler;
  final AppLogger? _logger;
  final AppPerformanceLogger? _performanceLogger;
  final OutboxJitterSource _jitterSource;

  StreamSubscription<void>? _triggerSubscription;
  OutboxScheduledWake? _scheduledWake;
  Future<OutboxSyncSummary>? _activeProcess;
  Future<void>? _startupRecovery;
  OutboxSendCancellationSource? _activeCancellation;
  bool _processAgain = false;
  bool _disposed = false;

  Future<OutboxSyncSummary> start() {
    if (_disposed) throw StateError('OutboxSyncCoordinator has been disposed');
    _triggerSubscription ??= _trigger.events.listen((_) => _requestProcess());
    _startupRecovery ??= _repository.recoverStaleSending(userId: userId, staleBefore: _clock.now()).then<void>((_) {});
    return _startupRecovery!.then((_) => processDue());
  }

  Future<OutboxSyncSummary> processDue() {
    if (_disposed) throw StateError('OutboxSyncCoordinator has been disposed');
    final running = _activeProcess;
    if (running != null) {
      _processAgain = true;
      return running;
    }

    late final Future<OutboxSyncSummary> active;
    active = _runUntilSettled().whenComplete(() {
      if (identical(_activeProcess, active)) _activeProcess = null;
    });
    _activeProcess = active;
    return active;
  }

  Future<OutboxSyncSummary> _runUntilSettled() async {
    var total = const OutboxSyncSummary();
    do {
      _processAgain = false;
      total += await _drainDue();
      if (!_disposed) await _scheduleNextWake();
    } while (_processAgain && !_disposed);
    return total;
  }

  Future<OutboxSyncSummary> _drainDue() async {
    var succeeded = 0;
    var scheduledForRetry = 0;
    var failed = 0;
    var conflicted = 0;

    while (!_disposed) {
      var claimedInBatch = 0;
      while (claimedInBatch < batchSize) {
        if (_disposed) break;
        final operation = await _repository.claimNextPending(userId: userId, dueAt: _clock.now());
        if (operation == null) break;
        claimedInBatch++;
        final context = AppLogContext(operationId: LogOperationId(operation.operationId));
        _logger?.info(AppLogEvent.outboxSendStarted, context: context);
        final policy = _retryPolicies.find(operation.retryPolicyId);
        final cancellation = OutboxSendCancellationSource();
        _activeCancellation = cancellation;
        late final OutboxSendResult result;
        try {
          result = await _traceSend(operation, context, cancellation, policy?.sendTimeout);
        } finally {
          if (identical(_activeCancellation, cancellation)) _activeCancellation = null;
        }
        if (_disposed) break;
        if (result.outcome == OutboxSendOutcome.success) {
          await _repository.deleteSucceeded(userId: userId, operationId: operation.operationId);
          _logger?.info(AppLogEvent.outboxSendSucceeded, context: context);
          succeeded++;
          continue;
        }

        final completedAttempt = operation.attempts + 1;
        if (policy != null && policy.permitsRetry(result.outcome, completedAttempt: completedAttempt)) {
          await _repository.markForRetry(
            userId: userId,
            operationId: operation.operationId,
            nextAttemptAt: _clock.now().add(
              policy.backoffAfter(completedAttempt: completedAttempt, jitterUnit: _jitterSource()),
            ),
            cause: _failureCause(result.outcome),
            failureCode: result.failureCode,
          );
          _logger?.warning(
            AppLogEvent.outboxSendRetryScheduled,
            context: AppLogContext(
              operationId: context.operationId,
              attributes: {'outcome': result.outcome.name, 'attempt': '$completedAttempt'},
            ),
          );
          scheduledForRetry++;
          continue;
        }

        final isConflict = result.outcome == OutboxSendOutcome.dataConflict;
        final exhausted = policy != null && policy.retryableOutcomes.contains(result.outcome);
        await _repository.markFailed(
          userId: userId,
          operationId: operation.operationId,
          classification: exhausted
              ? OutboxFailureClassification.retryExhausted
              : OutboxFailureClassification.permanent,
          cause: _failureCause(result.outcome),
          failureCode: result.failureCode,
        );
        _logger?.warning(
          AppLogEvent.outboxSendPermanentlyFailed,
          context: AppLogContext(
            operationId: context.operationId,
            attributes: {'outcome': result.outcome.name, 'attempt': '$completedAttempt'},
          ),
        );
        failed++;
        if (isConflict) conflicted++;
      }
      if (claimedInBatch == 0) break;
    }

    return OutboxSyncSummary(
      succeeded: succeeded,
      scheduledForRetry: scheduledForRetry,
      failed: failed,
      conflicted: conflicted,
    );
  }

  OutboxFailureCause _failureCause(OutboxSendOutcome outcome) => switch (outcome) {
    OutboxSendOutcome.transientFailure => OutboxFailureCause.transient,
    OutboxSendOutcome.lockConflict => OutboxFailureCause.pessimisticLock,
    OutboxSendOutcome.dataConflict => OutboxFailureCause.dataConflict,
    OutboxSendOutcome.permanentFailure => OutboxFailureCause.permanent,
    OutboxSendOutcome.success => OutboxFailureCause.unknown,
  };

  Future<OutboxSendResult> _send(
    OutboxOperation operation,
    OutboxSendCancellationSource cancellation,
    Duration? timeout,
  ) async {
    try {
      final send = _sender.send(operation, cancellation: cancellation);
      if (timeout == null) return await send;
      return await send.timeout(
        timeout,
        onTimeout: () {
          cancellation.cancel();
          return const OutboxSendResult.transientFailure(failureCode: 'sender.timeout');
        },
      );
    } on Exception catch (error, stackTrace) {
      // Transport adapters should normally classify failures. An unexpected
      // sender exception is conservatively treated as transient and remains
      // bounded by the operation's retry policy.
      _logger?.error(
        AppLogEvent.outboxSenderFailed,
        error,
        stackTrace,
        context: AppLogContext(operationId: LogOperationId(operation.operationId)),
      );
      return const OutboxSendResult.transientFailure(failureCode: 'sender.unexpected');
    }
  }

  Future<OutboxSendResult> _traceSend(
    OutboxOperation operation,
    AppLogContext context,
    OutboxSendCancellationSource cancellation,
    Duration? timeout,
  ) {
    final performance = _performanceLogger;
    if (performance == null) return _send(operation, cancellation, timeout);
    return performance.trace(
      AppPerformanceBoundary.outboxSend,
      () => _send(operation, cancellation, timeout),
      context: context,
    );
  }

  Future<void> _scheduleNextWake() async {
    _scheduledWake?.cancel();
    _scheduledWake = null;
    final pending = await _repository.loadPending(userId: userId);
    DateTime? earliest;
    for (final operation in pending) {
      final nextAttemptAt = operation.nextAttemptAt;
      if (nextAttemptAt != null && (earliest == null || nextAttemptAt.isBefore(earliest))) {
        earliest = nextAttemptAt;
      }
    }
    if (earliest == null || _disposed) return;
    final delay = earliest.difference(_clock.now());
    _scheduledWake = _scheduler.schedule(delay.isNegative ? Duration.zero : delay, _requestProcess);
  }

  void _requestProcess() {
    if (_disposed) return;
    unawaited(processDue());
  }

  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    _scheduledWake?.cancel();
    _scheduledWake = null;
    _activeCancellation?.cancel();
    await _triggerSubscription?.cancel();
    _triggerSubscription = null;
    await _activeProcess;
  }
}
