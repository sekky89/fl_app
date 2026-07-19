import 'package:design_system/design_system.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/app_router.dart';
import 'package:fl_app/ui/core/responsive_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class MenuScreen extends ConsumerWidget {
  const MenuScreen({required this.configuration, super.key});
  final SessionConfiguration configuration;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final workflows = [...configuration.workflows]..sort((a, b) => a.menuOrder.compareTo(b.menuOrder));
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.menuTitle),
        actions: [
          if (kDebugMode)
            Semantics(
              identifier: MenuAutomationIds.validationLab.value,
              child: IconButton(
                tooltip: l10n.validationLabTitle,
                onPressed: () => context.push('/validation-lab'),
                icon: const Icon(Icons.science_outlined),
              ),
            ),
          IconButton(
            tooltip: l10n.logout,
            onPressed: ref.read(sessionControllerProvider.notifier).logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Semantics(
        identifier: ScreenAutomationIds.menu.value,
        container: true,
        child: ResponsiveContent(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.menuGreeting(configuration.currentUser.displayName),
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: AppSpacing.xSmall),
              Text(l10n.menuDescription, style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: AppSpacing.large),
              LayoutBuilder(
                builder: (context, constraints) {
                  final useIntrinsicList = constraints.maxWidth < 400 || MediaQuery.textScalerOf(context).scale(1) >= 2;
                  if (useIntrinsicList) {
                    return Column(
                      children: [
                        for (final workflow in workflows) ...[
                          _WorkflowCard(configuration: configuration, workflow: workflow),
                          const SizedBox(height: AppSpacing.medium),
                        ],
                      ],
                    );
                  }
                  final columns = constraints.maxWidth >= 760 ? 3 : (constraints.maxWidth >= 480 ? 2 : 1);
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: workflows.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: AppSpacing.medium,
                      mainAxisSpacing: AppSpacing.medium,
                      mainAxisExtent: 200,
                    ),
                    itemBuilder: (context, index) =>
                        _WorkflowCard(configuration: configuration, workflow: workflows[index]),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WorkflowCard extends ConsumerWidget {
  const _WorkflowCard({required this.configuration, required this.workflow});
  final SessionConfiguration configuration;
  final WorkflowDefinition workflow;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final label = workflow.menuLabel.resolve(Localizations.localeOf(context).languageCode);
    void openWorkflow() {
      final flowInstanceId = ref.read(uuidProvider).v4();
      context.push(
        resolveRouteLocation(configuration, workflow.rootRouteId, {
          'workflowId': workflow.workflowId,
          'flowInstanceId': flowInstanceId,
        }),
      );
    }

    return Semantics(
      identifier: MenuAutomationIds.option.value,
      button: true,
      label: label,
      onTap: openWorkflow,
      child: Card(
        child: InkWell(
          onTap: openWorkflow,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.medium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.inventory_2_outlined, color: Theme.of(context).colorScheme.primary, size: 32),
                const SizedBox(height: AppSpacing.large),
                Text(label, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: AppSpacing.xSmall),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        AppLocalizations.of(context).workflowSummary,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.small),
                    const Icon(Icons.arrow_forward),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
