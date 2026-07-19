import 'package:design_system/design_system.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class WorkflowStep2Screen extends ConsumerStatefulWidget {
  const WorkflowStep2Screen({required this.workflowId, required this.step1ItemId, super.key});
  final String workflowId;
  final String step1ItemId;

  @override
  ConsumerState<WorkflowStep2Screen> createState() => _WorkflowStep2ScreenState();
}

class _WorkflowStep2ScreenState extends ConsumerState<WorkflowStep2Screen> {
  final selectedIds = <String>{};

  @override
  Widget build(BuildContext context) {
    final workflow = ref
        .watch(sessionControllerProvider)
        .configuration!
        .workflows
        .singleWhere((value) => value.workflowId == widget.workflowId);
    final query = (workflowId: widget.workflowId, step1ItemId: widget.step1ItemId);
    final items = ref.watch(step2ItemsProvider(query));
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(workflow.step2.title.resolve(Localizations.localeOf(context).languageCode))),
      bottomNavigationBar: selectedIds.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.medium),
                child: AppButton(
                  automationId: 'workflow.step2.action',
                  label: '${l10n.previewAction} · ${l10n.selectedCount(selectedIds.length)}',
                  expand: true,
                  onPressed: () =>
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.previewMessage))),
                ),
              ),
            ),
      body: Semantics(
        identifier: 'screen.workflow.${widget.workflowId}.step2',
        container: true,
        child: items.when(
          loading: () => const Center(child: AppLoadingIndicator(automationId: 'workflow.step2.loading')),
          error: (_, _) => Center(
            child: AppStateCard(
              automationId: 'workflow.step2.error',
              variant: AppStateCardVariant.error,
              title: l10n.loadError,
              actionLabel: l10n.retry,
              onAction: () => ref.invalidate(step2ItemsProvider(query)),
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
                      Text(l10n.stepTwoCaption, style: Theme.of(context).textTheme.labelLarge),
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
                          automationId: 'workflow.step2.empty',
                          variant: AppStateCardVariant.empty,
                          title: l10n.emptyList,
                        ),
                      )
                    : SliverList.separated(
                        itemCount: values.length,
                        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.small),
                        itemBuilder: (context, index) {
                          final item = values[index];
                          return _Step2Tile(
                            item: item,
                            selected: selectedIds.contains(item.itemId),
                            onChanged: (selected) => setState(() {
                              selected ? selectedIds.add(item.itemId) : selectedIds.remove(item.itemId);
                            }),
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

class _Step2Tile extends StatelessWidget {
  const _Step2Tile({required this.item, required this.selected, required this.onChanged});
  final Step2Item item;
  final bool selected;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => Semantics(
    identifier: 'workflow.step2.item.${item.itemId}',
    selected: selected,
    child: Card(
      child: CheckboxListTile(
        value: selected,
        onChanged: (value) => onChanged(value ?? false),
        title: Text(item.title),
        subtitle: Text('${item.subtitle}\n${item.status}'),
        secondary: Text('${item.quantity} ${item.unit}', style: Theme.of(context).textTheme.titleMedium),
        controlAffinity: ListTileControlAffinity.trailing,
        isThreeLine: true,
      ),
    ),
  );
}
