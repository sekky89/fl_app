import 'package:design_system/design_system.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class WorkflowStep1Screen extends ConsumerWidget {
  const WorkflowStep1Screen({required this.workflowId, super.key});
  final String workflowId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workflow = _workflow(ref, workflowId);
    final items = ref.watch(step1ItemsProvider(workflowId));
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(workflow.step1.title.resolve(Localizations.localeOf(context).languageCode))),
      body: Semantics(
        identifier: 'screen.workflow.$workflowId.step1',
        container: true,
        child: items.when(
          loading: () => const Center(child: AppLoadingIndicator(automationId: 'workflow.step1.loading')),
          error: (_, _) => Center(
            child: AppStateCard(
              automationId: 'workflow.step1.error',
              variant: AppStateCardVariant.error,
              title: l10n.loadError,
              actionLabel: l10n.retry,
              onAction: () => ref.invalidate(step1ItemsProvider(workflowId)),
            ),
          ),
          data: (values) => CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(AppSpacing.medium, AppSpacing.small, AppSpacing.medium, 0),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.stepOneCaption, style: Theme.of(context).textTheme.labelLarge),
                      const SizedBox(height: AppSpacing.xSmall),
                      Text(l10n.itemsCount(values.length)),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.all(AppSpacing.medium),
                sliver: values.isEmpty
                    ? SliverToBoxAdapter(
                        child: AppStateCard(
                          automationId: 'workflow.step1.empty',
                          variant: AppStateCardVariant.empty,
                          title: l10n.emptyList,
                        ),
                      )
                    : SliverList.separated(
                        itemCount: values.length,
                        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.small),
                        itemBuilder: (context, index) {
                          final item = values[index];
                          return _Step1Tile(
                            item: item,
                            onTap: () => context.push(
                              resolveRouteLocation(
                                ref.read(sessionControllerProvider).configuration!,
                                workflow.step2.routeId,
                                {'workflowId': workflowId, 'step1ItemId': item.itemId},
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Step1Tile extends StatelessWidget {
  const _Step1Tile({required this.item, required this.onTap});
  final Step1Item item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    identifier: 'workflow.step1.item.${item.itemId}',
    button: true,
    child: Card(
      child: ListTile(
        minTileHeight: 72,
        title: Text(item.title),
        subtitle: Text(item.subtitle),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Chip(label: Text(item.status)),
            const Icon(Icons.chevron_right),
          ],
        ),
        onTap: onTap,
      ),
    ),
  );
}

WorkflowDefinition _workflow(WidgetRef ref, String workflowId) {
  final configuration = ref.watch(sessionControllerProvider).configuration;
  return configuration!.workflows.singleWhere((value) => value.workflowId == workflowId);
}
