import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/app/composition/stock/stock_providers.dart';
import 'package:fl_app/domain/core/operation_cancellation.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stock_count_store.freezed.dart';
part 'stock_count_store.g.dart';

/// One count's business state, retained only while its screen owns the subscription.
@freezed
abstract class StockCountState with _$StockCountState {
  /// Creates an inactive or active count snapshot.
  const factory StockCountState({LogisticsCount? count, @Default(false) bool busy}) = _StockCountState;
}

/// Owns the selected count, cancellation and the current update's retry identity.
@riverpod
final class StockCountStore extends _$StockCountStore {
  OperationCancellationScope? _cancellation;
  String? _signature;
  String? _key;
  int _generation = 0;
  Future<LogisticsCount> Function(String, OperationCancellation)? _pendingRequest;

  @override
  StockCountState build(int ownerOrgId, {int? stockId, int? countId}) {
    ref.onDispose(_cancel);
    return const StockCountState();
  }

  /// Stops resources without publishing state, for parent teardown.
  void stopResources() => _cancel();

  void _cancel() {
    _generation++;
    _cancellation?.cancel();
    _cancellation?.dispose();
    _cancellation = null;
    _signature = _key = null;
    _pendingRequest = null;
  }

  /// Explicit logical end, including when the counts screen remains mounted.
  void end() {
    _cancel();
    state = const StockCountState();
  }

  /// Resumes an existing unapproved count without calling the parent.
  void resume(LogisticsCount count) {
    if (_signature != null) throw const LogisticsFailure('request.in_progress');
    end();
    _cancellation = OperationCancellationScope();
    state = StockCountState(count: count);
  }

  /// Begins a count before sending its cancellable start request.
  Future<LogisticsCount?> start(int stockId) async {
    _cancellation ??= OperationCancellationScope();
    return await _update(
      'start:$stockId',
      (key, cancellation) => ref.read(stockRepositoryProvider).startCount(stockId, key, cancellation: cancellation),
    );
  }

  /// Saves the current count while preserving this business lifetime.
  Future<LogisticsCount?> record(num quantity) async {
    final count = state.count;
    if (count == null) return null;
    return await _update(
      'record:${count.id}:${count.version}:$quantity',
      (key, cancellation) =>
          ref.read(stockRepositoryProvider).recordCount(count, quantity, key, cancellation: cancellation),
    );
  }

  /// Approves the saved count; the consuming screen ends this owner.
  Future<bool> approve() async {
    final count = state.count;
    if (count == null) return false;
    return await _update('approve:${count.id}:${count.version}', (key, cancellation) async {
          await ref.read(stockRepositoryProvider).approveCount(count, key, cancellation: cancellation);
          return count;
        }) !=
        null;
  }

  /// Repeats the original count action independently of current input and rows.
  Future<LogisticsCount?> retryPending() async {
    final signature = _signature;
    final request = _pendingRequest;
    if (signature == null || request == null) return null;
    return await _update(signature, request);
  }

  Future<LogisticsCount?> _update(
    String signature,
    Future<LogisticsCount> Function(String, OperationCancellation) action,
  ) async {
    if (_cancellation == null) return null;
    if (_signature != null && _signature != signature) throw const LogisticsFailure('request.in_progress');
    final generation = _generation;
    _signature ??= signature;
    _key ??= ref.read(logisticsOperationIdFactoryProvider)();
    _pendingRequest ??= action;
    final request = _pendingRequest!;
    final key = _key!;
    state = state.copyWith(busy: true);
    try {
      final result = await request(key, _cancellation!.cancellation);
      if (!ref.mounted || generation != _generation || _key != key) return null;
      _signature = _key = null;
      _pendingRequest = null;
      state = StockCountState(count: result);
      return result;
    } on LogisticsFailure catch (error) {
      if (ref.mounted &&
          generation == _generation &&
          _key == key &&
          error.outcome == LogisticsFailureOutcome.notApplied) {
        _signature = _key = null;
        _pendingRequest = null;
      }
      rethrow;
    } finally {
      if (ref.mounted && generation == _generation) state = state.copyWith(busy: false);
    }
  }
}

/// Screen-facing inventory-count contract, independent of generated Notifiers.
abstract interface class StockCountAccess {
  /// Immutable snapshot of the currently owned operation.
  StockCountState get snapshot;

  /// Whether a sent update still requires its original snapshot and identity.
  bool get hasPendingUpdate;

  /// Whether resolving the retained command also ends the selected count.
  bool get isApprovalPending;

  /// Repeats the retained count command and identity.
  Future<LogisticsCount?> retryPending();

  /// Ends the logical operation and clears its published snapshot.
  void end();

  /// Cancels resources during owner teardown without publishing state.
  void close();

  /// Replaces the active count with an authoritative saved snapshot.
  void resume(LogisticsCount count);

  /// Starts a count with one retained logical request identity.
  Future<LogisticsCount?> start(int stockId);

  /// Saves a quantity using the current count and retry identity.
  Future<LogisticsCount?> record(num quantity);

  /// Approves the saved quantity using its current version.
  Future<bool> approve();
}

final class _StockCountAccess implements StockCountAccess {
  _StockCountAccess(this.snapshot, this._owner);
  @override
  final StockCountState snapshot;
  final StockCountStore _owner;
  @override
  bool get hasPendingUpdate => _owner._signature != null;
  @override
  bool get isApprovalPending => _owner._signature?.startsWith('approve:') ?? false;
  @override
  Future<LogisticsCount?> retryPending() => _owner.retryPending();
  @override
  void end() => _owner.end();
  @override
  void close() => _owner.stopResources();
  @override
  void resume(LogisticsCount count) => _owner.resume(count);
  @override
  Future<LogisticsCount?> start(int stockId) => _owner.start(stockId);
  @override
  Future<LogisticsCount?> record(num quantity) => _owner.record(quantity);
  @override
  Future<bool> approve() => _owner.approve();
}

/// Keeps one count alive only while a screen consumes its contract.
@riverpod
StockCountAccess stockCountAccess(Ref ref, int ownerOrgId, {int? stockId, int? countId}) {
  final provider = stockCountStoreProvider(ownerOrgId, stockId: stockId, countId: countId);
  return _StockCountAccess(ref.watch(provider), ref.read(provider.notifier));
}
