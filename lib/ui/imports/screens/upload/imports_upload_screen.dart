import 'dart:async';

import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/imports/screens/imports_widgets.dart';
import 'package:fl_app/ui/imports/screens/upload/imports_upload_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Independent upload stage of the imports flow.
class ImportsUploadScreen extends ConsumerWidget {
  /// Creates the imports upload screen value.
  const ImportsUploadScreen({required this.partnerId, required this.settingId, this.officeId, super.key});

  /// Organization supplied by the route.
  final int partnerId;

  /// Saved setting supplied by the route.
  final int settingId;

  /// Optional office supplied by the route.
  final int? officeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final view = ref.watch(importsUploadViewModelProvider(partnerId, settingId, officeId: officeId));
    final vm = ref.read(importsUploadViewModelProvider(partnerId, settingId, officeId: officeId).notifier);
    final state = view;
    final l10n = AppLocalizations.of(context);
    return NavigationIntentExecutor(
      configuration: ref.watch(sessionViewProvider).configuration,
      intent: view.navigationIntent,
      onConsumed: vm.consumeNavigation,
      onChildReturned: () => unawaited(vm.refresh()),
      logger: ref.watch(appLoggerProvider),
      child: FlowFrame(
        screenId: ScreenSemanticIds.importsUpload,
        title: l10n.logisticsImport,
        busy: state.busy,
        error: state.error,
        notice: state.notice,
        slivers: [
          flowControls([
            if (state.setting case final setting?) Text('${setting.code} · ${setting.name}'),
            DropdownButtonFormField<String>(
              key: ValueKey(state.voucherType),
              initialValue: state.setting?.mappings.any((m) => m.voucherType == state.voucherType) == true
                  ? state.voucherType
                  : null,
              decoration: InputDecoration(labelText: l10n.logisticsVoucherType),
              items: [
                for (final mapping in state.setting?.mappings ?? <LogisticsCsvMapping>[])
                  DropdownMenuItem(value: mapping.voucherType, child: Text(mapping.voucherType)),
              ],
              onChanged: state.busy
                  ? null
                  : (value) {
                      if (value != null) vm.setVoucherType(value);
                    },
            ),
            FlowAction(
              id: LogisticsSemanticIds.selectCsvFile,
              label: l10n.logisticsSelectCsvFile,
              enabled: !state.busy,
              action: vm.selectFile,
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
                      if (value != null) vm.setEncoding(value);
                    },
            ),
            if (state.csvFile != null) Text('${state.csvFile!.name} (${state.csvFile!.bytes.length} bytes)'),
            FlowInput(
              id: LogisticsSemanticIds.csvFileName,
              label: l10n.logisticsCsvFilename,
              value: state.fileName,
              enabled: !state.busy,
              onChanged: vm.setFileName,
            ),
            FlowInput(
              id: LogisticsSemanticIds.csvContent,
              label: l10n.logisticsCsvContent,
              value: state.csvText,
              enabled: !state.busy,
              onChanged: vm.setCsv,
              multiline: true,
            ),
            FlowAction(
              id: LogisticsSemanticIds.importCsv,
              label: view.hasPendingUpload ? l10n.retry : l10n.logisticsUploadAndImportCsv,
              enabled: !state.busy && state.setting?.id != null,
              action: view.hasPendingUpload ? vm.retryPending : vm.importCsv,
            ),
            if (state.importJob case final job?) ...[
              Semantics(
                identifier: LogisticsSemanticIds.importStatus.value,
                liveRegion: true,
                child: Text(
                  '${l10n.logisticsImport} ${job.id}: ${importStateLabel(job.state, l10n)} · ${job.processedRecordCount}',
                ),
              ),
              if (job.failureCode != null) Text(l10n.logisticsImportFailedCheckTheCsvAnd),
              FlowAction(
                id: LogisticsSemanticIds.refreshImport,
                label: l10n.logisticsRefreshImportStatus,
                enabled: !state.busy,
                action: vm.refreshImport,
              ),
            ],
          ]),
        ],
      ),
    );
  }
}
