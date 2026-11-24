import 'dart:typed_data';
import 'package:api_client/api_client.dart' as api;
import 'package:fl_app/domain/core/operation_cancellation.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/infrastructure/logistics/api_logistics_service.dart';

/// Stateless API paging and DTO mapping shared beneath feature-specific repositories.
final class LogisticsApiGateway {
  /// Creates a stateless adapter for the authenticated logistics services.
  const LogisticsApiGateway(this.service);

  /// Service.
  final ApiLogisticsService service;

  /// Masters.
  Future<LogisticsMasters> masters() => service.request((options) async {
    final dto = (await service.logistics.getLogisticsMasters(
      acceptLanguage: service.acceptLanguage,
      cancelToken: options.cancelToken,
      extra: options.extra,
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
        cancelToken: options.cancelToken,
        extra: options.extra,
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
            stockType: switch (row.logisticsStockTypeCode) {
              final api.LogisticsCandidateLogisticsStockTypeCodeKnown code => code.toJson(),
              api.LogisticsCandidateLogisticsStockTypeCodeUnknown() => '',
            },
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
            cancelToken: options.cancelToken,
            extra: options.extra,
          )).data
        : (await service.logistics.getWorkOrder(
            workOrderId: candidate.workOrderId!,
            acceptLanguage: service.acceptLanguage,
            cancelToken: options.cancelToken,
            extra: options.extra,
          )).data;
    return _order(dto);
  });

  /// Upstream orders.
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
        cancelToken: options.cancelToken,
        extra: options.extra,
      )).data;
      result.addAll(page.items.map(_order));
      if (page.nextAfterId == after && after != null) throw const FormatException('Pagination failed to advance');
      after = page.nextAfterId;
    } while (after != null);
    return List.unmodifiable(result);
  });

  /// Create lot.
  Future<LogisticsMaster> createLot(String operationKey) => service.request((options) async {
    final dto = (await service.connection.client.lots.createLot(
      acceptLanguage: service.acceptLanguage,
      idempotencyKey: operationKey,
      body: const api.CreateLotRequest(),
      cancelToken: options.cancelToken,
      extra: options.extra,
    )).data;
    return LogisticsMaster(id: dto.id, label: dto.name ?? '#${dto.id}');
  });

  /// Selects csv file for the current operation.
  Future<LogisticsCsvFile?> selectCsvFile() => service.selectCsvFile();

  /// Change reservation.
  Future<void> changeReservation(LogisticsReservation reservation, num quantity, String operationKey) =>
      service.request((options) async {
        await service.logistics.updateStockReservation(
          reservationId: reservation.id,
          acceptLanguage: service.acceptLanguage,
          idempotencyKey: operationKey,
          body: api.UpdateStockReservationRequest(expectedVersion: reservation.version, quantity: quantity.toInt()),
          cancelToken: options.cancelToken,
          extra: options.extra,
        );
      });

  /// Execute work.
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
      cancelToken: options.cancelToken,
      extra: options.extra,
    );
  });

  /// Stocks.
  Future<List<LogisticsStock>> stocks(int ownerOrgId, {OperationCancellation? cancellation}) =>
      service.request((options) async {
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
              cancelToken: options.cancelToken,
              extra: options.extra,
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
      }, cancellation: cancellation);

  /// Reservations.
  Future<List<LogisticsReservation>> reservations({OperationCancellation? cancellation}) =>
      service.request((options) async {
        final result = <LogisticsReservation>[];

        /// After.
        int? after;
        do {
          final page = (await service.logistics.listStockReservations(
            acceptLanguage: service.acceptLanguage,
            afterId: after,
            limit: 100,
            cancelToken: options.cancelToken,
            extra: options.extra,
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
      }, cancellation: cancellation);

  /// Reserve.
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
          cancelToken: options.cancelToken,
          extra: options.extra,
        );
      });

  /// Release reservation.
  Future<void> releaseReservation(LogisticsReservation reservation, String operationKey) =>
      service.request((options) async {
        await service.logistics.releaseStockReservation(
          reservationId: reservation.id,
          expectedVersion: reservation.version,
          acceptLanguage: service.acceptLanguage,
          idempotencyKey: operationKey,
          cancelToken: options.cancelToken,
          extra: options.extra,
        );
      });

  /// Counts.
  Future<List<LogisticsCount>> counts({OperationCancellation? cancellation}) => service.request((options) async {
    final result = <LogisticsCount>[];

    /// After.
    int? after;
    do {
      final page = (await service.logistics.listInventoryCounts(
        acceptLanguage: service.acceptLanguage,
        afterId: after,
        limit: 100,
        cancelToken: options.cancelToken,
        extra: options.extra,
      )).data;
      result.addAll(page.items.map(_count));
      if (page.nextAfterId == after && after != null) throw const FormatException('Pagination failed to advance');
      after = page.nextAfterId;
    } while (after != null);
    return List.unmodifiable(result);
  }, cancellation: cancellation);

  /// Start count.
  Future<LogisticsCount> startCount(int stockId, String operationKey, {OperationCancellation? cancellation}) =>
      service.request(
        (options) async => _count(
          (await service.logistics.createInventoryCount(
            acceptLanguage: service.acceptLanguage,
            idempotencyKey: operationKey,
            body: api.CreateInventoryCountRequest(stockBalanceId: stockId),
            cancelToken: options.cancelToken,
            extra: options.extra,
          )).data,
        ),
        cancellation: cancellation,
      );

  /// Record count.
  Future<LogisticsCount> recordCount(
    LogisticsCount count,
    num quantity,
    String operationKey, {
    OperationCancellation? cancellation,
  }) => service.request(
    (options) async => _count(
      (await service.logistics.recordInventoryCount(
        inventoryCountId: count.id,
        acceptLanguage: service.acceptLanguage,
        idempotencyKey: operationKey,
        body: api.RecordInventoryCountRequest(expectedVersion: count.version, quantity: quantity.toInt()),
        cancelToken: options.cancelToken,
        extra: options.extra,
      )).data,
    ),
    cancellation: cancellation,
  );

  /// Approve count.
  Future<void> approveCount(LogisticsCount count, String operationKey, {OperationCancellation? cancellation}) =>
      service.request((options) async {
        await service.logistics.approveInventoryCount(
          inventoryCountId: count.id,
          acceptLanguage: service.acceptLanguage,
          idempotencyKey: operationKey,
          body: api.ApproveInventoryCountRequest(expectedVersion: count.version),
          cancelToken: options.cancelToken,
          extra: options.extra,
        );
      }, cancellation: cancellation);

  /// Csv settings.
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
        cancelToken: options.cancelToken,
        extra: options.extra,
      )).data;
      for (final summary in page.items) {
        final dto = (await service.connection.client.csvImportSettings.getCsvImportSetting(
          settingId: summary.settingId,
          acceptLanguage: service.acceptLanguage,
          cancelToken: options.cancelToken,
          extra: options.extra,
        )).data;
        settings.add(_setting(dto));
      }
      if (page.nextAfterId == after && after != null) throw const FormatException('Pagination failed to advance');
      after = page.nextAfterId;
    } while (after != null);
    return List.unmodifiable(settings);
  });

  /// Save csv setting.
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
          (mapping) => mapping.columns.any((column) => column.targetField is api.CsvColumnMappingTargetFieldUnknown),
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
                cancelToken: options.cancelToken,
                extra: options.extra,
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
                cancelToken: options.cancelToken,
                extra: options.extra,
              )).data;
        return _setting(dto);
      });

  /// Import csv.
  Future<LogisticsImportJob> importCsv(
    LogisticsCsvSetting setting,
    String voucherType,
    String fileName,
    Uint8List bytes,
    String createKey,
    String uploadKey,
    LogisticsCsvEncoding encoding, {
    OperationCancellation? cancellation,
  }) => service.request((options) async {
    final job = (await service.connection.client.voucherImports.createVoucherImportJob(
      voucherType: voucherType,
      acceptLanguage: service.acceptLanguage,
      idempotencyKey: createKey,
      body: api.CreateVoucherImportJobRequest(fileName: fileName, csvSettingId: setting.id!, sourceFormat: 'csv'),
      cancelToken: options.cancelToken,
      extra: options.extra,
    )).data;
    await service.upload(job.jobId, bytes, uploadKey, encoding, cancellation: cancellation);
    return await importStatus(job.jobId, cancellation: cancellation);
  }, cancellation: cancellation);

  /// Import status.
  Future<LogisticsImportJob> importStatus(int id, {OperationCancellation? cancellation}) =>
      service.request((options) async {
        final dto = (await service.connection.client.voucherImports.getVoucherImportJob(
          jobId: id,
          acceptLanguage: service.acceptLanguage,
          cancelToken: options.cancelToken,
          extra: options.extra,
        )).data;
        return LogisticsImportJob(
          id: dto.jobId,
          state: switch (dto.state) {
            final api.VoucherImportJobStateKnown state => state.toJson(),
            api.VoucherImportJobStateUnknown() => '',
          },
          failureCode: dto.errorCode,
          processedRecordCount: dto.processedRecordCount,
        );
      }, cancellation: cancellation);

  /// Print label.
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
      LogisticsWorkStep(
        kind: switch (step.workKind) {
          final api.LogisticsWorkStepWorkKindKnown kind => kind.toJson(),
          api.LogisticsWorkStepWorkKindUnknown() => '',
        },
        completedQuantity: step.completedQuantity,
      ),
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
  final wire = switch (field) {
    api.CsvColumnMappingTargetFieldKnown() => field.toJson(),
    api.CsvColumnMappingTargetFieldUnknown() => null,
  };
  if (wire == null || !LogisticsCsvField.values.any((value) => value.wireKey == wire)) {
    throw const FormatException('Unsupported CSV mapping field');
  }
  return wire;
}
