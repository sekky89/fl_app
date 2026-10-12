import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/receiving/flow/receiving_screen_flow_adapters.dart';
import 'package:fl_app/ui/receiving/screens/item/receiving_item_view_model.dart';
import 'package:fl_app/ui/receiving/screens/receiving_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Independent receiving item screen using only its stage contract.
class ReceivingItemScreen extends ConsumerWidget {
  /// Creates a route-owned screen without business route parameters.
  const ReceivingItemScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(receivingItemDataProvider);
    final view = ref.watch(receivingItemViewModelProvider);
    final model = ref.read(receivingItemViewModelProvider.notifier);
    final l10n = AppLocalizations.of(context);

    return NavigationIntentExecutor(
      configuration: ref.watch(sessionViewProvider).configuration,
      intent: view.navigationIntent,
      onConsumed: model.consumeNavigation,
      logger: ref.watch(appLoggerProvider),
      child: ReceivingPage(
        id: ScreenSemanticIds.receivingItem,
        title: l10n.logisticsReceiving,
        busy: data.busy,
        error: data.error,
        back: model.back,
        retry: () => unawaited(model.reload()),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: ds.AppSpacing.medium),
              child: ReceivingField(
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
                  final rows = data.candidates
                      .where(
                        (row) =>
                            '${row.itemLabel} ${row.voucherNumber}'.toLowerCase().contains(view.search.toLowerCase()),
                      )
                      .toList(growable: false);
                  if (rows.isEmpty) return Center(child: Text(l10n.emptyList));
                  return ListView.builder(
                    itemCount: rows.length,
                    itemBuilder: (context, index) {
                      final row = rows[index];
                      return Semantics(
                        identifier: LogisticsSemanticIds.candidateRow(row.id).value,
                        child: ListTile(
                          title: Text(row.itemLabel),
                          subtitle: Text('${row.voucherNumber} · ${row.quantity}'),
                          enabled: !data.busy,
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => unawaited(model.choose(row)),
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
