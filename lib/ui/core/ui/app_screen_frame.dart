import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:flutter/material.dart';

sealed class AppScreenBodyState {
  const AppScreenBodyState();
}

final class AppScreenReady extends AppScreenBodyState {
  const AppScreenReady(this.child, {this.loading});

  final Widget child;

  /// Keeps [child] mounted while a screen-wide operation is in progress.
  final AppScreenLoading? loading;
}

final class AppScreenLoading {
  const AppScreenLoading({required this.semanticId, this.semanticsLabel});

  final String? semanticsLabel;
  final ds.SemanticId semanticId;
}

final class AppScreenFailure extends AppScreenBodyState {
  const AppScreenFailure({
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

/// App-specific screen behavior composed from provider-free design primitives.
class AppScreenFrame extends StatelessWidget {
  const AppScreenFrame({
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
  final AppScreenBodyState state;
  final List<Widget> actions;
  final Widget? leading;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final String? semanticsValue;

  @override
  Widget build(BuildContext context) {
    final overlay = switch (state) {
      AppScreenReady(:final loading) => loading,
      _ => null,
    };
    return Semantics(
      identifier: semanticId.value,
      container: true,
      value: semanticsValue,
      child: Stack(
        children: [
          AbsorbPointer(
            absorbing: overlay != null,
            child: Scaffold(
              appBar: AppBar(title: title, leading: leading, actions: actions),
              floatingActionButton: floatingActionButton,
              bottomNavigationBar: bottomNavigationBar,
              body: SafeArea(
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  excludeFromSemantics: true,
                  onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
                  child: switch (state) {
                    AppScreenReady(:final child) => child,
                    AppScreenFailure(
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
          ),
          if (overlay != null) ...[
            const Positioned.fill(child: ModalBarrier(dismissible: false, color: Colors.black26)),
            Center(
              child: ds.LoadingIndicator(semanticId: overlay.semanticId, semanticsLabel: overlay.semanticsLabel),
            ),
          ],
        ],
      ),
    );
  }
}
