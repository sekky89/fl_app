import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/logistics/flow/contracts/logistics_screen_contracts.dart';
import 'package:fl_app/ui/logistics/flow/logistics_screen_flow_adapters.dart';
import 'package:fl_app/ui/logistics/screens/logistics_view_models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Registered logistics list screen; business selections belong to the flow.
class LogisticsHubScreen extends ConsumerWidget {
  /// Creates the logistics hub screen value.
  const LogisticsHubScreen({required this.workflow, super.key});

  /// Workflow.
  final LogisticsWorkflow workflow;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(logisticsHubDataProvider);
    final store = ref.read(logisticsHubFlowProvider);
    final viewState = ref.watch(logisticsHubViewModelProvider);
    final viewModel = ref.read(logisticsHubViewModelProvider.notifier);
    final l10n = AppLocalizations.of(context);
    final masters = state.masters;
    final title = _workflowLabel(workflow, l10n: l10n);
    return NavigationIntentExecutor(
      configuration: ref.watch(sessionViewProvider).configuration,
      intent: viewState.navigationIntent,
      onConsumed: viewModel.consumeNavigation,
      logger: ref.watch(appLoggerProvider),
      child: _Frame(
        title: title,
        state: state,
        children: [
          if (masters == null && state.error != null)
            _Action(
              id: FeedbackSemanticIds.errorRetry,
              label: l10n.logisticsRetryLoading,
              enabled: !state.busy,
              action: store.retryLoad,
            ),
          if (masters != null) ...[
            if (workflow != LogisticsWorkflow.putaway && workflow != LogisticsWorkflow.stock)
              _Select(
                id: LogisticsSemanticIds.partner,
                label: l10n.logisticsPartner,
                values: masters.organizations,
                value: state.partnerId,
                enabled: !state.busy,
                onChanged: store.setPartner,
              ),
            if (workflow == LogisticsWorkflow.picking || workflow == LogisticsWorkflow.imports)
              _Select(
                id: LogisticsSemanticIds.office,
                label: l10n.logisticsOffice,
                values: masters.offices.where((o) => o.orgId == state.partnerId).toList(),
                value: state.officeId,
                enabled: !state.busy && state.partnerId != null,
                onChanged: store.setOffice,
              ),
            if (workflow == LogisticsWorkflow.shipping)
              _Select(
                id: LogisticsSemanticIds.destination,
                label: l10n.logisticsDeliveryDestination,
                values: masters.offices,
                value: state.destinationId,
                enabled: !state.busy && state.partnerId != null,
                onChanged: store.setDestination,
              ),
            if (workflow == LogisticsWorkflow.sorting)
              SwitchListTile(
                title: Text(l10n.logisticsContainerSorting),
                value: state.containerSorting,
                onChanged: state.busy ? null : (value) => store.setSorting(value: value),
              ),
            if (workflow == LogisticsWorkflow.stock) _StockPanel(state: state),
            if (workflow == LogisticsWorkflow.imports) _ImportPanel(state: state),
            if (workflow != LogisticsWorkflow.stock && workflow != LogisticsWorkflow.imports) ...[
              _Action(
                id: LogisticsSemanticIds.loadItems,
                label: l10n.logisticsShowItems,
                enabled: !state.busy,
                action: store.loadCandidates,
              ),
              if (state.candidates.isEmpty && !state.busy) Text(l10n.logisticsNoItemsToDisplaySelectFilters),
              _Input(
                id: LogisticsSemanticIds.itemSearch,
                label: l10n.logisticsSearchItems,
                value: viewState.search,
                enabled: !state.busy,
                onChanged: viewModel.search,
              ),
              for (final item in state.candidates.where(
                (item) => item.itemLabel.toLowerCase().contains(viewState.search.toLowerCase()),
              ))
                Semantics(
                  identifier: LogisticsSemanticIds.candidate.value,
                  child: ListTile(
                    title: Text(item.itemLabel),
                    subtitle: Text('${item.voucherNumber} · ${item.quantity}'),
                    trailing: const Icon(Icons.chevron_right),
                    enabled: !state.busy,
                    onTap: () => unawaited(viewModel.select(item)),
                  ),
                ),
            ],
          ],
        ],
      ),
    );
  }
}

/// Registered execution screen consuming the active flow's selected item.
class LogisticsWorkScreen extends ConsumerWidget {
  /// Creates the logistics work screen value.
  const LogisticsWorkScreen({required this.workflow, required this.detailId, super.key});

  /// Workflow.
  final LogisticsWorkflow workflow;

  /// Detail id.
  final int detailId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(logisticsWorkDataProvider);
    final store = ref.read(logisticsWorkFlowProvider);
    final viewState = ref.watch(logisticsWorkViewModelProvider);
    final viewModel = ref.read(logisticsWorkViewModelProvider.notifier);
    final l10n = AppLocalizations.of(context);
    final masters = state.masters;
    final candidate = state.candidate;
    return _Frame(
      title: _workflowLabel(workflow, l10n: l10n),
      state: state,
      children: [
        if (candidate == null || candidate.id != detailId || masters == null)
          Text(l10n.logisticsReturnToTheItemListAnd)
        else ...[
          Text(candidate.itemLabel, style: Theme.of(context).textTheme.titleLarge),
          Text('${candidate.voucherNumber} · ${l10n.logisticsPlanned} ${candidate.quantity}'),
          if (state.order == null && state.notice != 'work_saved') ...[
            if (workflow == LogisticsWorkflow.shipping) ...[
              DropdownButtonFormField<int>(
                initialValue: state.upstreamOrderId,
                decoration: InputDecoration(labelText: l10n.logisticsUpstreamReceivingWorkOrder),
                items: [
                  for (final order in state.upstreamOrders)
                    DropdownMenuItem(value: order.id, child: Text('#${order.id} · ${order.quantity}')),
                ],
                onChanged: state.busy ? null : store.selectUpstream,
              ),
              for (final order in state.upstreamOrders.where((o) => o.id == state.upstreamOrderId))
                for (final step in order.steps)
                  Text('${_kindLabel(step.kind, l10n: l10n)}: ${step.completedQuantity} / ${order.quantity}'),
            ],
            _Action(
              id: LogisticsSemanticIds.prepareWork,
              label: l10n.logisticsPrepareWork,
              enabled: !state.busy,
              action: store.beginWork,
            ),
          ],
          if (state.order != null)
            for (final step in state.order!.steps)
              Text('${_kindLabel(step.kind, l10n: l10n)}: ${step.completedQuantity} / ${state.order!.quantity}'),
          if (workflow == LogisticsWorkflow.sorting || workflow == LogisticsWorkflow.labeling)
            _Select(
              id: LogisticsSemanticIds.delivery,
              label: l10n.logisticsDeliveryDestination,
              values: masters.offices,
              value: state.destinationId,
              enabled: !state.busy,
              onChanged: (value) {
                viewModel.confirmShipment(value: false);
                store.setDestination(value);
              },
            ),
          if (workflow == LogisticsWorkflow.labeling) ...[
            _Input(
              id: LogisticsSemanticIds.printCopies,
              label: l10n.logisticsCopies,
              value: state.copies,
              enabled: !state.busy,
              onChanged: store.setCopies,
              numeric: true,
            ),
            _Action(
              id: LogisticsSemanticIds.printLabel,
              label: l10n.logisticsPrintLabel,
              enabled: !state.busy,
              action: store.printLabel,
            ),
          ],
          if (state.order != null)
            _Action(
              id: LogisticsSemanticIds.prepareWork,
              label: l10n.logisticsRefreshWorkProgress,
              enabled: !state.busy,
              action: store.refreshWorkOrder,
            ),
          _Input(
            id: LogisticsSemanticIds.workQuantity,
            label: l10n.logisticsQuantityCompleted,
            value: state.quantity,
            enabled: !state.busy,
            onChanged: (value) {
              viewModel.confirmShipment(value: false);
              store.setQuantity(value);
            },
            numeric: true,
          ),
          _Select(
            id: LogisticsSemanticIds.owner,
            label: l10n.logisticsStockOwner,
            values: masters.organizations,
            value: state.ownerOrgId,
            enabled: !state.busy,
            onChanged: (value) {
              viewModel.confirmShipment(value: false);
              store.setOwner(value);
            },
          ),
          _Select(
            id: LogisticsSemanticIds.lot,
            label: l10n.logisticsLot,
            values: masters.lots,
            value: state.lotId,
            enabled: !state.busy,
            onChanged: (value) {
              viewModel.confirmShipment(value: false);
              store.setLot(value);
            },
          ),
          _Action(
            id: LogisticsSemanticIds.createLot,
            label: l10n.logisticsCreateUnnamedLot,
            enabled: !state.busy,
            action: store.createLot,
          ),
          _Select(
            id: LogisticsSemanticIds.stockStatus,
            label: l10n.logisticsStockStatus,
            values: masters.stockStatuses,
            value: state.stockStatusId,
            enabled: !state.busy,
            onChanged: (value) {
              viewModel.confirmShipment(value: false);
              store.setStockStatus(value);
            },
          ),
          if (workflow != LogisticsWorkflow.receiving && workflow != LogisticsWorkflow.labeling)
            _Select(
              id: LogisticsSemanticIds.sourceLocation,
              label: l10n.logisticsSourceLocation,
              values: masters.locations,
              value: state.sourceLocationId,
              enabled: !state.busy,
              onChanged: (value) {
                viewModel.confirmShipment(value: false);
                store.setSource(value);
              },
            ),
          if (workflow != LogisticsWorkflow.shipping && workflow != LogisticsWorkflow.labeling)
            _Select(
              id: LogisticsSemanticIds.destinationLocation,
              label: l10n.logisticsDestinationLocation,
              values: masters.locations,
              value: state.destinationLocationId,
              enabled: !state.busy,
              onChanged: (value) {
                viewModel.confirmShipment(value: false);
                store.setTarget(value);
              },
            ),
          if (workflow == LogisticsWorkflow.sorting && state.containerSorting)
            _Input(
              id: LogisticsSemanticIds.container,
              label: l10n.logisticsContainerIdentifier,
              value: state.containerCode,
              enabled: !state.busy,
              onChanged: (value) {
                viewModel.confirmShipment(value: false);
                store.setContainer(value);
              },
            ),
          if (workflow == LogisticsWorkflow.picking || workflow == LogisticsWorkflow.shipping) ...[
            _Action(
              id: LogisticsSemanticIds.reservationTargets,
              label: l10n.logisticsLoadMatchingReservations,
              enabled: !state.busy,
              action: store.loadWorkReservations,
            ),
            DropdownButtonFormField<int>(
              key: ValueKey('work-reservation:${state.workReservationId}'),
              initialValue: state.workReservationId,
              decoration: InputDecoration(labelText: l10n.logisticsReservationWhenReserved),
              items: [
                for (final reservation in state.reservations.where(
                  (r) =>
                      !r.released &&
                      r.voucherDetailId == candidate.id &&
                      state.stocks.any(
                        (stock) =>
                            stock.itemVariantId == candidate.itemVariantId &&
                            stock.ownerOrgId == state.ownerOrgId &&
                            stock.lotId == state.lotId &&
                            stock.stockStatusId == state.stockStatusId &&
                            stock.locationId == state.sourceLocationId &&
                            r.allocations.any(
                              (allocation) => allocation.stockBalanceId == stock.id && allocation.quantity > 0,
                            ),
                      ),
                ))
                  DropdownMenuItem(
                    value: reservation.id,
                    child: Text('#${reservation.id} · ${reservation.quantity - reservation.consumedQuantity}'),
                  ),
              ],
              onChanged: state.busy ? null : store.selectWorkReservation,
            ),
          ],
          if (workflow == LogisticsWorkflow.shipping) ...[
            CheckboxListTile(
              title: Text(l10n.logisticsItemQuantityAndDeliveryDestinationChecked),
              value: viewState.shipmentConfirmed,
              onChanged: state.busy ? null : (value) => viewModel.confirmShipment(value: value ?? false),
            ),
            if (viewState.confirmationRequired) Text(l10n.logisticsShipmentCheckIsRequired),
          ],
          _Action(
            id: LogisticsSemanticIds.confirmWork,
            label: l10n.logisticsConfirmResult,
            enabled: !state.busy && state.order != null,
            action: viewModel.submit,
          ),
        ],
      ],
    );
  }
}

class _StockPanel extends ConsumerWidget {
  const _StockPanel({required this.state});
  final LogisticsHubData state;

  /// En.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final store = ref.read(logisticsHubFlowProvider);
    final masters = state.masters!;

    /// Name.
    String name(List<LogisticsMaster> items, int id) =>
        items.where((item) => item.id == id).firstOrNull?.label ?? '$id';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Select(
          id: LogisticsSemanticIds.stockOwner,
          label: l10n.logisticsStockOwner,
          values: masters.organizations,
          value: state.ownerOrgId,
          enabled: !state.busy,
          onChanged: store.setOwner,
        ),
        _Action(
          id: LogisticsSemanticIds.refreshStock,
          label: l10n.logisticsRefreshStock,
          enabled: !state.busy,
          action: store.refreshStock,
        ),
        for (final stock in state.stocks)
          Semantics(
            identifier: LogisticsSemanticIds.stockRow(stock.id).value,
            child: ListTile(
              title: Text('${name(masters.items, stock.itemVariantId)} · ${name(masters.locations, stock.locationId)}'),
              subtitle: Text(
                '${l10n.logisticsLot}: ${name(masters.lots, stock.lotId)} · ${l10n.logisticsStockStatus}: ${name(masters.stockStatuses, stock.stockStatusId)}\n'
                '${l10n.logisticsOnHandReservedAvailable}: ${stock.quantity} / ${stock.reservedQuantity} / ${stock.availableQuantity}',
              ),
              selected: state.selectedStock?.id == stock.id,
              onTap: state.busy ? null : () => store.selectStock(stock),
            ),
          ),
        if (state.selectedStock != null) ...[
          _Input(
            id: LogisticsSemanticIds.stockQuantity,
            label: l10n.logisticsQuantity,
            value: state.quantity,
            enabled: !state.busy,
            onChanged: store.setQuantity,
            numeric: true,
          ),
          _Action(
            id: LogisticsSemanticIds.reservationTargets,
            label: l10n.logisticsLoadReservationTargets,
            enabled: !state.busy,
            action: store.reservationCandidates,
          ),
          DropdownButtonFormField<int>(
            initialValue: state.candidate?.id,
            decoration: InputDecoration(labelText: l10n.logisticsVoucherDetail),
            items: [
              for (final candidate in state.candidates)
                DropdownMenuItem(
                  value: candidate.id,
                  child: Text('${candidate.voucherNumber} · ${candidate.itemLabel}'),
                ),
            ],
            onChanged: state.busy
                ? null
                : (id) {
                    if (id != null) store.selectReservationTarget(state.candidates.singleWhere((c) => c.id == id));
                  },
          ),
          _Action(
            id: LogisticsSemanticIds.reserveStock,
            label: l10n.logisticsReserveStock,
            enabled: !state.busy && state.candidate != null,
            action: store.reserve,
          ),
          _Action(
            id: LogisticsSemanticIds.startCount,
            label: l10n.logisticsStartInventoryCount,
            enabled: !state.busy,
            action: store.startCount,
          ),
        ],
        Text(l10n.logisticsReservations, style: Theme.of(context).textTheme.titleMedium),
        for (final reservation in state.reservations)
          ListTile(
            title: Text('${l10n.logisticsVoucherDetail} ${reservation.voucherDetailId}: ${reservation.quantity}'),
            subtitle: Text('${l10n.logisticsConsumed}: ${reservation.consumedQuantity}'),
            onTap: state.busy || reservation.released ? null : () => store.selectReservation(reservation),
            trailing: reservation.released
                ? Text(l10n.logisticsReleased)
                : TextButton(
                    onPressed: state.busy ? null : () => unawaited(store.release(reservation)),
                    child: Text(l10n.logisticsRelease),
                  ),
          ),
        if (state.selectedReservation != null) ...[
          _Input(
            id: LogisticsSemanticIds.reservationQuantity,
            label: l10n.logisticsNewReservedQuantity,
            value: state.quantity,
            enabled: !state.busy,
            onChanged: store.setQuantity,
            numeric: true,
          ),
          _Action(
            id: LogisticsSemanticIds.changeReservation,
            label: l10n.logisticsChangeReservation,
            enabled: !state.busy,
            action: store.changeReservation,
          ),
        ],
        Text(l10n.logisticsInventoryCounts, style: Theme.of(context).textTheme.titleMedium),
        for (final count in state.counts)
          ListTile(
            title: Text('${l10n.logisticsStock} ${count.stockBalanceId}'),
            subtitle: Text(
              '${l10n.logisticsBaselineCounted}: ${count.baselineQuantity} / ${count.countedQuantity ?? (l10n.logisticsUncounted)}',
            ),
            trailing: count.approvedAt != null ? Text(l10n.logisticsApproved) : const Icon(Icons.edit_outlined),
            onTap: state.busy || count.approvedAt != null ? null : () => store.selectCount(count),
          ),
        if (state.selectedCount case final count?) ...[
          Text(
            '${l10n.logisticsDifference}: ${count.countedQuantity == null ? '—' : count.countedQuantity! - count.baselineQuantity}',
          ),
          _Input(
            id: LogisticsSemanticIds.countQuantity,
            label: l10n.logisticsCountedQuantityZeroAllowed,
            value: state.quantity,
            enabled: !state.busy,
            onChanged: store.setQuantity,
            numeric: true,
          ),
          _Action(
            id: LogisticsSemanticIds.recordCount,
            label: l10n.logisticsSaveCount,
            enabled: !state.busy,
            action: store.recordCount,
          ),
          _Action(
            id: LogisticsSemanticIds.approveCount,
            label: l10n.logisticsApproveDifferenceAndAdjustStock,
            enabled:
                !state.busy && count.countedQuantity != null && num.tryParse(state.quantity) == count.countedQuantity,
            action: store.approveCount,
          ),
        ],
      ],
    );
  }
}

class _ImportPanel extends ConsumerWidget {
  const _ImportPanel({required this.state});
  final LogisticsHubData state;

  /// En.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final store = ref.read(logisticsHubFlowProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Action(
          id: LogisticsSemanticIds.loadCsvSettings,
          label: l10n.logisticsLoadCsvSettings,
          enabled: !state.busy && state.partnerId != null,
          action: store.loadSettings,
        ),
        for (final setting in state.settings)
          ListTile(
            title: Text('${setting.code} · ${setting.name}'),
            selected: state.setting?.id == setting.id,
            onTap: state.busy ? null : () => store.editSetting(setting),
          ),
        TextButton(onPressed: state.busy ? null : () => store.editSetting(null), child: Text(l10n.logisticsNewSetting)),
        _Input(
          id: LogisticsSemanticIds.csvCode,
          label: l10n.logisticsSettingCode,
          value: state.settingCode,
          enabled: !state.busy,
          onChanged: store.setSettingCode,
        ),
        _Input(
          id: LogisticsSemanticIds.csvName,
          label: l10n.logisticsSettingName,
          value: state.settingName,
          enabled: !state.busy,
          onChanged: store.setSettingName,
        ),
        DropdownButtonFormField<String>(
          key: ValueKey('voucher-type:${state.voucherType}'),
          initialValue: const {'receipt', 'shipment', 'putaway', 'picking'}.contains(state.voucherType)
              ? state.voucherType
              : null,
          decoration: InputDecoration(labelText: l10n.logisticsVoucherType),
          items: [
            DropdownMenuItem(value: 'receipt', child: Text(l10n.logisticsReceipt)),
            DropdownMenuItem(value: 'shipment', child: Text(l10n.logisticsShipment)),
            DropdownMenuItem(value: 'putaway', child: Text(l10n.logisticsPutaway)),
            DropdownMenuItem(value: 'picking', child: Text(l10n.logisticsPicking)),
          ],
          onChanged: state.busy
              ? null
              : (value) {
                  if (value != null) store.setVoucherType(value);
                },
        ),
        _Input(
          id: LogisticsSemanticIds.skipRecords,
          label: l10n.logisticsSkipInitialRecords,
          value: state.skipRecords,
          enabled: !state.busy,
          onChanged: store.setSkipRecords,
          numeric: true,
        ),
        Text(l10n.logisticsColumnMappingOneBasedColumnNumber),
        for (final field in LogisticsCsvField.values)
          _Input(
            id: LogisticsSemanticIds.csvMapping,
            label: _csvFieldLabel(field, l10n),
            value:
                state.mappingText
                    .split('\n')
                    .where((line) => line.endsWith('=${field.wireKey}'))
                    .firstOrNull
                    ?.split('=')
                    .first ??
                '',
            enabled: !state.busy && state.voucherType.isNotEmpty,
            numeric: true,
            onChanged: (value) => store.setMappingColumn(field, value),
          ),
        _Action(
          id: LogisticsSemanticIds.saveCsvSetting,
          label: l10n.logisticsSaveSetting,
          enabled: !state.busy,
          action: store.saveSetting,
        ),
        const Divider(),
        _Action(
          id: LogisticsSemanticIds.selectCsvFile,
          label: l10n.logisticsSelectCsvFile,
          enabled: !state.busy,
          action: store.selectFile,
        ),
        Text(l10n.logisticsMaximum2MibAnd200Records),
        DropdownButtonFormField<LogisticsCsvEncoding>(
          initialValue: state.csvEncoding,
          decoration: InputDecoration(labelText: l10n.logisticsFileEncoding),
          items: const [
            DropdownMenuItem(value: LogisticsCsvEncoding.utf8, child: Text('UTF-8')),
            DropdownMenuItem(value: LogisticsCsvEncoding.shiftJis, child: Text('Shift JIS')),
          ],
          onChanged: state.busy || state.csvFile == null
              ? null
              : (value) {
                  if (value != null) store.setEncoding(value);
                },
        ),
        if (state.csvFile != null) Text('${state.csvFile!.name} (${state.csvFile!.bytes.length} bytes)'),
        _Input(
          id: LogisticsSemanticIds.csvFileName,
          label: l10n.logisticsCsvFilename,
          value: state.fileName,
          enabled: !state.busy,
          onChanged: store.setFileName,
        ),
        _Input(
          id: LogisticsSemanticIds.csvContent,
          label: l10n.logisticsCsvContent,
          value: state.csvText,
          enabled: !state.busy,
          onChanged: store.setCsv,
          multiline: true,
        ),
        _Action(
          id: LogisticsSemanticIds.importCsv,
          label: l10n.logisticsUploadAndImportCsv,
          enabled: !state.busy && state.setting?.id != null,
          action: store.importCsv,
        ),
        if (state.importJob case final job?) ...[
          Semantics(
            identifier: LogisticsSemanticIds.importStatus.value,
            liveRegion: true,
            child: Text(
              '${l10n.logisticsImport} ${job.id}: ${_importStateLabel(job.state, l10n)} · ${job.processedRecordCount}',
            ),
          ),
          if (job.failureCode != null) Text(l10n.logisticsImportFailedCheckTheCsvAnd),
          _Action(
            id: LogisticsSemanticIds.refreshImport,
            label: l10n.logisticsRefreshImportStatus,
            enabled: !state.busy,
            action: store.refreshImport,
          ),
        ],
      ],
    );
  }
}

class _Frame extends StatelessWidget {
  const _Frame({required this.title, required this.state, required this.children});

  /// Title.
  final String title;
  final LogisticsFeedbackData state;

  /// Children.
  final List<Widget> children;
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return PopScope(
      canPop: !state.busy,
      child: Scaffold(
        appBar: AppBar(title: Text(title)),
        body: Semantics(
          identifier: LogisticsSemanticIds.screen.value,
          container: true,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (state.busy) LinearProgressIndicator(semanticsLabel: l10n.loadingSession),
              if (state.error != null)
                Semantics(
                  identifier: LogisticsSemanticIds.error.value,
                  liveRegion: true,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Text(
                      _errorMessage(state.error!, l10n),
                      style: TextStyle(color: Theme.of(context).colorScheme.error),
                    ),
                  ),
                ),
              if (state.notice != null)
                Semantics(
                  identifier: LogisticsSemanticIds.success.value,
                  liveRegion: true,
                  child: Text(
                    state.notice == 'prepared'
                        ? (l10n.logisticsWorkOrderIsReady)
                        : state.notice == 'submitted'
                        ? (l10n.logisticsCsvSubmittedCheckImportStatus)
                        : (l10n.logisticsSavedSuccessfully),
                  ),
                ),
              ...children,
            ],
          ),
        ),
      ),
    );
  }
}

class _Select extends StatelessWidget {
  const _Select({
    required this.id,
    required this.label,
    required this.values,
    required this.value,
    required this.enabled,
    required this.onChanged,
  });
  final ds.SemanticId id;

  /// Label.
  final String label;

  /// Values.
  final List<LogisticsMaster> values;

  /// Value.
  final int? value;

  /// Enabled.
  final bool enabled;
  final ValueChanged<int?> onChanged;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Semantics(
      identifier: id.value,
      child: DropdownButtonFormField<int>(
        key: ValueKey('$id:$value:${values.length}'),
        initialValue: values.any((v) => v.id == value) ? value : null,
        isExpanded: true,
        decoration: InputDecoration(labelText: label),
        items: [
          for (final item in values)
            DropdownMenuItem(
              value: item.id,
              child: Text(item.label, overflow: TextOverflow.ellipsis),
            ),
        ],
        onChanged: enabled ? onChanged : null,
      ),
    ),
  );
}

class _Input extends StatefulWidget {
  const _Input({
    required this.id,
    required this.label,
    required this.value,
    required this.enabled,
    required this.onChanged,
    this.numeric = false,
    this.multiline = false,
  });
  final ds.SemanticId id;

  /// Label.
  final String label;

  /// Value.
  final String value;

  /// Enabled.
  final bool enabled;
  final ValueChanged<String> onChanged;

  /// Numeric.
  final bool numeric;

  /// Multiline.
  final bool multiline;
  @override
  State<_Input> createState() => _InputState();
}

class _InputState extends State<_Input> {
  late final TextEditingController _controller;
  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(_Input oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_controller.text != widget.value) {
      _controller.value = TextEditingValue(
        text: widget.value,
        selection: TextSelection.collapsed(offset: widget.value.length),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Semantics(
      identifier: widget.id.value,
      child: TextField(
        controller: _controller,
        enabled: widget.enabled,
        decoration: InputDecoration(labelText: widget.label),
        keyboardType: widget.numeric
            ? const TextInputType.numberWithOptions(decimal: true)
            : widget.multiline
            ? TextInputType.multiline
            : TextInputType.text,
        maxLines: widget.multiline ? 5 : 1,
        onChanged: widget.onChanged,
      ),
    ),
  );
}

class _Action extends StatelessWidget {
  const _Action({required this.id, required this.label, required this.enabled, required this.action});
  final ds.SemanticId id;

  /// Label.
  final String label;

  /// Enabled.
  final bool enabled;

  /// Function.
  final Future<void> Function() action;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Semantics(
      identifier: id.value,
      child: FilledButton(onPressed: enabled ? () => unawaited(action()) : null, child: Text(label)),
    ),
  );
}

String _workflowLabel(LogisticsWorkflow workflow, {required AppLocalizations l10n}) => switch (workflow) {
  LogisticsWorkflow.receiving => l10n.logisticsReceiving,
  LogisticsWorkflow.putaway => l10n.logisticsPutaway,
  LogisticsWorkflow.picking => l10n.logisticsPicking,
  LogisticsWorkflow.labeling => l10n.logisticsLabeling,
  LogisticsWorkflow.sorting => l10n.logisticsSorting,
  LogisticsWorkflow.shipping => l10n.logisticsShipping,
  LogisticsWorkflow.stock => l10n.logisticsStockReservationsAndInventoryCounts,
  LogisticsWorkflow.imports => l10n.logisticsCsvSettingsAndImports,
};
String _kindLabel(String kind, {required AppLocalizations l10n}) => _workflowLabel(
  LogisticsWorkflow.values.where((w) => w.name == kind).firstOrNull ?? LogisticsWorkflow.sorting,
  l10n: l10n,
);
String _csvFieldLabel(LogisticsCsvField field, AppLocalizations l10n) => switch (field) {
  LogisticsCsvField.voucherNumber => l10n.logisticsVoucherNumber,
  LogisticsCsvField.plannedShipmentDate => l10n.logisticsPlannedShipmentDate,
  LogisticsCsvField.plannedReceiptDate => l10n.logisticsPlannedReceiptDate,
  LogisticsCsvField.plannedWorkDate => l10n.logisticsPlannedWorkDate,
  LogisticsCsvField.deliveryFromOffice => l10n.logisticsOriginOfficeId,
  LogisticsCsvField.deliveryToOffice => l10n.logisticsDestinationOfficeId,
  LogisticsCsvField.finalDeliveryOffice => l10n.logisticsFinalDestinationOfficeId,
  LogisticsCsvField.remarks => l10n.logisticsRemarks,
  LogisticsCsvField.itemVariant => l10n.logisticsItemVariantId,
  LogisticsCsvField.packageQuantity => l10n.logisticsPackageQuantity,
  LogisticsCsvField.looseQuantity => l10n.logisticsLooseQuantity,
  LogisticsCsvField.unitsPerPackage => l10n.logisticsUnitsPerPackage,
  LogisticsCsvField.unitWeight => l10n.logisticsUnitWeight,
  LogisticsCsvField.transactionLineNumber => l10n.logisticsTransactionLineNumber,
  LogisticsCsvField.stockType => l10n.logisticsLogisticsStockType,
  LogisticsCsvField.transactionImportKey => l10n.logisticsTransactionImportKey,
  LogisticsCsvField.voucherImportKey => l10n.logisticsVoucherImportKey,
  LogisticsCsvField.detailImportKey => l10n.logisticsDetailImportKey,
};

String _importStateLabel(String state, AppLocalizations l10n) => switch (state) {
  'pending_upload' => l10n.logisticsImportPendingUpload,
  'queued' => l10n.logisticsImportQueued,
  'processing' => l10n.logisticsImportProcessing,
  'completed' => l10n.logisticsImportCompleted,
  'failed' => l10n.logisticsImportFailed,
  _ => l10n.logisticsImportUnknown,
};

/// Maps known operation conflicts to recovery guidance without renewing a key.
String _errorMessage(String code, AppLocalizations l10n) => switch (code) {
  'unexpected_failure' => l10n.logisticsErrorUnexpected,
  'invalid_input' => l10n.logisticsCheckTheRequiredSelectionsAndQuantity,
  'logistics.execution_conflict' => l10n.logisticsErrorExecutionConflict,
  'request.version_conflict' => l10n.logisticsErrorVersionConflict,
  'stock.count_conflict' => l10n.logisticsErrorCountConflict,
  'stock.reservation_transferred' => l10n.logisticsErrorReservationTransferred,
  'request.in_progress' => l10n.logisticsErrorInProgress,
  'request.expired_idempotency_key' => l10n.logisticsErrorExpiredOperation,
  _ => l10n.logisticsTheOperationFailedRetryOrReload,
};
