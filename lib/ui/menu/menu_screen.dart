import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/ui/responsive_content.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

typedef MenuOpenRoute =
    void Function({required String routeId, List<RouteParameter> pathParameters, List<RouteParameter> queryParameters});

class MenuScreen extends ConsumerWidget {
  const MenuScreen({
    required this.configuration,
    required this.createFlowInstanceId,
    required this.onOpenRoute,
    required this.onOpenDebugRoute,
    required this.onLogoutRequested,
    super.key,
  });
  final SessionConfiguration configuration;
  final String Function() createFlowInstanceId;
  final MenuOpenRoute onOpenRoute;
  final ValueChanged<DebugNavigationTarget> onOpenDebugRoute;
  final Future<void> Function(BuildContext context) onLogoutRequested;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final workflows = [...configuration.workflows]..sort((a, b) => a.menuOrder.compareTo(b.menuOrder));
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.menuTitle),
        actions: [
          if (kDebugMode)
            ds.IconButton(
              automationId: MenuAutomationIds.validationLab,
              tooltip: l10n.validationLabTitle,
              onPressed: () => onOpenDebugRoute(DebugNavigationTarget.validationLab),
              icon: const Icon(Icons.science_outlined),
            ),
          if (kDebugMode)
            ds.IconButton(
              automationId: MenuAutomationIds.outboxLab,
              tooltip: l10n.outboxLabTitle,
              onPressed: () => onOpenDebugRoute(DebugNavigationTarget.outboxLab),
              icon: const Icon(Icons.outbox_outlined),
            ),
          if (kDebugMode)
            ds.IconButton(
              automationId: MenuAutomationIds.largeListLab,
              tooltip: l10n.largeListLabTitle,
              onPressed: () => onOpenDebugRoute(DebugNavigationTarget.largeListLab),
              icon: const Icon(Icons.view_list_outlined),
            ),
          ds.IconButton(
            automationId: MenuAutomationIds.logout,
            tooltip: l10n.logout,
            onPressed: () => unawaited(onLogoutRequested(context)),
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
              const SizedBox(height: ds.AppSpacing.xSmall),
              Text(l10n.menuDescription, style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: ds.AppSpacing.large),
              LayoutBuilder(
                builder: (context, constraints) {
                  final useIntrinsicList = constraints.maxWidth < 400 || MediaQuery.textScalerOf(context).scale(1) >= 2;
                  if (useIntrinsicList) {
                    return Column(
                      children: [
                        for (final workflow in workflows) ...[
                          _WorkflowCard(
                            workflow: workflow,
                            createFlowInstanceId: createFlowInstanceId,
                            onOpenRoute: onOpenRoute,
                          ),
                          const SizedBox(height: ds.AppSpacing.medium),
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
                      crossAxisSpacing: ds.AppSpacing.medium,
                      mainAxisSpacing: ds.AppSpacing.medium,
                      mainAxisExtent: 200,
                    ),
                    itemBuilder: (context, index) => _WorkflowCard(
                      workflow: workflows[index],
                      createFlowInstanceId: createFlowInstanceId,
                      onOpenRoute: onOpenRoute,
                    ),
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

class _WorkflowCard extends StatelessWidget {
  const _WorkflowCard({required this.workflow, required this.createFlowInstanceId, required this.onOpenRoute});
  final WorkflowDefinition workflow;
  final String Function() createFlowInstanceId;
  final MenuOpenRoute onOpenRoute;

  @override
  Widget build(BuildContext context) {
    final label = workflow.menuLabel.resolve(Localizations.localeOf(context).languageCode);
    void openWorkflow() {
      final flowInstanceId = createFlowInstanceId();
      onOpenRoute(
        routeId: workflow.rootRouteId,
        pathParameters: [
          RouteParameter(name: 'workflowId', value: workflow.workflowId),
          RouteParameter(name: 'flowInstanceId', value: flowInstanceId),
        ],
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
            padding: const EdgeInsets.all(ds.AppSpacing.medium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.inventory_2_outlined, color: Theme.of(context).colorScheme.primary, size: 32),
                const SizedBox(height: ds.AppSpacing.large),
                Text(label, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: ds.AppSpacing.xSmall),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        AppLocalizations.of(context).workflowSummary,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: ds.AppSpacing.small),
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
