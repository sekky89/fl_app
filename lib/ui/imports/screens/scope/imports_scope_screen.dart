import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/imports/flow/contracts/imports_screen_contracts.dart';
import 'package:fl_app/ui/imports/flow/imports_screen_adapters.dart';
import 'package:fl_app/ui/imports/screens/imports_widgets.dart';
import 'package:fl_app/ui/imports/screens/scope/imports_scope_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Independent scope stage of the imports flow.
class ImportsScopeScreen extends ConsumerWidget {
  /// Creates the imports scope screen value.
  const ImportsScopeScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final view = ref.watch(importsScopeViewModelProvider);
    final vm = ref.read(importsScopeViewModelProvider.notifier);
    final state = ref.watch(importsScopeDataProvider);
    final l10n = AppLocalizations.of(context);
    return NavigationIntentExecutor(
      configuration: ref.watch(sessionViewProvider).configuration,
      intent: view.navigationIntent,
      onConsumed: vm.consumeNavigation,
      logger: ref.watch(appLoggerProvider),
      child: FlowFrame(
        screenId: ScreenSemanticIds.importsScope,
        title: l10n.logisticsCsvSettingsAndImports,
        busy: state.busy,
        error: state.error,
        notice: state.notice,
        slivers: [
          flowControls([
            if (state.masters == null)
              FlowAction(
                id: FeedbackSemanticIds.errorRetry,
                label: l10n.logisticsRetryLoading,
                enabled: !state.busy,
                action: vm.retryLoad,
              ),
            if (state.masters case final masters?) ...[
              FlowSelect(
                id: LogisticsSemanticIds.partner,
                label: l10n.logisticsPartner,
                values: masters.organizations,
                value: state.partnerId,
                enabled: !state.busy,
                onChanged: (value) =>
                    unawaited(_changeScope(context, state, () => vm.setPartner(value), state.partnerId != value)),
              ),
              FlowSelect(
                id: LogisticsSemanticIds.office,
                label: l10n.logisticsOffice,
                values: masters.offices.where((o) => o.orgId == state.partnerId).toList(),
                value: state.officeId,
                enabled: !state.busy && state.partnerId != null,
                onChanged: (value) =>
                    unawaited(_changeScope(context, state, () => vm.setOffice(value), state.officeId != value)),
              ),
            ],
            FlowAction(
              id: LogisticsSemanticIds.loadCsvSettings,
              label: l10n.logisticsLoadCsvSettings,
              enabled: !state.busy && state.partnerId != null,
              action: vm.loadAndOpenSettings,
            ),
          ]),
        ],
      ),
    );
  }

  Future<void> _changeScope(BuildContext context, ImportsScopeData state, VoidCallback change, bool changed) async {
    if (!changed) return;
    if (state.hasScopeContent) {
      final l10n = AppLocalizations.of(context);
      final discard = await ds.showConfirmDialog(
        context: context,
        semanticId: ImportsSemanticIds.confirmScopeChange,
        cancelSemanticId: ImportsSemanticIds.cancelDiscard,
        confirmSemanticId: ImportsSemanticIds.discard,
        title: l10n.logisticsCsvSettingsAndImports,
        message: l10n.logisticsChangeImportScope,
        cancelLabel: l10n.cancel,
        confirmLabel: l10n.discard,
        isDestructive: true,
      );
      if (!discard || !context.mounted) return;
    }
    change();
  }
}
