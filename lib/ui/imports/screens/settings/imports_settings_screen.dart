import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/imports/screens/imports_stages.dart';
import 'package:fl_app/ui/imports/screens/imports_widgets.dart';
import 'package:fl_app/ui/imports/screens/settings/imports_settings_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Independent settings stage of the imports flow.
class ImportsSettingsScreen extends ConsumerWidget {
  /// Creates the imports settings screen value.
  const ImportsSettingsScreen({required this.partnerId, this.officeId, super.key});

  /// Organization supplied by the route.
  final int partnerId;

  /// Optional office supplied by the route.
  final int? officeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final view = ref.watch(importsSettingsViewModelProvider(partnerId, officeId: officeId));
    final vm = ref.read(importsSettingsViewModelProvider(partnerId, officeId: officeId).notifier);
    final state = view;
    final l10n = AppLocalizations.of(context);
    return NavigationIntentExecutor(
      configuration: ref.watch(sessionViewProvider).configuration,
      intent: view.navigationIntent,
      onConsumed: vm.consumeNavigation,
      onChildReturned: () => unawaited(vm.refresh()),
      logger: ref.watch(appLoggerProvider),
      child: FlowFrame(
        screenId: ScreenSemanticIds.importsSettings,
        title: l10n.logisticsCsvSettingsAndImports,
        busy: state.busy,
        error: state.error,
        notice: state.notice,
        slivers: [
          SliverList.builder(
            itemCount: state.settings.length,
            itemBuilder: (context, index) {
              final setting = state.settings[index];
              return Semantics(
                identifier: ImportsSemanticIds.settingRow(setting.id!).value,
                selected: state.setting?.id == setting.id,
                child: ds.ListTile(
                  title: Text('${setting.code} · ${setting.name}'),

                  onTap: state.busy ? null : () => unawaited(_chooseSetting(context, vm, state, setting)),
                ),
              );
            },
          ),
          flowControls([
            if (state.hasPendingUpdate)
              FlowAction(
                id: FeedbackSemanticIds.errorRetry,
                label: l10n.retry,
                enabled: !state.busy,
                action: vm.retryPending,
              ),
            TextButton(
              onPressed: state.busy ? null : () => unawaited(_chooseSetting(context, vm, state, null)),
              child: Text(l10n.logisticsNewSetting),
            ),
            FlowInput(
              id: LogisticsSemanticIds.csvCode,
              label: l10n.logisticsSettingCode,
              value: state.settingCode,
              enabled: !state.busy,
              onChanged: vm.setSettingCode,
            ),
            FlowInput(
              id: LogisticsSemanticIds.csvName,
              label: l10n.logisticsSettingName,
              value: state.settingName,
              enabled: !state.busy,
              onChanged: vm.setSettingName,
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
                      if (value != null) vm.setVoucherType(value);
                    },
            ),
            FlowInput(
              id: LogisticsSemanticIds.skipRecords,
              label: l10n.logisticsSkipInitialRecords,
              value: state.skipRecords,
              enabled: !state.busy,
              onChanged: vm.setSkipRecords,
              numeric: true,
            ),
            Text(l10n.logisticsColumnMappingOneBasedColumnNumber),
            for (final field in LogisticsCsvField.values)
              FlowInput(
                id: ImportsSemanticIds.mappingField(field.wireKey),
                label: csvFieldLabel(field, l10n),
                value: vm.mappingColumn(field),
                enabled: !state.busy && state.voucherType.isNotEmpty,
                numeric: true,
                onChanged: (value) => vm.setMappingColumn(field, value),
              ),
            FlowAction(
              id: LogisticsSemanticIds.saveCsvSetting,
              label: l10n.logisticsSaveSetting,
              enabled: !state.busy,
              action: vm.saveSetting,
            ),
            TextButton(
              onPressed: state.busy || !state.canUpload ? null : () => vm.openStage(ImportsStage.upload),
              child: Text(l10n.logisticsSelectCsvFile),
            ),
          ]),
        ],
      ),
    );
  }

  Future<void> _chooseSetting(
    BuildContext context,
    ImportsSettingsViewModel vm,
    ImportsSettingsViewState state,
    LogisticsCsvSetting? setting,
  ) async {
    if (state.setting?.id == setting?.id && setting != null) return;
    if (state.hasSettingChanges || state.hasUploadContent) {
      final l10n = AppLocalizations.of(context);
      final discard = await ds.showConfirmDialog(
        context: context,
        semanticId: ImportsSemanticIds.confirmSettingDiscard,
        cancelSemanticId: ImportsSemanticIds.cancelDiscard,
        confirmSemanticId: ImportsSemanticIds.discard,
        title: l10n.logisticsCsvSettingsAndImports,
        message: state.hasUploadContent ? l10n.logisticsChangeImportScope : l10n.logisticsDiscardUnsavedSetting,
        cancelLabel: l10n.cancel,
        confirmLabel: l10n.discard,
        isDestructive: true,
      );
      if (!discard || !context.mounted) return;
    }
    vm.editSetting(setting);
  }
}
