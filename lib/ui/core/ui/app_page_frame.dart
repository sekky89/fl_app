import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:flutter/material.dart';

sealed class AppPageBodyState {
  const AppPageBodyState();
}

final class AppPageReady extends AppPageBodyState {
  const AppPageReady(this.child);

  final Widget child;
}

final class AppPageLoading extends AppPageBodyState {
  const AppPageLoading({required this.semanticId, this.semanticsLabel});

  final String? semanticsLabel;
  final ds.SemanticId semanticId;
}

final class AppPageFailure extends AppPageBodyState {
  const AppPageFailure({
    required this.title,
    required this.retryLabel,
    required this.onRetry,
    required this.semanticId,
    this.message,
  });

  final String title;
  final String? message;
  final String retryLabel;
  final VoidCallback onRetry;
  final ds.SemanticId semanticId;
}

/// App-specific page behavior composed from provider-free design primitives.
class AppPageFrame extends StatelessWidget {
  const AppPageFrame({
    required this.semanticId,
    required this.title,
    required this.state,
    this.actions = const [],
    this.leading,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.semanticsValue,
    super.key,
  });

  final ds.SemanticId semanticId;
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
        identifier: semanticId.value,
        container: true,
        value: semanticsValue,
        child: SafeArea(
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            excludeFromSemantics: true,
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            child: switch (state) {
              AppPageReady(:final child) => child,
              AppPageLoading(:final semanticsLabel, semanticId: final loadingSemanticId) => Center(
                child: ds.LoadingIndicator(semanticId: loadingSemanticId, semanticsLabel: semanticsLabel),
              ),
              AppPageFailure(
                :final title,
                :final message,
                :final retryLabel,
                :final onRetry,
                semanticId: final failureSemanticId,
              ) =>
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(ds.AppSpacing.medium),
                    child: ds.StateCard(
                      semanticId: failureSemanticId,
                      variant: ds.StateCardVariant.error,
                      title: title,
                      message: message,
                      actionLabel: retryLabel,
                      actionSemanticId: FeedbackSemanticIds.errorRetry,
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
