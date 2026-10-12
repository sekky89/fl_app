import 'dart:convert';
import 'dart:typed_data';

import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/logistics/logistics_repository.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/ui/logistics/flow/contracts/logistics_screen_contracts.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'logistics_flow_store.freezed.dart';
part 'logistics_flow_store.g.dart';

/// Unsaved column input, including temporarily invalid numeric text.
@freezed
abstract class CsvColumnDraft with _$CsvColumnDraft {
  /// Creates one semantic field input.
  const factory CsvColumnDraft({required LogisticsCsvField field, required String rawNumber}) = _CsvColumnDraft;
}

/// Unsaved mappings for one voucher type; all types share one draft owner.
@freezed
abstract class CsvTypeDraft with _$CsvTypeDraft {
  /// Creates a type-specific mapping draft.
  const factory CsvTypeDraft({required String voucherType, required List<CsvColumnDraft> columns}) = _CsvTypeDraft;
}

/// Typed logistics flow state.
@freezed
abstract class LogisticsFlowState with _$LogisticsFlowState implements LogisticsHubData, LogisticsWorkData {
  /// Creates the logistics flow state value.
  const factory LogisticsFlowState({
    LogisticsWorkflow? workflow,
    LogisticsMasters? masters,
    @Default(false) bool busy,
    String? error,
    String? notice,
    int? partnerId,
    int? officeId,
    int? destinationId,
    int? ownerOrgId,
    int? lotId,
    int? stockStatusId,
    int? sourceLocationId,
    int? destinationLocationId,
    @Default([]) List<LogisticsCandidate> candidates,
    LogisticsCandidate? candidate,
    LogisticsWorkOrder? order,
    @Default([]) List<LogisticsWorkOrder> upstreamOrders,
    int? upstreamOrderId,
    int? workReservationId,
    @Default([]) List<LogisticsStock> stocks,
    @Default([]) List<LogisticsReservation> reservations,
    @Default([]) List<LogisticsCount> counts,
    int? selectedStockId,
    int? selectedCountId,
    @Default('') String quantity,
    @Default('') String containerCode,
    @Default(false) bool containerSorting,
    @Default('1') String copies,
    @Default([]) List<LogisticsCsvSetting> settings,
    LogisticsCsvSetting? setting,
    @Default('') String settingCode,
    @Default('') String settingName,
    @Default('0') String skipRecords,
    @Default([]) List<CsvTypeDraft> mappingDrafts,
    @Default('') String voucherType,
    @Default('import.csv') String fileName,
    @Default('') String csvText,
    LogisticsCsvFile? csvFile,
    @Default(LogisticsCsvEncoding.utf8) LogisticsCsvEncoding csvEncoding,
    LogisticsImportJob? importJob,
    int? selectedReservationId,
  }) = _LogisticsFlowState;
  const LogisticsFlowState._();

  /// Current field projection derived from the authoritative per-type drafts.
  @override
  String get mappingText =>
      mappingDrafts
          .where((draft) => draft.voucherType == voucherType)
          .firstOrNull
          ?.columns
          .map((column) => '${column.rawNumber}=${column.field.wireKey}')
          .join('\n') ??
      '';

  /// Selected stock derived from the current list snapshot.
  @override
  LogisticsStock? get selectedStock => stocks.where((row) => row.id == selectedStockId).firstOrNull;

  /// Selected count derived from the current list snapshot.
  @override
  LogisticsCount? get selectedCount =>
      counts.where((row) => row.id == selectedCountId && row.approvedAt == null).firstOrNull;

  /// Selected reservation derived from the current list snapshot.
  @override
  LogisticsReservation? get selectedReservation =>
      reservations.where((row) => row.id == selectedReservationId && !row.released).firstOrNull;
}

/// Owns selections, unsaved input and pending-operation identities for one flow.
@riverpod
final class LogisticsFlowStore extends _$LogisticsFlowStore {
  int _generation = 0;

  String? _pendingSignature;
  String? _pendingKey;
  final Map<String, String> _importKeys = {};
  LogisticsRepository get _repository => ref.read(logisticsRepositoryProvider);

  /// Build.
  @override
  LogisticsFlowState build() {
    _generation++;
    ref.watch(logisticsRepositoryProvider);
    return const LogisticsFlowState();
  }

  /// Retry load.
  Future<void> retryLoad() async {
    final workflow = state.workflow;
    if (workflow == null || state.busy) return;
    state = state.copyWith(workflow: null);
    await activate(workflow);
  }

  /// Activate.
  Future<void> activate(LogisticsWorkflow workflow) async {
    if (state.workflow == workflow) return;
    _generation++;
    _pendingSignature = null;
    _pendingKey = null;
    _importKeys.clear();
    state = LogisticsFlowState(workflow: workflow, busy: true);
    final generation = _generation;
    try {
      final masters = await _repository.masters();
      if (!ref.mounted || generation != _generation) return;
      state = state.copyWith(masters: masters, busy: false);
    } on Object catch (error, stackTrace) {
      _failure(error, stackTrace, generation, phase: 'masters');
    }
  }

  /// Updates partner in the current flow.
  void setPartner(int? value) {
    if (state.busy) return;
    state = state.copyWith(
      partnerId: value,
      officeId: null,
      destinationId: null,
      candidates: [],
      candidate: null,
      order: null,
      notice: null,
      settings: [],
      setting: null,
      importJob: null,
      mappingDrafts: [],
      settingCode: '',
      settingName: '',
    );
  }

  /// Updates office in the current flow.
  void setOffice(int? value) => state = state.copyWith(
    officeId: value,
    candidates: [],
    candidate: null,
    order: null,
    settings: [],
    setting: null,
    importJob: null,
    settingCode: '',
    settingName: '',
    mappingDrafts: [],
  );

  /// Updates destination in the current flow.
  void setDestination(int? value) =>
      state = state.copyWith(destinationId: value, candidates: [], candidate: null, order: null);

  /// Chooses a work delivery destination without changing the selected item.
  void setWorkDestination(int? value) => state = state.copyWith(destinationId: value);

  /// Updates owner in the current flow.
  void setOwner(int? value) => state = state.copyWith(
    ownerOrgId: value,
    workReservationId: null,
    selectedStockId: null,
    selectedCountId: null,
    selectedReservationId: null,
    stocks: [],
    reservations: [],
    counts: [],
    notice: null,
  );

  /// Updates lot in the current flow.
  void setLot(int? value) => state = state.copyWith(lotId: value, workReservationId: null);

  /// Updates stock status in the current flow.
  void setStockStatus(int? value) => state = state.copyWith(stockStatusId: value, workReservationId: null);

  /// Updates source in the current flow.
  void setSource(int? value) => state = state.copyWith(sourceLocationId: value, workReservationId: null);

  /// Updates target in the current flow.
  void setTarget(int? value) => state = state.copyWith(destinationLocationId: value);

  /// Updates quantity in the current flow.
  void setQuantity(String value) => state = state.copyWith(quantity: value);

  /// Updates container in the current flow.
  void setContainer(String value) => state = state.copyWith(containerCode: value);

  /// Updates copies in the current flow.
  void setCopies(String value) => state = state.copyWith(copies: value);

  /// Updates sorting in the current flow.
  void setSorting({required bool value}) => state = state.copyWith(containerSorting: value);

  /// Updates setting code in the current flow.
  void setSettingCode(String value) => state = state.copyWith(settingCode: value);

  /// Updates setting name in the current flow.
  void setSettingName(String value) => state = state.copyWith(settingName: value);

  /// Updates skip records in the current flow.
  void setSkipRecords(String value) => state = state.copyWith(skipRecords: value);

  /// Updates mapping column in the current flow.
  void setMappingColumn(LogisticsCsvField field, String column) {
    if (state.voucherType.isEmpty) {
      _invalid();
      return;
    }
    final current = state.mappingDrafts.where((draft) => draft.voucherType == state.voucherType).firstOrNull;
    final columns = [
      for (final input in current?.columns ?? <CsvColumnDraft>[])
        if (input.field != field) input,
      if (column.trim().isNotEmpty) CsvColumnDraft(field: field, rawNumber: column.trim()),
    ];
    state = state.copyWith(
      mappingDrafts: [
        for (final draft in state.mappingDrafts)
          if (draft.voucherType != state.voucherType) draft,
        CsvTypeDraft(voucherType: state.voucherType, columns: List.unmodifiable(columns)),
      ],
    );
  }

  /// Changes the displayed voucher type without discarding any unsaved fields.
  void setVoucherType(String value) => state = state.copyWith(voucherType: value);

  /// Updates file name in the current flow.
  void setFileName(String value) => state = state.copyWith(fileName: value);

  /// Updates csv in the current flow.
  void setCsv(String value) =>
      state = state.copyWith(csvText: value, csvFile: null, csvEncoding: LogisticsCsvEncoding.utf8);

  /// Updates the encoding of the selected CSV file.
  void setEncoding(LogisticsCsvEncoding value) => state = state.copyWith(csvEncoding: value);

  /// Select upstream.
  /// Selects the logical reservation to consume or hand off with this result.
  void selectWorkReservation(int? value) => state = state.copyWith(workReservationId: value);

  /// Loads reservations after the operator selects the source inventory key.
  Future<void> loadWorkReservations() async {
    final owner = state.ownerOrgId;
    if (owner == null) {
      _invalid();
      return;
    }
    await _read((generation) async {
      final stocks = await _repository.stocks(owner);
      final reservations = await _repository.reservations();
      if (ref.mounted && generation == _generation) {
        state = state.copyWith(stocks: stocks, reservations: reservations, workReservationId: null);
      }
    });
  }

  /// Selects the completed inbound work order linked to this shipment.
  void selectUpstream(int? value) => state = state.copyWith(upstreamOrderId: value);

  /// Loads  candidates from the current authenticated scope.
  Future<void> loadCandidates() async {
    final workflow = state.workflow;
    if (state.busy || workflow == null) return;
    if (workflow != LogisticsWorkflow.putaway && state.partnerId == null) {
      _invalid();
      return;
    }
    if (workflow == LogisticsWorkflow.picking && state.officeId == null) {
      _invalid();
      return;
    }
    if (workflow == LogisticsWorkflow.shipping && state.destinationId == null) {
      _invalid();
      return;
    }
    await _read((generation) async {
      final result = await _repository.candidates(
        workflow,
        partnerId: state.partnerId,
        officeId: state.officeId,
        destinationId: state.destinationId,
      );
      if (ref.mounted && generation == _generation) state = state.copyWith(candidates: result);
    });
  }

  /// Choose candidate.
  Future<bool> chooseCandidate(LogisticsCandidate candidate) async {
    final operationGeneration = _generation;
    if (state.busy) return false;
    state = state.copyWith(
      candidate: candidate,
      order: null,
      upstreamOrders: [],
      upstreamOrderId: null,
      quantity: '${candidate.quantity}',
      notice: null,
      lotId: null,
      sourceLocationId: null,
      destinationLocationId: null,
      stockStatusId: null,
      workReservationId: null,
      destinationId: state.workflow == LogisticsWorkflow.shipping
          ? state.destinationId
          : state.workflow == LogisticsWorkflow.sorting || state.workflow == LogisticsWorkflow.labeling
          ? null
          : candidate.deliveryToOfficeId,
    );
    if (state.workflow == LogisticsWorkflow.shipping && candidate.workOrderId == null) {
      await _read((generation) async {
        final orders = await _repository.upstreamOrders(candidate.itemVariantId);
        if (ref.mounted && generation == _generation) state = state.copyWith(upstreamOrders: orders);
      });
    } else {
      await beginWork();
    }
    return ref.mounted && operationGeneration == _generation && state.error == null;
  }

  /// Begin work.
  Future<void> beginWork() async {
    final operationGeneration = _generation;
    final candidate = state.candidate;
    if (candidate == null) return;
    if (state.workflow == LogisticsWorkflow.shipping &&
        candidate.stockType == 'TC2' &&
        state.upstreamOrderId == null &&
        candidate.workOrderId == null) {
      _invalid();
      return;
    }
    await _mutate('order:${candidate.id}:${state.containerSorting}:${state.upstreamOrderId}', (key, generation) async {
      final order = await _repository.workOrder(
        candidate,
        key,
        containerSorting: state.containerSorting,
        upstreamWorkOrderId: state.upstreamOrderId,
      );
      if (ref.mounted && generation == _generation) state = state.copyWith(order: order);
    });
    if (ref.mounted && operationGeneration == _generation && state.error == null) {
      state = state.copyWith(notice: 'prepared');
    }
  }

  /// Create lot.
  Future<void> createLot() async {
    await _mutate('new-lot:${state.candidate?.id}', (key, generation) async {
      final lot = await _repository.createLot(key);
      if (ref.mounted && generation == _generation && state.masters != null) {
        state = state.copyWith(
          masters: state.masters!.copyWith(lots: [...state.masters!.lots, lot]),
          lotId: lot.id,
        );
      }
    });
  }

  /// Opens the native CSV file selector and captures its bounded bytes.
  Future<void> selectFile() => _read((generation) async {
    final file = await _repository.selectCsvFile();
    if (ref.mounted && generation == _generation && file != null) {
      state = state.copyWith(csvFile: file, fileName: file.name, csvText: '');
    }
  });

  /// Select reservation.
  void selectReservation(LogisticsReservation reservation) => state = state.copyWith(
    selectedReservationId: reservation.id,
    selectedStockId: null,
    selectedCountId: null,
    candidate: null,
    quantity: '${reservation.quantity}',
  );

  /// Change reservation.
  Future<void> changeReservation() async {
    final operationGeneration = _generation;
    final reservation = state.selectedReservation;
    final quantity = num.tryParse(state.quantity);
    if (reservation == null ||
        quantity == null ||
        !quantity.isFinite ||
        quantity != quantity.roundToDouble() ||
        quantity <= 0) {
      _invalid();
      return;
    }
    await _mutate(
      'change-reservation:${reservation.id}:${reservation.version}:$quantity',
      (key, generation) => _repository.changeReservation(reservation, quantity, key),
    );
    if (ref.mounted && operationGeneration == _generation && state.error == null) {
      state = state.copyWith(selectedReservationId: null);
      await refreshStock();
    }
  }

  /// Submit work.
  Future<void> submitWork() async {
    final operationGeneration = _generation;
    final snapshot = state;
    final quantity = num.tryParse(snapshot.quantity);
    if (snapshot.order == null ||
        snapshot.workflow == null ||
        quantity == null ||
        !quantity.isFinite ||
        quantity != quantity.roundToDouble() ||
        quantity <= 0 ||
        snapshot.ownerOrgId == null ||
        snapshot.lotId == null ||
        snapshot.stockStatusId == null) {
      _invalid();
      return;
    }
    final workflow = snapshot.workflow!;
    if ((workflow == LogisticsWorkflow.labeling && snapshot.destinationId == null) ||
        (workflow == LogisticsWorkflow.sorting && snapshot.containerSorting && snapshot.containerCode.trim().isEmpty)) {
      _invalid();
      return;
    }
    if ((workflow == LogisticsWorkflow.receiving || workflow == LogisticsWorkflow.putaway) &&
            snapshot.destinationLocationId == null ||
        (workflow == LogisticsWorkflow.picking || workflow == LogisticsWorkflow.shipping) &&
            snapshot.sourceLocationId == null ||
        workflow == LogisticsWorkflow.putaway && snapshot.sourceLocationId == null ||
        workflow == LogisticsWorkflow.sorting &&
            (snapshot.destinationId == null ||
                snapshot.sourceLocationId == null ||
                snapshot.destinationLocationId == null)) {
      _invalid();
      return;
    }
    final command = LogisticsWorkCommand(
      workOrderId: snapshot.order!.id,
      kind: workflow == LogisticsWorkflow.sorting && snapshot.containerSorting ? 'container_sorting' : workflow.name,
      quantity: quantity,
      ownerOrgId: snapshot.ownerOrgId!,
      lotId: snapshot.lotId!,
      stockStatusId: snapshot.stockStatusId!,
      sourceLocationId: snapshot.sourceLocationId,
      destinationLocationId: snapshot.destinationLocationId,
      deliveryToOfficeId: snapshot.destinationId,
      containerCode: snapshot.containerCode.isEmpty ? null : snapshot.containerCode,
      reservationId: snapshot.workReservationId,
    );
    await _mutate('work:$command', (key, generation) async {
      await _repository.executeWork(command, key);
      if (ref.mounted && generation == _generation) state = state.copyWith(notice: 'work_saved', quantity: '');
    });
    if (ref.mounted && operationGeneration == _generation && state.error == null) {
      state = state.copyWith(notice: 'work_saved', quantity: '');
    }
    if (ref.mounted && operationGeneration == _generation && state.error == null) {
      await _read((generation) async {
        final updated = await _repository.workOrder(
          snapshot.candidate!.copyWith(workOrderId: snapshot.order!.id),
          ref.read(logisticsOperationIdFactoryProvider)(),
        );
        if (ref.mounted && generation == _generation) {
          state = state.copyWith(order: updated, quantity: '', notice: 'work_saved');
        }
      });
    }
  }

  /// Reloads execution progress after a partial result or uncertain response.
  Future<void> refreshWorkOrder() async {
    final snapshot = state;
    if (snapshot.candidate == null || snapshot.order == null) return;
    await _read((generation) async {
      final updated = await _repository.workOrder(
        snapshot.candidate!.copyWith(workOrderId: snapshot.order!.id),
        ref.read(logisticsOperationIdFactoryProvider)(),
      );
      if (ref.mounted && generation == _generation) state = state.copyWith(order: updated);
    });
  }

  /// Print label.
  Future<void> printLabel() async {
    final candidate = state.candidate;
    final copies = int.tryParse(state.copies);
    if (candidate == null || state.destinationId == null || copies == null || copies < 1 || copies > 100) {
      _invalid();
      return;
    }
    await _read(
      (generation) => _repository.printLabel(
        partner: _name(state.masters?.organizations, state.partnerId),
        item: candidate.itemLabel,
        destination: _name(state.masters?.offices, state.destinationId),
        copies: copies,
      ),
    );
  }

  /// Refresh stock.
  Future<void> refreshStock() async {
    final owner = state.ownerOrgId;
    if (owner == null) {
      _invalid();
      return;
    }
    await _read((generation) async {
      final stocks = await _repository.stocks(owner);
      final reservations = await _repository.reservations();
      final counts = await _repository.counts();
      if (ref.mounted && generation == _generation) {
        state = state.copyWith(
          stocks: stocks,
          reservations: reservations
              .where((r) => stocks.any((s) => r.allocations.any((a) => a.stockBalanceId == s.id)))
              .toList(),
          counts: counts.where((c) => stocks.any((s) => s.id == c.stockBalanceId)).toList(),
          selectedStockId: stocks.any((row) => row.id == state.selectedStockId) ? state.selectedStockId : null,
          selectedReservationId: reservations.any((row) => row.id == state.selectedReservationId && !row.released)
              ? state.selectedReservationId
              : null,
          selectedCountId: counts.any((row) => row.id == state.selectedCountId && row.approvedAt == null)
              ? state.selectedCountId
              : null,
        );
      }
    });
  }

  /// Select stock.
  void selectStock(LogisticsStock stock) => state = state.copyWith(
    selectedStockId: stock.id,
    selectedCountId: null,
    selectedReservationId: null,
    quantity: '',
    candidate: null,
    notice: null,
  );

  /// Loads outbound voucher details for explicit stock reservation.
  Future<void> reservationCandidates() => _read((generation) async {
    final candidates = await _repository.candidates(LogisticsWorkflow.picking);
    if (ref.mounted && generation == _generation) state = state.copyWith(candidates: candidates);
  });

  /// Select reservation target.
  void selectReservationTarget(LogisticsCandidate candidate) => state = state.copyWith(candidate: candidate);

  /// Reserve.
  Future<void> reserve() async {
    final operationGeneration = _generation;
    final stock = state.selectedStock;
    final candidate = state.candidate;
    final quantity = num.tryParse(state.quantity);
    if (stock == null ||
        candidate == null ||
        quantity == null ||
        !quantity.isFinite ||
        quantity != quantity.roundToDouble() ||
        quantity <= 0) {
      _invalid();
      return;
    }
    await _mutate(
      'reserve:${stock.id}:${candidate.id}:$quantity',
      (key, generation) => _repository.reserve(stock.id, candidate.id, quantity, key),
    );
    if (ref.mounted && operationGeneration == _generation && state.error == null) await refreshStock();
  }

  /// Release.
  Future<void> release(LogisticsReservation reservation) async {
    final operationGeneration = _generation;
    await _mutate(
      'release:${reservation.id}:${reservation.version}',
      (key, generation) => _repository.releaseReservation(reservation, key),
    );
    if (ref.mounted && operationGeneration == _generation && state.error == null) await refreshStock();
  }

  /// Start count.
  Future<void> startCount() async {
    final stock = state.selectedStock;
    if (stock == null) {
      _invalid();
      return;
    }
    await _mutate('count:${stock.id}', (key, generation) async {
      final count = await _repository.startCount(stock.id, key);
      if (ref.mounted && generation == _generation) {
        state = state.copyWith(
          counts: [...state.counts.where((row) => row.id != count.id), count],
          selectedCountId: count.id,
          selectedStockId: null,
          selectedReservationId: null,
          candidate: null,
          quantity: '',
        );
      }
    });
  }

  /// Select count.
  void selectCount(LogisticsCount count) => state = state.copyWith(
    selectedCountId: count.id,
    selectedStockId: null,
    selectedReservationId: null,
    candidate: null,
    quantity: count.countedQuantity?.toString() ?? '',
  );

  /// Record count.
  Future<void> recordCount() async {
    final count = state.selectedCount;
    final quantity = num.tryParse(state.quantity);
    if (count == null ||
        quantity == null ||
        !quantity.isFinite ||
        quantity != quantity.roundToDouble() ||
        quantity < 0) {
      _invalid();
      return;
    }
    await _mutate('count-result:${count.id}:${count.version}:$quantity', (key, generation) async {
      final result = await _repository.recordCount(count, quantity, key);
      if (ref.mounted && generation == _generation) {
        state = state.copyWith(
          counts: [
            for (final row in state.counts)
              if (row.id == result.id) result else row,
          ],
        );
      }
    });
  }

  /// Approve count.
  Future<void> approveCount() async {
    final operationGeneration = _generation;
    final count = state.selectedCount;
    if (count == null || count.countedQuantity == null || num.tryParse(state.quantity) != count.countedQuantity) {
      _invalid();
      return;
    }
    await _mutate('approve:${count.id}:${count.version}', (key, generation) => _repository.approveCount(count, key));
    if (ref.mounted && operationGeneration == _generation && state.error == null) {
      state = state.copyWith(selectedCountId: null);
      await refreshStock();
    }
  }

  /// Loads  settings from the current authenticated scope.
  Future<void> loadSettings() async {
    final org = state.partnerId;
    if (org == null) {
      _invalid();
      return;
    }
    await _read((generation) async {
      final settings = await _repository.csvSettings(org, state.officeId);
      if (ref.mounted && generation == _generation) state = state.copyWith(settings: settings);
    });
  }

  /// Edit setting.
  void editSetting(LogisticsCsvSetting? setting) {
    state = state.copyWith(
      setting: setting,
      settingCode: setting?.code ?? '',
      settingName: setting?.name ?? '',
      skipRecords: '${setting?.skipRecords ?? 0}',
      voucherType: setting?.mappings.firstOrNull?.voucherType ?? '',
      mappingDrafts: [
        for (final mapping in setting?.mappings ?? <LogisticsCsvMapping>[])
          CsvTypeDraft(
            voucherType: mapping.voucherType,
            columns: [
              for (final column in mapping.columns)
                CsvColumnDraft(
                  field: LogisticsCsvField.values.singleWhere((field) => field.wireKey == column.field),
                  rawNumber: '${column.number}',
                ),
            ],
          ),
      ],
    );
  }

  /// Save setting.
  Future<void> saveSetting() async {
    final operationGeneration = _generation;
    final org = state.partnerId;
    final skip = int.tryParse(state.skipRecords);
    final mappings = <LogisticsCsvMapping>[];
    for (final draft in state.mappingDrafts) {
      if (draft.columns.isEmpty) continue;
      final columns = <LogisticsCsvColumn>[];
      for (final input in draft.columns) {
        final number = int.tryParse(input.rawNumber);
        if (number == null || number < 1) {
          _invalid();
          return;
        }
        columns.add(LogisticsCsvColumn(number: number, field: input.field.wireKey));
      }
      mappings.add(LogisticsCsvMapping(voucherType: draft.voucherType, columns: List.unmodifiable(columns)));
    }
    if (org == null ||
        skip == null ||
        skip < 0 ||
        mappings.isEmpty ||
        mappings.any((mapping) => mapping.voucherType.isEmpty) ||
        state.settingCode.trim().isEmpty ||
        state.settingName.trim().isEmpty) {
      _invalid();
      return;
    }
    final original = state.setting;
    final definition = LogisticsCsvSetting(
      id: original?.id,
      orgId: original?.orgId ?? org,
      officeId: original == null ? state.officeId : original.officeId,
      version: original?.version ?? 1,
      code: state.settingCode,
      name: state.settingName,
      skipRecords: skip,
      mappings: List.unmodifiable(mappings),
    );
    await _mutate('setting:$definition', (key, generation) async {
      final result = await _repository.saveCsvSetting(definition, key);
      if (ref.mounted && generation == _generation) editSetting(result);
    });
    if (ref.mounted && operationGeneration == _generation && state.error == null) await loadSettings();
  }

  /// Import csv.
  Future<void> importCsv() async {
    final setting = state.setting;
    if (setting?.id == null ||
        state.voucherType.isEmpty ||
        state.fileName.isEmpty ||
        (state.csvText.isEmpty && state.csvFile == null)) {
      _invalid();
      return;
    }
    final bytes = state.csvFile == null
        ? Uint8List.fromList(utf8.encode(state.csvText))
        : Uint8List.fromList(state.csvFile!.bytes);
    final signature =
        '${setting!.id}:${state.voucherType}:${state.fileName}:${state.csvEncoding.name}:${base64Encode(bytes)}';
    final createKey = _importKeys.putIfAbsent('create:$signature', ref.read(logisticsOperationIdFactoryProvider));
    final uploadKey = _importKeys.putIfAbsent('upload:$signature', ref.read(logisticsOperationIdFactoryProvider));
    await _read((generation) async {
      final job = await _repository.importCsv(
        setting,
        state.voucherType,
        state.fileName,
        bytes,
        createKey,
        uploadKey,
        state.csvEncoding,
      );
      if (ref.mounted && generation == _generation) state = state.copyWith(importJob: job, notice: 'submitted');
    });
  }

  /// Refresh import.
  Future<void> refreshImport() async {
    final job = state.importJob;
    if (job == null) return;
    await _read((generation) async {
      final result = await _repository.importStatus(job.id);
      if (ref.mounted && generation == _generation) state = state.copyWith(importJob: result);
    });
  }

  Future<void> _read(Future<void> Function(int generation) action) async {
    if (state.busy) return;
    final generation = _generation;
    state = state.copyWith(busy: true, error: null);
    try {
      await action(generation);
      if (ref.mounted && generation == _generation) state = state.copyWith(busy: false);
    } on Object catch (error, stackTrace) {
      _failure(error, stackTrace, generation, phase: 'action');
    }
  }

  Future<void> _mutate(String signature, Future<void> Function(String key, int generation) action) async {
    if (state.busy) return;
    if (_pendingSignature != signature) {
      _pendingSignature = signature;
      _pendingKey = ref.read(logisticsOperationIdFactoryProvider)();
    }
    await _read((generation) async {
      await action(_pendingKey!, generation);
      if (!ref.mounted || generation != _generation) return;
      _pendingSignature = null;
      _pendingKey = null;
      if (ref.mounted && generation == _generation) state = state.copyWith(notice: 'saved');
    });
  }

  void _failure(Object error, StackTrace stackTrace, int generation, {required String phase}) {
    if (!ref.mounted || generation != _generation) return;
    if (error is LogisticsFailure) {
      state = state.copyWith(busy: false, error: error.code, notice: null);
      return;
    }
    ref
        .read(appLoggerProvider)
        .error(
          AppLogEvent.logisticsOperationUnexpected,
          error,
          stackTrace,
          context: AppLogContext(attributes: {'workflow': state.workflow?.name ?? 'none', 'phase': phase}),
        );
    state = state.copyWith(busy: false, error: 'unexpected_failure', notice: null);
  }

  void _invalid() => state = state.copyWith(error: 'invalid_input', notice: null);
  String _name(List<LogisticsMaster>? values, int? id) =>
      values?.where((value) => value.id == id).firstOrNull?.label ?? '';
}
