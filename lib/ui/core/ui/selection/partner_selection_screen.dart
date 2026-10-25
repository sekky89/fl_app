import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/ui/selection/partner_selection_contract.dart';
import 'package:fl_app/ui/core/ui/selection/partner_selection_view_model.dart';
import 'package:fl_app/ui/core/ui/selection/selection_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Shared partner screen using a typed flow contract.
class PartnerSelectionScreen extends ConsumerWidget {
  /// Creates a route-owned screen without business route parameters.
  const PartnerSelectionScreen({
    required this.kind,
    required this.data,
    required this.actions,
    required this.title,
    required this.semanticId,
    super.key,
  });

  /// Stable screen identity for independent draft and effect ownership.
  final PartnerScreenKind kind;

  /// Latest immutable flow snapshot.
  final PartnerSelectionData data;

  /// Flow-owned commands.
  final PartnerSelectionActions actions;

  /// Localized heading supplied by the route wrapper.
  final String title;

  /// Existing automation identity supplied by the route wrapper.
  final ds.SemanticId semanticId;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final view = ref.watch(partnerSelectionViewModelProvider(kind));
    final model = ref.read(partnerSelectionViewModelProvider(kind).notifier);
    final l10n = AppLocalizations.of(context);

    return NavigationIntentExecutor(
      configuration: ref.watch(sessionViewProvider).configuration,
      intent: view.navigationIntent,
      onConsumed: model.consumeNavigation,
      logger: ref.watch(appLoggerProvider),
      child: SelectionPage(
        id: semanticId,
        title: title,
        busy: data.busy,
        error: data.error,
        back: model.back,
        retry: () => unawaited(model.reload(actions)),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: ds.AppSpacing.medium),
              child: SelectionSearchField(
                id: LogisticsSemanticIds.itemSearch,
                label: l10n.logisticsSearchChoices,
                value: view.search,
                enabled: !data.busy,
                onChanged: model.search,
              ),
            ),
            Expanded(
              child: Builder(
                builder: (context) {
                  final rows = model.visibleRows(data);
                  if (rows.isEmpty) return Center(child: Text(l10n.emptyList));
                  return ListView.builder(
                    itemCount: rows.length,
                    itemBuilder: (context, index) {
                      final row = rows[index];
                      return Semantics(
                        identifier: LogisticsSemanticIds.partnerRow(row.id).value,
                        child: ds.ListTile(
                          title: Text(row.label),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: data.busy ? null : () => unawaited(model.choose(actions, row.id)),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
