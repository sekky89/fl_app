import 'dart:collection';

import 'package:fl_app/app/providers/inventory_submission_providers.dart';
import 'package:fl_app/app/providers/validation_lab_providers.dart';
import 'package:fl_app/data/inventory/fake_inventory_repository.dart';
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
    this.receipt,
    this.queuedOperationId,
  }) : shelves = UnmodifiableListView(List.of(shelves)),
       lines = UnmodifiableListView(List.of(lines)),
       appliedScanEventIds = UnmodifiableSetView(Set.of(appliedScanEventIds)),
       validationIssues = UnmodifiableListView(List.of(validationIssues));

  final String flowId;
  final InventoryPhase phase;
  final List<InventoryShelf> shelves;
  final InventoryShelf? selectedShelf;
  final List<InventoryCountLine> lines;
  final Set<String> appliedScanEventIds;
  final List<InventoryValidationIssue> validationIssues;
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
    receipt: clearReceipt ? null : receipt ?? this.receipt,
    queuedOperationId: clearQueuedOperationId ? null : queuedOperationId ?? this.queuedOperationId,
  );
}

typedef InventoryOperationIdFactory = String Function(String flowId);

final inventoryRepositoryProvider = Provider<InventoryRepository>((ref) {
  final profile = ref.watch(validationLabControllerProvider.select((state) => state.activeDataProfile));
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

  @override
  InventoryState build() => InventoryState(flowId: flowId);

  Future<void> loadShelves() async {
    if (state.phase == InventoryPhase.loadingShelves) return;
    final generation = ++_generation;
    state = state.copyWith(
      phase: InventoryPhase.loadingShelves,
      clearSelectedShelf: true,
      lines: const [],
      appliedScanEventIds: const {},
      validationIssues: const [],
      clearReceipt: true,
      clearQueuedOperationId: true,
    );
    try {
      final shelves = await ref.read(inventoryRepositoryProvider).loadShelves();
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
    final generation = ++_generation;
    state = state.copyWith(
      phase: InventoryPhase.loadingProducts,
      selectedShelf: shelf,
      lines: const [],
      appliedScanEventIds: const {},
      validationIssues: const [],
      clearReceipt: true,
      clearQueuedOperationId: true,
    );
    try {
      final products = await ref.read(inventoryRepositoryProvider).loadProducts(shelfId);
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

  InventoryActionResult applyScan(InventoryScanResult result) {
    if (state.phase != InventoryPhase.counting) return InventoryActionResult.invalidState;
    if (state.appliedScanEventIds.contains(result.eventId)) return InventoryActionResult.duplicateScan;
    final index = state.lines.indexWhere((line) => line.product.code == result.productCode);
    if (index < 0) return InventoryActionResult.unknownProduct;

    final lines = state.lines.toList();
    final current = lines[index];
    lines[index] = current.copyWith(countedQuantity: (current.countedQuantity ?? 0) + 1);
    state = state.copyWith(
      lines: lines,
      appliedScanEventIds: {...state.appliedScanEventIds, result.eventId},
      validationIssues: const [],
    );
    return InventoryActionResult.accepted;
  }

  InventoryActionResult setCountedQuantity(String productId, int quantity) {
    if (state.phase != InventoryPhase.counting) return InventoryActionResult.invalidState;
    final index = state.lines.indexWhere((line) => line.product.id == productId);
    if (index < 0) return InventoryActionResult.unknownProduct;
    final lines = state.lines.toList();
    lines[index] = lines[index].copyWith(countedQuantity: quantity);
    state = state.copyWith(
      lines: lines,
      validationIssues: validateInventoryCount(shelf: state.selectedShelf, lines: lines),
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

    final operationId = ref.read(inventoryOperationIdFactoryProvider)(flowId);
    final request = InventorySubmissionRequest(
      operationId: operationId,
      shelfId: state.selectedShelf!.id,
      lines: [
        for (final line in state.lines)
          InventorySubmissionLine(productId: line.product.id, quantity: line.countedQuantity!),
      ],
    );
    state = state.copyWith(phase: InventoryPhase.submitting);
    try {
      final context = ref.read(inventorySubmissionContextProvider);
      final outcome = await ref
          .read(inventorySubmissionGatewayProvider)
          .submit(
            InventorySubmissionCommand(
              request: request,
              userId: context.userId,
              workflowId: context.workflowId,
              actionId: context.actionId,
              configurationVersion: context.configurationVersion,
              actionContractVersion: context.actionContractVersion,
              idempotencyKey: operationId,
              retryPolicyId: context.retryPolicyId,
              createdAt: DateTime.now().toUtc(),
            ),
          );
      switch (outcome) {
        case InventorySubmissionConfirmed(:final receipt):
          state = state.copyWith(phase: InventoryPhase.completed, receipt: receipt, clearQueuedOperationId: true);
        case InventorySubmissionQueued(:final operationId):
          state = state.copyWith(phase: InventoryPhase.completed, queuedOperationId: operationId, clearReceipt: true);
      }
      return InventoryActionResult.accepted;
    } on Object {
      state = state.copyWith(phase: InventoryPhase.submitFailure);
      return InventoryActionResult.submissionFailed;
    }
  }
}
