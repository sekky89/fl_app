import 'dart:typed_data';
import 'package:api_client/api_client.dart' as api;
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/logistics/logistics_repository.dart';
import 'package:fl_app/infrastructure/logistics/api_logistics_service.dart';

/// Explicit generated-DTO to domain conversion; no cache or business state.
final class ApiLogisticsRepository implements LogisticsRepository {
  /// Creates a stateless adapter for the authenticated logistics services.
  const ApiLogisticsRepository(this.service);

  /// Service.
  final ApiLogisticsService service;

  /// Masters.
  @override
  Future<LogisticsMasters> masters() => service.request((options) async {
    final dto = (await service.logistics.getLogisticsMasters(
      acceptLanguage: service.acceptLanguage,
      options: options,
    )).data;
    return LogisticsMasters(
      organizations: [
        for (final row in dto.organizations) LogisticsMaster(id: row.id, label: '${row.code} · ${row.name}'),
      ],
      offices: [
        for (final row in dto.offices)
          /// Creates the logistics master value.
          LogisticsMaster(id: row.id, orgId: row.orgId, label: '${row.code} · ${row.name}'),
      ],
      items: [
        for (final row in dto.itemVariants)
          /// Creates the logistics master value.
          LogisticsMaster(
            id: row.id,
            label: [
              row.itemCode,
              row.origin,
              row.specification,
              '${row.packageQuantity}',
            ].whereType<String>().join(' · '),
          ),
      ],
      locations: [for (final row in dto.locations) LogisticsMaster(id: row.id, label: row.name ?? '#${row.id}')],
      lots: [for (final row in dto.lots) LogisticsMaster(id: row.id, label: row.name ?? '#${row.id}')],
      stockStatuses: [for (final row in dto.stockStatuses) LogisticsMaster(id: row.id, label: '#${row.id}')],
    );
  });

  /// Candidates.
  @override
  Future<List<LogisticsCandidate>> candidates(
    LogisticsWorkflow workflow, {
    int? partnerId,
    int? officeId,
    int? destinationId,
  }) => service.request((options) async {
    final result = <LogisticsCandidate>[];

    /// After.
    int? after;
    do {
      final page = (await service.logistics.listLogisticsCandidates(
        kind: api.Kind.fromJson(workflow.name),
        acceptLanguage: service.acceptLanguage,
        partnerOrgId: partnerId,
        officeId: officeId,
        destinationOfficeId: destinationId,
        afterId: after,
        limit: 100,
        options: options,
      )).data;
      result.addAll(
        page.items.map(
          (row) => LogisticsCandidate(
            id: row.voucherDetailId,
            voucherId: row.voucherId,
            voucherNumber: row.voucherNumber,
            itemVariantId: row.itemVariantId,
            quantity: row.quantity,
            itemLabel: [
              row.itemCode,
              row.origin,
              row.specification,
              '${row.packageQuantity} / ${row.looseQuantity}',
            ].whereType<String>().join(' · '),
            workOrderId: row.workOrderId,
            voucherType: row.voucherType,
            stockType: row.logisticsStockTypeCode.json ?? '',
            deliveryToOfficeId: row.deliveryToOfficeId,
            deliveryFromOfficeId: row.deliveryFromOfficeId,
          ),
        ),
      );
      if (page.nextAfterId == after && after != null) throw const FormatException('Pagination failed to advance');
      after = page.nextAfterId;
    } while (after != null);
    return List.unmodifiable(result);
  });

  /// Work order.
  @override
  Future<LogisticsWorkOrder> workOrder(
    LogisticsCandidate candidate,
    String operationKey, {

    /// Container sorting.
    bool containerSorting = false,
    int? upstreamWorkOrderId,
  }) => service.request((options) async {
    final dto = candidate.workOrderId == null
        ? (await service.logistics.createWorkOrder(
            acceptLanguage: service.acceptLanguage,
            idempotencyKey: operationKey,
            body: api.CreateWorkOrderRequest(
              voucherDetailId: candidate.id,
              sortingMethod: containerSorting
                  ? api.CreateWorkOrderRequestSortingMethod.containerSorting
                  : api.CreateWorkOrderRequestSortingMethod.labelingAndSorting,
              upstreamWorkOrderId: upstreamWorkOrderId,
            ),
            options: options,
          )).data
        : (await service.logistics.getWorkOrder(
            workOrderId: candidate.workOrderId!,
            acceptLanguage: service.acceptLanguage,
            options: options,
          )).data;
    return _order(dto);
  });

  /// Upstream orders.
  @override
  Future<List<LogisticsWorkOrder>> upstreamOrders(int itemVariantId) => service.request((options) async {
    final result = <LogisticsWorkOrder>[];

    /// After.
    int? after;
    do {
      final page = (await service.logistics.listWorkOrders(
        itemVariantId: itemVariantId,
        voucherType: api.VoucherType.receipt,
        acceptLanguage: service.acceptLanguage,
        afterId: after,
        limit: 100,
        options: options,
      )).data;
      result.addAll(page.items.map(_order));
      if (page.nextAfterId == after && after != null) throw const FormatException('Pagination failed to advance');
      after = page.nextAfterId;
    } while (after != null);
    return List.unmodifiable(result);
  });

  /// Create lot.
  @override
  Future<LogisticsMaster> createLot(String operationKey) => service.request((options) async {
    final dto = (await service.connection.client.lots.createLot(
      acceptLanguage: service.acceptLanguage,
      idempotencyKey: operationKey,
      body: const api.CreateLotRequest(),
      options: options,
    )).data;
    return LogisticsMaster(id: dto.id, label: dto.name ?? '#${dto.id}');
  });

  /// Selects csv file for the current operation.
  @override
  Future<LogisticsCsvFile?> selectCsvFile() => service.selectCsvFile();

  /// Change reservation.
  @override
  Future<void> changeReservation(LogisticsReservation reservation, num quantity, String operationKey) =>
      service.request((options) async {
        await service.logistics.updateStockReservation(
          reservationId: reservation.id,
          acceptLanguage: service.acceptLanguage,
          idempotencyKey: operationKey,
          body: api.UpdateStockReservationRequest(expectedVersion: reservation.version, quantity: quantity.toInt()),
          options: options,
        );
      });

  /// Execute work.
  @override
  Future<void> executeWork(LogisticsWorkCommand command, String operationKey) => service.request((options) async {
    await service.logistics.recordWorkResult(
      workOrderId: command.workOrderId,
      acceptLanguage: service.acceptLanguage,
      idempotencyKey: operationKey,
      body: api.RecordWorkResultRequest(
        workKind: api.RecordWorkResultRequestWorkKind.fromJson(command.kind),
        quantity: command.quantity.toInt(),
        ownerOrgId: command.ownerOrgId,
        lotId: command.lotId,
        stockStatusId: command.stockStatusId,
        sourceLocationId: command.sourceLocationId,
        destinationLocationId: command.destinationLocationId,
        deliveryToOfficeId: command.deliveryToOfficeId,
        containerCode: command.containerCode,
        reservationId: command.reservationId,
      ),
      options: options,
    );
  });

  /// Stocks.
  @override
  Future<List<LogisticsStock>> stocks(int ownerOrgId) => service.request((options) async {
    final result = <LogisticsStock>[];
    {
      /// After.
      int? after;
      do {
        final page = (await service.logistics.listStockBalances(
          ownerOrgId: ownerOrgId,
          acceptLanguage: service.acceptLanguage,
          afterId: after,
          limit: 100,
          options: options,
        )).data;
        result.addAll(
          page.items.map(
            (row) => LogisticsStock(
              id: row.stockBalanceId,
              ownerOrgId: row.ownerOrgId,
              itemVariantId: row.itemVariantId,
              locationId: row.locationId,
              lotId: row.lotId,
              stockStatusId: row.stockStatusId,
              quantity: row.quantity,
              reservedQuantity: row.reservedQuantity,
              availableQuantity: row.availableQuantity,
            ),
          ),
        );
        if (page.nextAfterId == after && after != null) throw const FormatException('Pagination failed to advance');
        after = page.nextAfterId;
      } while (after != null);
    }
    return List.unmodifiable(result);
  });

  /// Reservations.
  @override
  Future<List<LogisticsReservation>> reservations() => service.request((options) async {
    final result = <LogisticsReservation>[];

    /// After.
    int? after;
    do {
      final page = (await service.logistics.listStockReservations(
        acceptLanguage: service.acceptLanguage,
        afterId: after,
        limit: 100,
        options: options,
      )).data;
      result.addAll(
        page.items.map(
          (row) => LogisticsReservation(
            id: row.reservationId,
            stockBalanceId: row.stockBalanceId,
            voucherDetailId: row.voucherDetailId,
            quantity: row.quantity,
            consumedQuantity: row.consumedQuantity,
            released: row.released,
            version: row.version,
            allocations: [
              for (final allocation in row.allocations)
                LogisticsReservationAllocation(
                  stockBalanceId: allocation.stockBalanceId,
                  quantity: allocation.quantity,
                ),
            ],
          ),
        ),
      );
      if (page.nextAfterId == after && after != null) throw const FormatException('Pagination failed to advance');
      after = page.nextAfterId;
    } while (after != null);
    return List.unmodifiable(result);
  });

  /// Reserve.
  @override
  Future<void> reserve(int stockId, int detailId, num quantity, String operationKey) =>
      service.request((options) async {
        await service.logistics.createStockReservation(
          acceptLanguage: service.acceptLanguage,
          idempotencyKey: operationKey,
          body: api.CreateStockReservationRequest(
            voucherDetailId: detailId,
            stockBalanceId: stockId,
            quantity: quantity.toInt(),
          ),
          options: options,
        );
      });

  /// Release reservation.
  @override
  Future<void> releaseReservation(LogisticsReservation reservation, String operationKey) =>
      service.request((options) async {
        await service.logistics.releaseStockReservation(
          reservationId: reservation.id,
          expectedVersion: reservation.version,
          acceptLanguage: service.acceptLanguage,
          idempotencyKey: operationKey,
          options: options,
        );
      });

  /// Counts.
  @override
  Future<List<LogisticsCount>> counts() => service.request((options) async {
    final result = <LogisticsCount>[];

    /// After.
    int? after;
    do {
      final page = (await service.logistics.listInventoryCounts(
        acceptLanguage: service.acceptLanguage,
        afterId: after,
        limit: 100,
        options: options,
      )).data;
      result.addAll(page.items.map(_count));
      if (page.nextAfterId == after && after != null) throw const FormatException('Pagination failed to advance');
      after = page.nextAfterId;
    } while (after != null);
    return List.unmodifiable(result);
  });

  /// Start count.
  @override
  Future<LogisticsCount> startCount(int stockId, String operationKey) => service.request(
    (options) async => _count(
      (await service.logistics.createInventoryCount(
        acceptLanguage: service.acceptLanguage,
        idempotencyKey: operationKey,
        body: api.CreateInventoryCountRequest(stockBalanceId: stockId),
        options: options,
      )).data,
    ),
  );

  /// Record count.
  @override
  Future<LogisticsCount> recordCount(LogisticsCount count, num quantity, String operationKey) => service.request(
    (options) async => _count(
      (await service.logistics.recordInventoryCount(
        inventoryCountId: count.id,
        acceptLanguage: service.acceptLanguage,
        idempotencyKey: operationKey,
        body: api.RecordInventoryCountRequest(expectedVersion: count.version, quantity: quantity.toInt()),
        options: options,
      )).data,
    ),
  );

  /// Approve count.
  @override
  Future<void> approveCount(LogisticsCount count, String operationKey) => service.request((options) async {
    await service.logistics.approveInventoryCount(
      inventoryCountId: count.id,
      acceptLanguage: service.acceptLanguage,
      idempotencyKey: operationKey,
      body: api.ApproveInventoryCountRequest(expectedVersion: count.version),
      options: options,
    );
  });

  /// Csv settings.
  @override
  Future<List<LogisticsCsvSetting>> csvSettings(int orgId, int? officeId) => service.request((options) async {
    final settings = <LogisticsCsvSetting>[];

    /// After.
    int? after;
    do {
      final page = (await service.connection.client.csvImportSettings.listCsvImportSettings(
        orgId: orgId,
        orgOfficeId: officeId,
        acceptLanguage: service.acceptLanguage,
        afterId: after,
        limit: 100,
        options: options,
      )).data;
      for (final summary in page.items) {
        final dto = (await service.connection.client.csvImportSettings.getCsvImportSetting(
          settingId: summary.settingId,
          acceptLanguage: service.acceptLanguage,
          options: options,
        )).data;
        settings.add(_setting(dto));
      }
      if (page.nextAfterId == after && after != null) throw const FormatException('Pagination failed to advance');
      after = page.nextAfterId;
    } while (after != null);
    return List.unmodifiable(settings);
  });

  /// Save csv setting.
  @override
  Future<LogisticsCsvSetting> saveCsvSetting(LogisticsCsvSetting setting, String operationKey) =>
      service.request((options) async {
        final mappings = [
          for (final mapping in setting.mappings)
            api.CsvTypeMapping(
              voucherType: mapping.voucherType,
              columns: [
                for (final column in mapping.columns)
                  api.CsvColumnMapping(
                    columnNumber: column.number,
                    targetField: api.CsvColumnMappingTargetField.fromJson(column.field),
                  ),
              ],
            ),
        ];
        if (mappings.any(
          (mapping) => mapping.columns.any((column) => column.targetField == api.CsvColumnMappingTargetField.$unknown),
        )) {
          throw const LogisticsFailure('invalid_input');
        }
        final dto = setting.id == null
            ? (await service.connection.client.csvImportSettings.createCsvImportSetting(
                acceptLanguage: service.acceptLanguage,
                idempotencyKey: operationKey,
                body: api.CreateCsvImportSettingRequest(
                  orgId: setting.orgId,
                  orgOfficeId: setting.officeId,
                  code: setting.code,
                  name: setting.name,
                  skipRecords: setting.skipRecords,
                  mappings: mappings,
                ),
                options: options,
              )).data
            : (await service.connection.client.csvImportSettings.updateCsvImportSetting(
                settingId: setting.id!,
                acceptLanguage: service.acceptLanguage,
                idempotencyKey: operationKey,
                body: api.UpdateCsvImportSettingRequest(
                  expectedVersion: setting.version,
                  code: setting.code,
                  name: setting.name,
                  skipRecords: setting.skipRecords,
                  mappings: mappings,
                ),
                options: options,
              )).data;
        return _setting(dto);
      });

  /// Import csv.
  @override
  Future<LogisticsImportJob> importCsv(
    LogisticsCsvSetting setting,
    String voucherType,
    String fileName,
    Uint8List bytes,
    String createKey,
    String uploadKey,
    LogisticsCsvEncoding encoding,
  ) => service.request((options) async {
    final job = (await service.connection.client.voucherImports.createVoucherImportJob(
      voucherType: voucherType,
      acceptLanguage: service.acceptLanguage,
      idempotencyKey: createKey,
      body: api.CreateVoucherImportJobRequest(fileName: fileName, csvSettingId: setting.id!, sourceFormat: 'csv'),
      options: options,
    )).data;
    await service.upload(job.jobId, bytes, uploadKey, encoding);
    return importStatus(job.jobId);
  });

  /// Import status.
  @override
  Future<LogisticsImportJob> importStatus(int id) => service.request((options) async {
    final dto = (await service.connection.client.voucherImports.getVoucherImportJob(
      jobId: id,
      acceptLanguage: service.acceptLanguage,
      options: options,
    )).data;
    return LogisticsImportJob(
      id: dto.jobId,
      state: dto.state.json ?? '',
      failureCode: dto.errorCode,
      processedRecordCount: dto.processedRecordCount,
    );
  });

  /// Print label.
  @override
  Future<void> printLabel({
    required String partner,
    required String item,
    required String destination,
    required int copies,
  }) => service.printLabel(partner: partner, item: item, destination: destination, copies: copies);
}

LogisticsWorkOrder _order(api.LogisticsWorkOrder dto) => LogisticsWorkOrder(
  id: dto.workOrderId,
  quantity: dto.plannedQuantity,
  version: dto.version,
  steps: [
    for (final step in dto.steps)
      /// Creates the logistics work step value.
      LogisticsWorkStep(kind: step.workKind.json ?? '', completedQuantity: step.completedQuantity),
  ],
);
LogisticsCount _count(api.InventoryCount dto) => LogisticsCount(
  id: dto.inventoryCountId,
  stockBalanceId: dto.stockBalanceId,
  baselineQuantity: dto.baselineQuantity,
  countedQuantity: dto.countedQuantity,
  version: dto.version,
  approvedAt: dto.approvedAt?.toIso8601String(),
);
LogisticsCsvSetting _setting(api.CsvImportSetting dto) => LogisticsCsvSetting(
  id: dto.settingId,
  orgId: dto.orgId,
  officeId: dto.orgOfficeId,
  version: dto.version,
  code: dto.code,
  name: dto.name,
  skipRecords: dto.skipRecords,
  mappings: [
    for (final mapping in dto.mappings)
      /// Creates the logistics csv mapping value.
      LogisticsCsvMapping(
        voucherType: mapping.voucherType,
        columns: [
          for (final column in mapping.columns)
            /// Creates the logistics csv column value.
            LogisticsCsvColumn(number: column.columnNumber, field: _csvFieldWire(column.targetField)),
        ],
      ),
  ],
);

String _csvFieldWire(api.CsvColumnMappingTargetField field) {
  final wire = field.json;
  if (wire == null || !LogisticsCsvField.values.any((value) => value.wireKey == wire)) {
    throw const FormatException('Unsupported CSV mapping field');
  }
  return wire;
}
