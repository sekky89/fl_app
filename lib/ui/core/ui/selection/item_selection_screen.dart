import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/ui/selection/item_selection_contract.dart';
import 'package:fl_app/ui/core/ui/selection/item_selection_view_model.dart';
import 'package:fl_app/ui/core/ui/selection/selection_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Shared item screen using a typed flow contract.
class ItemSelectionScreen extends ConsumerWidget {
  /// Creates a route-owned screen without business route parameters.
  const ItemSelectionScreen({
    required this.kind,
    required this.data,
    required this.actions,
    required this.title,
    required this.semanticId,
    super.key,
  });

  /// Stable screen identity for independent draft and effect ownership.
  final ItemScreenKind kind;

  /// Latest immutable flow snapshot.
  final ItemSelectionData data;

  /// Flow-owned commands.
  final ItemSelectionActions actions;

  /// Localized heading supplied by the route wrapper.
  final String title;

  /// Existing automation identity supplied by the route wrapper.
  final ds.SemanticId semanticId;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final view = ref.watch(itemSelectionViewModelProvider(kind));
    final model = ref.read(itemSelectionViewModelProvider(kind).notifier);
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
                label: l10n.logisticsSearchItems,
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
                        identifier: LogisticsSemanticIds.candidateRow(row.id).value,
                        child: ds.ListTile(
                          title: Text(row.itemLabel),
                          subtitle: Text('${row.voucherNumber} · ${row.quantity}'),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: data.busy ? null : () => unawaited(model.choose(actions, row)),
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
