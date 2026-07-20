import 'dart:collection';

import 'package:fl_app/app/providers/inventory_submission_providers.dart';
import 'package:fl_app/app/providers/inventory_api_providers.dart';
import 'package:fl_app/app/providers/app_clock_provider.dart';
import 'package:fl_app/app/providers/validation_lab_providers.dart';
import 'package:fl_app/data/inventory/fake_inventory_repository.dart';
import 'package:fl_app/data/inventory/api_inventory_repository.dart';
import 'package:fl_app/data/inventory/fixture_inventory_dataset.dart';
import 'package:fl_app/data/inventory/inventory_repository.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

enum InventoryPhase {
  initial,
  loadingShelves,
  choosingShelf,
  loadingProducts,
  counting,
  reviewing,
  submitting,
  completed,
  loadFailure,
  submitFailure,
}

enum InventoryActionResult {
  accepted,
  duplicateScan,
  invalidState,
  unknownProduct,
  validationFailed,
  submissionInProgress,
  submissionFailed,
}

final class InventoryState {
  InventoryState({
    required this.flowId,
    this.phase = InventoryPhase.initial,
    List<InventoryShelf> shelves = const [],
    this.selectedShelf,
    List<InventoryCountLine> lines = const [],
    Set<String> appliedScanEventIds = const {},
    List<InventoryValidationIssue> validationIssues = const [],
    List<InventorySubmissionFieldError> submissionFieldErrors = const [],
    this.receipt,
    this.queuedOperationId,
  }) : shelves = UnmodifiableListView(List.of(shelves)),
       lines = UnmodifiableListView(List.of(lines)),
       appliedScanEventIds = UnmodifiableSetView(Set.of(appliedScanEventIds)),
       validationIssues = UnmodifiableListView(List.of(validationIssues)),
       submissionFieldErrors = UnmodifiableListView(List.of(submissionFieldErrors));

  final String flowId;
  final InventoryPhase phase;
  final List<InventoryShelf> shelves;
  final InventoryShelf? selectedShelf;
  final List<InventoryCountLine> lines;
  final Set<String> appliedScanEventIds;
  final List<InventoryValidationIssue> validationIssues;
  final List<InventorySubmissionFieldError> submissionFieldErrors;
  final InventorySubmissionReceipt? receipt;
  final String? queuedOperationId;

  InventoryState copyWith({
    InventoryPhase? phase,
    List<InventoryShelf>? shelves,
    InventoryShelf? selectedShelf,
    bool clearSelectedShelf = false,
    List<InventoryCountLine>? lines,
    Set<String>? appliedScanEventIds,
    List<InventoryValidationIssue>? validationIssues,
    List<InventorySubmissionFieldError>? submissionFieldErrors,
    InventorySubmissionReceipt? receipt,
    bool clearReceipt = false,
    String? queuedOperationId,
    bool clearQueuedOperationId = false,
  }) => InventoryState(
    flowId: flowId,
    phase: phase ?? this.phase,
    shelves: shelves ?? this.shelves,
    selectedShelf: clearSelectedShelf ? null : selectedShelf ?? this.selectedShelf,
    lines: lines ?? this.lines,
    appliedScanEventIds: appliedScanEventIds ?? this.appliedScanEventIds,
    validationIssues: validationIssues ?? this.validationIssues,
    submissionFieldErrors: submissionFieldErrors ?? this.submissionFieldErrors,
    receipt: clearReceipt ? null : receipt ?? this.receipt,
    queuedOperationId: clearQueuedOperationId ? null : queuedOperationId ?? this.queuedOperationId,
  );
}

typedef InventoryOperationIdFactory = String Function(String flowId);

final inventoryRepositoryProvider = Provider<InventoryRepository>((ref) {
  final profile = ref.watch(validationLabControllerProvider.select((state) => state.activeDataProfile));
  final client = ref.watch(inventoryApiClientProvider);
  if (client != null) {
    return ApiInventoryRepository(
      api: client.getWorkflowsApi(),
      workflowId: 'inventory',
      acceptLanguage: ref.watch(inventoryApiAcceptLanguageProvider),
      additionalHeaders: ref.watch(inventoryApiReadHeadersProvider),
    );
  }
  return FakeInventoryRepository.fromDataset(FixtureInventoryDataset.forProfile(profile));
});

final inventoryOperationIdFactoryProvider = Provider<InventoryOperationIdFactory>(
  (ref) =>
      (_) => const Uuid().v4(),
);

final inventoryViewModelProvider = NotifierProvider.autoDispose.family<InventoryViewModel, InventoryState, String>(
  InventoryViewModel.new,
);

final class InventoryViewModel extends Notifier<InventoryState> {
  InventoryViewModel(this.flowId);

  final String flowId;
  int _generation = 0;
  InventoryRequestCancellation? _activeReadCancellation;
  InventorySubmissionCommand? _pendingSubmissionCommand;

  @override
  InventoryState build() {
    ref.onDispose(() {
      _generation++;
      _activeReadCancellation?.cancel();
    });
    return InventoryState(flowId: flowId);
  }

  Future<void> loadShelves() async {
    if (state.phase == InventoryPhase.loadingShelves) return;
    _pendingSubmissionCommand = null;
    final generation = ++_generation;
    final cancellation = _beginRead();
    state = state.copyWith(
      phase: InventoryPhase.loadingShelves,
      clearSelectedShelf: true,
      lines: const [],
      appliedScanEventIds: const {},
      validationIssues: const [],
      submissionFieldErrors: const [],
      clearReceipt: true,
      clearQueuedOperationId: true,
    );
    try {
      final shelves = await ref.read(inventoryRepositoryProvider).loadShelves(cancellation: cancellation);
      if (generation != _generation) return;
      state = state.copyWith(phase: InventoryPhase.choosingShelf, shelves: shelves);
    } on Object {
      if (generation != _generation) return;
      state = state.copyWith(phase: InventoryPhase.loadFailure);
    }
  }

  Future<void> selectShelf(String shelfId) async {
    if (state.phase != InventoryPhase.choosingShelf && state.phase != InventoryPhase.counting) return;
    final shelf = state.shelves.where((candidate) => candidate.id == shelfId).firstOrNull;
    if (shelf == null) return;
    _pendingSubmissionCommand = null;
    final generation = ++_generation;
    final cancellation = _beginRead();
    state = state.copyWith(
      phase: InventoryPhase.loadingProducts,
      selectedShelf: shelf,
      lines: const [],
      appliedScanEventIds: const {},
      validationIssues: const [],
      submissionFieldErrors: const [],
      clearReceipt: true,
      clearQueuedOperationId: true,
    );
    try {
      final products = await ref.read(inventoryRepositoryProvider).loadProducts(shelfId, cancellation: cancellation);
      if (generation != _generation) return;
      state = state.copyWith(
        phase: InventoryPhase.counting,
        lines: [for (final product in products) InventoryCountLine(product: product)],
      );
    } on Object {
      if (generation != _generation) return;
      state = state.copyWith(phase: InventoryPhase.loadFailure);
    }
  }

  InventoryRequestCancellation _beginRead() {
    _activeReadCancellation?.cancel();
    return _activeReadCancellation = InventoryRequestCancellation();
  }

  InventoryActionResult applyScan(InventoryScanResult result) {
    if (state.phase != InventoryPhase.counting) return InventoryActionResult.invalidState;
    if (state.appliedScanEventIds.contains(result.eventId)) return InventoryActionResult.duplicateScan;
    final index = state.lines.indexWhere((line) => line.product.code == result.productCode);
    if (index < 0) return InventoryActionResult.unknownProduct;

    final lines = state.lines.toList();
    final current = lines[index];
    lines[index] = current.withCountedQuantity((current.countedQuantity ?? 0) + 1);
    _pendingSubmissionCommand = null;
    state = state.copyWith(
      lines: lines,
      appliedScanEventIds: {...state.appliedScanEventIds, result.eventId},
      validationIssues: const [],
      submissionFieldErrors: const [],
    );
    return InventoryActionResult.accepted;
  }

  InventoryActionResult setCountedQuantity(String productId, int? quantity) {
    if (state.phase != InventoryPhase.counting) return InventoryActionResult.invalidState;
    final index = state.lines.indexWhere((line) => line.product.id == productId);
    if (index < 0) return InventoryActionResult.unknownProduct;
    final lines = state.lines.toList();
    lines[index] = lines[index].withCountedQuantity(quantity);
    _pendingSubmissionCommand = null;
    state = state.copyWith(
      lines: lines,
      validationIssues: validateInventoryCount(shelf: state.selectedShelf, lines: lines),
      submissionFieldErrors: const [],
    );
    return InventoryActionResult.accepted;
  }

  InventoryActionResult beginReview() {
    if (state.phase != InventoryPhase.counting) return InventoryActionResult.invalidState;
    final issues = validateInventoryCount(shelf: state.selectedShelf, lines: state.lines);
    if (issues.isNotEmpty) {
      state = state.copyWith(validationIssues: issues);
      return InventoryActionResult.validationFailed;
    }
    state = state.copyWith(phase: InventoryPhase.reviewing, validationIssues: const []);
    return InventoryActionResult.accepted;
  }

  void returnToCounting() {
    if (state.phase == InventoryPhase.reviewing || state.phase == InventoryPhase.submitFailure) {
      state = state.copyWith(phase: InventoryPhase.counting, validationIssues: const []);
    }
  }

  Future<InventoryActionResult> submit() async {
    if (state.phase == InventoryPhase.submitting) return InventoryActionResult.submissionInProgress;
    if (state.phase != InventoryPhase.reviewing && state.phase != InventoryPhase.submitFailure) {
      return InventoryActionResult.invalidState;
    }
    final issues = validateInventoryCount(shelf: state.selectedShelf, lines: state.lines);
    if (issues.isNotEmpty) {
      state = state.copyWith(phase: InventoryPhase.counting, validationIssues: issues);
      return InventoryActionResult.validationFailed;
    }

    final generation = _generation;
    final command = _pendingSubmissionCommand ??= _createSubmissionCommand();
    state = state.copyWith(phase: InventoryPhase.submitting);
    try {
      final outcome = await ref.read(inventorySubmissionGatewayProvider).submit(command);
      if (!ref.mounted || generation != _generation) return InventoryActionResult.accepted;
      _pendingSubmissionCommand = null;
      switch (outcome) {
        case InventorySubmissionConfirmed(:final receipt):
          state = state.copyWith(phase: InventoryPhase.completed, receipt: receipt, clearQueuedOperationId: true);
        case InventorySubmissionQueued(:final operationId):
          state = state.copyWith(phase: InventoryPhase.completed, queuedOperationId: operationId, clearReceipt: true);
      }
      return InventoryActionResult.accepted;
    } on InventorySubmissionException catch (error) {
      if (!ref.mounted || generation != _generation) return InventoryActionResult.submissionFailed;
      if (error.fieldErrors.isNotEmpty) {
        _pendingSubmissionCommand = null;
        state = state.copyWith(phase: InventoryPhase.counting, submissionFieldErrors: error.fieldErrors);
        return InventoryActionResult.validationFailed;
      }
      if (_isDefinitiveSubmissionFailure(error.kind)) {
        _pendingSubmissionCommand = null;
      }
      state = state.copyWith(phase: InventoryPhase.submitFailure);
      return InventoryActionResult.submissionFailed;
    } on Object {
      if (!ref.mounted || generation != _generation) return InventoryActionResult.submissionFailed;
      state = state.copyWith(phase: InventoryPhase.submitFailure);
      return InventoryActionResult.submissionFailed;
    }
  }

  InventorySubmissionCommand _createSubmissionCommand() {
    final operationId = ref.read(inventoryOperationIdFactoryProvider)(flowId);
    final context = ref.read(inventorySubmissionContextProvider);
    return InventorySubmissionCommand(
      request: InventorySubmissionRequest(
        operationId: operationId,
        shelfId: state.selectedShelf!.id,
        lines: [
          for (final line in state.lines)
            InventorySubmissionLine(
              productId: line.product.id,
              expectedVersion: line.product.expectedVersion,
              quantity: line.countedQuantity!,
            ),
        ],
      ),
      userId: context.userId,
      workflowId: context.workflowId,
      actionId: context.actionId,
      configurationVersion: context.configurationVersion,
      actionContractVersion: context.actionContractVersion,
      idempotencyKey: operationId,
      retryPolicyId: context.retryPolicyId,
      createdAt: ref.read(appClockProvider).now().toUtc(),
    );
  }
}

bool _isDefinitiveSubmissionFailure(InventorySubmissionFailureKind kind) => switch (kind) {
  InventorySubmissionFailureKind.invalidRequest ||
  InventorySubmissionFailureKind.unauthorized ||
  InventorySubmissionFailureKind.forbidden ||
  InventorySubmissionFailureKind.conflict ||
  InventorySubmissionFailureKind.incompatibleContract => true,
  InventorySubmissionFailureKind.cancelled ||
  InventorySubmissionFailureKind.timeout ||
  InventorySubmissionFailureKind.connection ||
  InventorySubmissionFailureKind.rateLimited ||
  InventorySubmissionFailureKind.serviceUnavailable ||
  InventorySubmissionFailureKind.outboxCapacityExceeded ||
  InventorySubmissionFailureKind.localPersistence ||
  InventorySubmissionFailureKind.unknown => false,
};
