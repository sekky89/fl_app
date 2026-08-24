import 'package:fl_app/app/composition/core/app_clock_provider.dart';
import 'package:fl_app/app/composition/inventory/inventory_repository_providers.dart';
import 'package:fl_app/usecase/inventory/use_cases/submit_inventory_use_case.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/domain/inventory/inventory_repository.dart';
import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:fl_app/ui/core/forms/typed_form_state.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'inventory_flow_view_model.freezed.dart';
part 'inventory_flow_view_model.g.dart';

/// Composition must supply the application action used by this ViewModel.
@riverpod
SubmitInventoryUseCase submitInventoryUseCase(Ref ref) => throw StateError('SubmitInventoryUseCase is not configured.');

/// Composition must supply the login-session metadata for a submission.
@riverpod
InventorySubmissionContext inventorySubmissionContext(Ref ref) =>
    throw StateError('InventorySubmissionContext is not configured.');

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

enum InventoryActionResult { accepted, duplicateScan, invalidState, unknownProduct, validationFailed }

enum InventoryQuantityErrorCode { required, invalidFormat, negative, serverRejected }

@freezed
abstract class InventoryQuantityFieldState
    with _$InventoryQuantityFieldState
    implements TypedFormFieldState<int?, InventoryQuantityErrorCode> {
  const factory InventoryQuantityFieldState({
    required String productId,
    required String rawValue,
    required int? value,
    required InventoryQuantityErrorCode? errorCode,
    required bool isDirty,
  }) = _InventoryQuantityFieldState;
}

@freezed
abstract class InventoryFlowState with _$InventoryFlowState implements TypedFormState {
  const InventoryFlowState._();

  const factory InventoryFlowState({
    required FlowInstanceId flowId,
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
    String? queuedOperationId,
    NavigationIntent? submissionNavigationIntent,
  }) = _InventoryFlowState;

  Map<String, InventoryCountLine> get linesByProductId => {for (final line in lines) line.product.id: line};

  List<InventoryQuantityFieldState> get quantityFields => [
    for (final line in lines) quantityFieldFor(line.product.id)!,
  ];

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

  @override
  bool get isDirty => quantityFields.any((field) => field.isDirty);

  @override
  bool get isValid => quantityFields.every((field) => field.errorCode == null);

  @override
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

typedef InventoryOperationIdFactory = String Function();

@Riverpod(keepAlive: true)
InventoryOperationIdFactory inventoryOperationIdFactory(Ref ref) =>
    () => const Uuid().v4();

@riverpod
final class InventoryFlowViewModel extends _$InventoryFlowViewModel {
  int _generation = 0;
  UiEffectIdSequence? _submissionEffectIds;
  InventoryRequestCancellation? _activeReadCancellation;
  InventorySubmissionCommand? _pendingSubmissionCommand;

  @override
  InventoryFlowState build(FlowInstanceId flowId) {
    _submissionEffectIds ??= UiEffectIdSequence('${flowId.value}:inventory-submission');
    ref.onDispose(() {
      _generation++;
      _activeReadCancellation?.cancel();
    });
    return InventoryFlowState(flowId: flowId);
  }

  Future<void> loadShelves() async {
    if (state.phase == InventoryPhase.loadingShelves) return;
    _pendingSubmissionCommand = null;
    final generation = ++_generation;
    final cancellation = _beginRead();
    state = state.copyWith(
      phase: InventoryPhase.loadingShelves,
      selectedShelf: null,
      lines: const [],
      appliedScanEventIds: const {},
      validationIssues: const [],
      submissionFieldErrors: const [],
      baselineQuantities: const {},
      quantityInputValues: const {},
      receipt: null,
      queuedOperationId: null,
    );
    try {
      final shelves = await ref.read(loadInventoryShelvesUseCaseProvider).execute(cancellation: cancellation);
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
      baselineQuantities: const {},
      quantityInputValues: const {},
      receipt: null,
      queuedOperationId: null,
    );
    try {
      final products = await ref
          .read(loadInventoryProductsUseCaseProvider)
          .execute(shelfId, cancellation: cancellation);
      if (generation != _generation) return;
      state = state.copyWith(
        phase: InventoryPhase.counting,
        lines: [for (final product in products) InventoryCountLine(product: product)],
        baselineQuantities: {for (final product in products) product.id: null},
        quantityInputValues: {for (final product in products) product.id: ''},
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

  InventoryActionResult setCountedQuantity(String productId, int? quantity) {
    return setQuantityInput(productId, quantity?.toString() ?? '');
  }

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

  void returnToCounting() {
    if (state.phase == InventoryPhase.reviewing || state.phase == InventoryPhase.submitFailure) {
      state = state.copyWith(phase: InventoryPhase.counting, validationIssues: const []);
    }
  }

  Future<void> submit() async {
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
    final command = _pendingSubmissionCommand ??= _createSubmissionCommand();
    state = state.copyWith(
      phase: InventoryPhase.submitting,
      submissionFailureKind: null,
      submissionNavigationIntent: null,
    );
    try {
      final outcome = await ref.read(submitInventoryUseCaseProvider).execute(command);
      if (!ref.mounted || generation != _generation) return;
      _pendingSubmissionCommand = null;
      switch (outcome) {
        case InventorySubmissionConfirmed(:final receipt):
          state = state.copyWith(
            phase: InventoryPhase.completed,
            submissionFailureKind: null,
            receipt: receipt,
            queuedOperationId: null,
            baselineQuantities: {for (final line in state.lines) line.product.id: line.countedQuantity},
          );
        case InventorySubmissionQueued(:final operationId):
          state = state.copyWith(
            phase: InventoryPhase.completed,
            submissionFailureKind: null,
            queuedOperationId: operationId,
            receipt: null,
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
      if (_isDefinitiveSubmissionFailure(error.kind)) {
        _pendingSubmissionCommand = null;
      }
      state = state.copyWith(phase: InventoryPhase.submitFailure, submissionFailureKind: error.kind);
    } on Object {
      if (!ref.mounted || generation != _generation) return;
      state = state.copyWith(
        phase: InventoryPhase.submitFailure,
        submissionFailureKind: InventorySubmissionFailureKind.unknown,
      );
    }
  }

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
      retryPolicyId: context.retryPolicyId,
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
