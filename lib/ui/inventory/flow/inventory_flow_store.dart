import 'package:fl_app/app/composition/core/app_clock_provider.dart';
import 'package:fl_app/app/composition/inventory/inventory_repository_providers.dart';
import 'package:fl_app/app/composition/inventory/inventory_submission_providers.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_repository.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/inventory/model/inventory_screen_types.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'inventory_flow_store.freezed.dart';
part 'inventory_flow_store.g.dart';

/// Unsaved inventory data retained for one active business flow.
@freezed
abstract class InventoryFlowState with _$InventoryFlowState {
  /// Creates an immutable snapshot of unsaved counts and submission feedback.
  const factory InventoryFlowState({
    @Default(InventoryPhase.initial) InventoryPhase phase,
    @Default([]) List<InventoryShelf> shelves,
    InventoryShelf? selectedShelf,
    @Default([]) List<InventoryCountLine> lines,
    @Default({}) Set<String> appliedScanEventIds,
    @Default([]) List<InventoryValidationIssue> validationIssues,
    @Default([]) List<InventorySubmissionFieldError> submissionFieldErrors,
    @Default({}) Map<String, int?> baselineQuantities,
    @Default({}) Map<String, String> quantityInputValues,
    InventorySubmissionFailureKind? submissionFailureKind,
    InventorySubmissionReceipt? receipt,
    NavigationIntent? submissionNavigationIntent,
  }) = _InventoryFlowState;
  const InventoryFlowState._();

  /// Current count rows indexed by stable product identity.
  Map<String, InventoryCountLine> get linesByProductId => {for (final line in lines) line.product.id: line};

  /// Input and validation projections for all current count rows.
  List<InventoryQuantityFieldState> get quantityFields => [
    for (final line in lines) quantityFieldFor(line.product.id)!,
  ];

  /// Returns the product input projection, or null when the product is absent.
  InventoryQuantityFieldState? quantityFieldFor(String productId) {
    final line = linesByProductId[productId];
    if (line == null) return null;
    final rawValue = quantityInputValues[productId] ?? '';
    final parsedValue = _parseQuantity(rawValue);
    return InventoryQuantityFieldState(
      productId: productId,
      rawValue: rawValue,
      value: parsedValue,
      errorCode: _quantityErrorFor(line, rawValue, parsedValue),
      isDirty: _isQuantityDirty(rawValue, parsedValue, baselineQuantities[productId]),
    );
  }

  /// Whether entered quantities differ from their accepted baseline.
  bool get isDirty => quantityFields.any((field) => field.isDirty);

  /// Whether every current quantity field has no validation error.
  bool get isValid => quantityFields.every((field) => field.errorCode == null);

  /// Whether an inventory submission is currently in flight.
  bool get isSubmitting => phase == InventoryPhase.submitting;

  InventoryQuantityErrorCode? _quantityErrorFor(InventoryCountLine line, String rawValue, int? parsedValue) {
    if (submissionFieldErrors.any(
      (error) => error.fieldId == 'quantity' && (error.targetItemId == null || error.targetItemId == line.product.id),
    )) {
      return InventoryQuantityErrorCode.serverRejected;
    }
    if (rawValue.trim().isEmpty) return InventoryQuantityErrorCode.required;
    if (parsedValue == null) return InventoryQuantityErrorCode.invalidFormat;
    if (parsedValue < 0) return InventoryQuantityErrorCode.negative;
    return null;
  }
}

/// Creates an identity for a new logical submission, reused on uncertain retries.
typedef InventoryOperationIdFactory = String Function();

/// Supplies the operation identity generator independently of flow state.
@Riverpod(keepAlive: true)
InventoryOperationIdFactory inventoryOperationIdFactory(Ref ref) =>
    () => const Uuid().v7();

/// Owns in-memory counting data, cancellable reads, and explicit submission retries.
@riverpod
final class InventoryFlowStore extends _$InventoryFlowStore {
  int _generation = 0;
  UiEffectIdSequence? _submissionEffectIds;
  InventoryRequestCancellation? _activeReadCancellation;
  InventorySubmissionCommand? _pendingSubmissionCommand;

  @override
  InventoryFlowState build() {
    _submissionEffectIds ??= UiEffectIdSequence('inventory-submission');
    ref.onDispose(() {
      _generation++;
      _activeReadCancellation?.cancel();
    });
    return const InventoryFlowState();
  }

  /// Loads available shelves and replaces the current unsaved selection.
  Future<void> loadShelves() async {
    if (state.phase == InventoryPhase.loadingShelves) return;
    _pendingSubmissionCommand = null;
    final generation = ++_generation;
    final cancellation = _beginRead();
    final previousState = state;
    state = state.copyWith(
      phase: InventoryPhase.loadingShelves,
      selectedShelf: null,
      lines: const [],
      appliedScanEventIds: const {},
      validationIssues: const [],
      submissionFieldErrors: const [],
      baselineQuantities: const {},
      quantityInputValues: const {},
      submissionFailureKind: null,
      receipt: null,
    );
    try {
      final shelves = await ref.read(inventoryRepositoryProvider).loadShelves(cancellation: cancellation);
      if (generation != _generation) return;
      state = state.copyWith(phase: InventoryPhase.choosingShelf, shelves: shelves);
    } on InventoryRepositoryException {
      if (generation != _generation) return;
      state = state.copyWith(phase: InventoryPhase.loadFailure);
    } finally {
      // Unexpected exceptions retain their original stack and reach the app's
      // async error reporter; they must not leave an interaction-blocking overlay.
      if (ref.mounted && generation == _generation && state.phase == InventoryPhase.loadingShelves) {
        state = previousState.phase == InventoryPhase.initial
            ? previousState.copyWith(phase: InventoryPhase.choosingShelf)
            : previousState;
      }
    }
  }

  /// Selects a known shelf and loads its products for counting.
  Future<void> selectShelf(String shelfId) async {
    if (state.phase != InventoryPhase.choosingShelf &&
        state.phase != InventoryPhase.counting &&
        state.phase != InventoryPhase.loadFailure) {
      return;
    }
    final shelf = state.shelves.where((candidate) => candidate.id == shelfId).firstOrNull;
    if (shelf == null) return;
    _pendingSubmissionCommand = null;
    final generation = ++_generation;
    final cancellation = _beginRead();
    final previousState = state;
    state = state.copyWith(
      phase: InventoryPhase.loadingProducts,
      selectedShelf: shelf,
      lines: const [],
      appliedScanEventIds: const {},
      validationIssues: const [],
      submissionFieldErrors: const [],
      baselineQuantities: const {},
      quantityInputValues: const {},
      submissionFailureKind: null,
      receipt: null,
    );
    try {
      final products = await ref.read(inventoryRepositoryProvider).loadProducts(shelfId, cancellation: cancellation);
      if (generation != _generation) return;
      state = state.copyWith(
        phase: InventoryPhase.counting,
        lines: [for (final product in products) InventoryCountLine(product: product)],
        baselineQuantities: {for (final product in products) product.id: null},
        quantityInputValues: {for (final product in products) product.id: ''},
      );
    } on InventoryRepositoryException {
      if (generation != _generation) return;
      state = state.copyWith(phase: InventoryPhase.loadFailure);
    } finally {
      if (ref.mounted && generation == _generation && state.phase == InventoryPhase.loadingProducts) {
        state = previousState;
      }
    }
  }

  /// Retries product loading for the selected shelf after a read failure.
  Future<void> retryProducts() async {
    final shelf = state.selectedShelf;
    if (state.phase != InventoryPhase.loadFailure || shelf == null) return;
    await selectShelf(shelf.id);
  }

  InventoryRequestCancellation _beginRead() {
    _activeReadCancellation?.cancel();
    return _activeReadCancellation = InventoryRequestCancellation();
  }

  /// Applies one recognized product once per accepted scan event identity.
  InventoryActionResult applyScan(InventoryScanResult result) {
    if (state.phase != InventoryPhase.counting) return InventoryActionResult.invalidState;
    if (state.appliedScanEventIds.contains(result.eventId)) return InventoryActionResult.duplicateScan;
    final index = state.lines.indexWhere((line) => line.product.code == result.productCode);
    if (index < 0) return InventoryActionResult.unknownProduct;

    final lines = state.lines.toList();
    final current = lines[index];
    lines[index] = current.withCountedQuantity((current.countedQuantity ?? 0) + 1);
    final quantityInputValues = Map<String, String>.of(state.quantityInputValues)
      ..[current.product.id] = lines[index].countedQuantity.toString();
    _pendingSubmissionCommand = null;
    state = state.copyWith(
      lines: lines,
      quantityInputValues: quantityInputValues,
      appliedScanEventIds: {...state.appliedScanEventIds, result.eventId},
      validationIssues: const [],
      submissionFieldErrors: const [],
    );
    return InventoryActionResult.accepted;
  }

  /// Updates a product quantity using the same validation path as text input.
  InventoryActionResult setCountedQuantity(String productId, int? quantity) {
    return setQuantityInput(productId, quantity?.toString() ?? '');
  }

  /// Stores raw input and refreshes quantity validation for the product.
  InventoryActionResult setQuantityInput(String productId, String rawValue) {
    if (state.phase != InventoryPhase.counting) return InventoryActionResult.invalidState;
    final index = state.lines.indexWhere((line) => line.product.id == productId);
    if (index < 0) return InventoryActionResult.unknownProduct;
    final lines = state.lines.toList();
    final parsedValue = _parseQuantity(rawValue);
    lines[index] = lines[index].withCountedQuantity(parsedValue);
    final quantityInputValues = Map<String, String>.of(state.quantityInputValues)..[productId] = rawValue;
    _pendingSubmissionCommand = null;
    state = state.copyWith(
      lines: lines,
      quantityInputValues: quantityInputValues,
      validationIssues: validateInventoryCount(shelf: state.selectedShelf, lines: lines),
      submissionFieldErrors: const [],
    );
    return InventoryActionResult.accepted;
  }

  /// Clears the dirty baseline synchronously so PopScope can leave without
  /// waiting for I/O. The next shelf selection replaces the retained rows.
  void discardPendingChanges() {
    if (state.phase != InventoryPhase.counting) return;
    state = state.copyWith(
      phase: InventoryPhase.choosingShelf,
      selectedShelf: null,
      lines: const [],
      appliedScanEventIds: const {},
      baselineQuantities: const {},
      quantityInputValues: const {},
      validationIssues: const [],
      submissionFieldErrors: const [],
    );
  }

  /// Enters review only when the current counts pass validation.
  InventoryActionResult beginReview() {
    if (state.phase != InventoryPhase.counting) return InventoryActionResult.invalidState;
    if (!state.isValid) {
      final hasNegative = state.quantityFields.any((field) => field.errorCode == InventoryQuantityErrorCode.negative);
      state = state.copyWith(
        validationIssues: [
          if (hasNegative) InventoryValidationIssue.quantityNegative else InventoryValidationIssue.quantityRequired,
        ],
      );
      return InventoryActionResult.validationFailed;
    }
    final issues = validateInventoryCount(shelf: state.selectedShelf, lines: state.lines);
    if (issues.isNotEmpty) {
      state = state.copyWith(validationIssues: issues);
      return InventoryActionResult.validationFailed;
    }
    state = state.copyWith(phase: InventoryPhase.reviewing, validationIssues: const []);
    return InventoryActionResult.accepted;
  }

  /// Returns from review or submission failure while retaining entered counts.
  void returnToCounting() {
    if (state.submissionFailureKind == InventorySubmissionFailureKind.expiredOperation) return;
    if (state.phase == InventoryPhase.reviewing || state.phase == InventoryPhase.submitFailure) {
      state = state.copyWith(phase: InventoryPhase.counting, validationIssues: const []);
    }
  }

  /// Submits reviewed counts; uncertain retries reuse the pending operation identity.
  Future<void> submit() async {
    if (state.submissionFailureKind == InventorySubmissionFailureKind.expiredOperation) return;
    if (state.phase == InventoryPhase.submitting) return;
    if (state.phase != InventoryPhase.reviewing && state.phase != InventoryPhase.submitFailure) {
      return;
    }
    final issues = validateInventoryCount(shelf: state.selectedShelf, lines: state.lines);
    if (issues.isNotEmpty) {
      _returnToCountingAfterSubmissionValidation(validationIssues: issues);
      return;
    }

    final generation = _generation;
    final previousState = state;
    final command = _pendingSubmissionCommand ??= _createSubmissionCommand();
    state = state.copyWith(
      phase: InventoryPhase.submitting,
      submissionFailureKind: null,
      submissionNavigationIntent: null,
    );
    try {
      final outcome = await ref.read(inventorySubmissionGatewayProvider).submit(command);
      if (!ref.mounted || generation != _generation) return;
      _pendingSubmissionCommand = null;
      switch (outcome) {
        case InventorySubmissionConfirmed(:final receipt):
          state = state.copyWith(
            phase: InventoryPhase.completed,
            submissionFailureKind: null,
            receipt: receipt,
            baselineQuantities: {for (final line in state.lines) line.product.id: line.countedQuantity},
          );
      }
    } on InventorySubmissionException catch (error) {
      if (!ref.mounted || generation != _generation) return;
      if (error.fieldErrors.isNotEmpty) {
        _pendingSubmissionCommand = null;
        _returnToCountingAfterSubmissionValidation(submissionFieldErrors: error.fieldErrors);
        return;
      }
      if (error.kind == InventorySubmissionFailureKind.expiredOperation) {
        state = state.copyWith(phase: InventoryPhase.submitFailure, submissionFailureKind: error.kind);
        return;
      }
      if (_isDefinitiveSubmissionFailure(error.kind)) {
        _pendingSubmissionCommand = null;
      }
      state = state.copyWith(phase: InventoryPhase.submitFailure, submissionFailureKind: error.kind);
    } finally {
      if (ref.mounted && generation == _generation && state.phase == InventoryPhase.submitting) {
        state = previousState;
      }
    }
  }

  /// Clears pending submission navigation only when its effect identity matches.
  void consumeSubmissionNavigation(UiEffectId id) {
    if (state.submissionNavigationIntent?.id == id) {
      state = state.copyWith(submissionNavigationIntent: null);
    }
  }

  void _returnToCountingAfterSubmissionValidation({
    List<InventoryValidationIssue> validationIssues = const [],
    List<InventorySubmissionFieldError> submissionFieldErrors = const [],
  }) {
    state = state.copyWith(
      phase: InventoryPhase.counting,
      validationIssues: validationIssues,
      submissionFieldErrors: submissionFieldErrors,
      submissionNavigationIntent: BackNavigationIntent(id: _submissionEffectIds!.next()),
    );
  }

  InventorySubmissionCommand _createSubmissionCommand() {
    final operationId = ref.read(inventoryOperationIdFactoryProvider)();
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
      createdAt: ref.read(appClockProvider).now().toUtc(),
    );
  }
}

int? _parseQuantity(String rawValue) {
  final normalized = rawValue.trim();
  if (normalized.isEmpty) return null;
  return int.tryParse(normalized);
}

bool _isQuantityDirty(String rawValue, int? parsedValue, int? baselineValue) {
  if (parsedValue != null) return parsedValue != baselineValue;
  if (rawValue.isEmpty) return baselineValue != null;
  return true;
}

bool _isDefinitiveSubmissionFailure(InventorySubmissionFailureKind kind) => switch (kind) {
  InventorySubmissionFailureKind.invalidRequest ||
  InventorySubmissionFailureKind.unauthorized ||
  InventorySubmissionFailureKind.forbidden ||
  InventorySubmissionFailureKind.conflict ||
  InventorySubmissionFailureKind.expiredOperation ||
  InventorySubmissionFailureKind.incompatibleContract => true,
  InventorySubmissionFailureKind.cancelled ||
  InventorySubmissionFailureKind.timeout ||
  InventorySubmissionFailureKind.connection ||
  InventorySubmissionFailureKind.rateLimited ||
  InventorySubmissionFailureKind.serviceUnavailable ||
  InventorySubmissionFailureKind.unknown => false,
};
