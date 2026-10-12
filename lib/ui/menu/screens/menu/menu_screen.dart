import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/responsive_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// View-owned callback that executes menu navigation with named route parameters.
typedef MenuOpenRoute =
    void Function({required String routeId, List<RouteParameter> pathParameters, List<RouteParameter> queryParameters});

/// Renders workflows from the validated immutable login-session snapshot.
class MenuScreen extends ConsumerWidget {
  /// Creates a menu from a validated snapshot and View-owned route executors.
  const MenuScreen({
    required this.configuration,
    required this.onOpenRoute,
    required this.onLogoutRequested,
    super.key,
  });

  /// Validated login-session snapshot supplying the menu workflows.
  final SessionConfiguration configuration;

  /// View-owned executor for a selected workflow route.
  final MenuOpenRoute onOpenRoute;

  /// View-owned asynchronous logout action.
  final Future<bool> Function() onLogoutRequested;

  Future<void> _logout(BuildContext context) async {
    final completed = await onLogoutRequested();
    if (!completed && context.mounted) {
      ds.showSnackbar(
        context: context,
        semanticId: FeedbackSemanticIds.error,
        message: AppLocalizations.of(context).logoutFailed,
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final workflows = [...configuration.workflows]..sort((a, b) => a.menuOrder.compareTo(b.menuOrder));
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.menuTitle),
        actions: [
          ds.IconButton(
            semanticId: MenuSemanticIds.logout,
            tooltip: l10n.logout,
            onPressed: () => unawaited(_logout(context)),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Semantics(
        identifier: ScreenSemanticIds.menu.value,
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
                          _WorkflowCard(workflow: workflow, onOpenRoute: onOpenRoute),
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
                    itemBuilder: (context, index) =>
                        _WorkflowCard(workflow: workflows[index], onOpenRoute: onOpenRoute),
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
  const _WorkflowCard({required this.workflow, required this.onOpenRoute});
  final WorkflowDefinition workflow;
  final MenuOpenRoute onOpenRoute;

  @override
  Widget build(BuildContext context) {
    final label = workflow.menuLabel.resolve(Localizations.localeOf(context).languageCode);
    void openWorkflow() {
      onOpenRoute(routeId: workflow.rootRouteId);
    }

    return Semantics(
      identifier: MenuSemanticIds.workflowOption(workflow.workflowId).value,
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
                        workflow.steps
                            .map((step) => step.title.resolve(Localizations.localeOf(context).languageCode))
                            .join(' · '),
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
