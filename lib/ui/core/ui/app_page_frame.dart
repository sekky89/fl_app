import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:flutter/material.dart';

sealed class AppPageBodyState {
  const AppPageBodyState();
}

final class AppPageReady extends AppPageBodyState {
  const AppPageReady(this.child);

  final Widget child;
}

final class AppPageLoading extends AppPageBodyState {
  const AppPageLoading({required this.automationId, this.semanticsLabel});

  final String? semanticsLabel;
  final ds.AutomationId automationId;
}

final class AppPageFailure extends AppPageBodyState {
  const AppPageFailure({
    required this.title,
    required this.retryLabel,
    required this.onRetry,
    required this.automationId,
    this.message,
  });

  final String title;
  final String? message;
  final String retryLabel;
  final VoidCallback onRetry;
  final ds.AutomationId automationId;
}

/// App-specific page behavior composed from provider-free design primitives.
class AppPageFrame extends StatelessWidget {
  const AppPageFrame({
    required this.automationId,
    required this.title,
    required this.state,
    this.actions = const [],
    this.leading,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.semanticsValue,
    super.key,
  });

  final ds.AutomationId automationId;
  final Widget title;
  final AppPageBodyState state;
  final List<Widget> actions;
  final Widget? leading;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final String? semanticsValue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: title, leading: leading, actions: actions),
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
      body: Semantics(
        identifier: automationId.value,
        container: true,
        value: semanticsValue,
        child: SafeArea(
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            excludeFromSemantics: true,
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            child: switch (state) {
              AppPageReady(:final child) => child,
              AppPageLoading(:final semanticsLabel, automationId: final loadingAutomationId) => Center(
                child: ds.LoadingIndicator(automationId: loadingAutomationId, semanticsLabel: semanticsLabel),
              ),
              AppPageFailure(
                :final title,
                :final message,
                :final retryLabel,
                :final onRetry,
                automationId: final failureAutomationId,
              ) =>
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(ds.AppSpacing.medium),
                    child: ds.StateCard(
                      automationId: failureAutomationId,
                      variant: ds.StateCardVariant.error,
                      title: title,
                      message: message,
                      actionLabel: retryLabel,
                      actionAutomationId: FeedbackAutomationIds.errorRetry,
                      onAction: onRetry,
                    ),
                  ),
                ),
            },
          ),
        ),
      ),
    );
  }
}
