import 'package:design_system/design_system.dart' as ds;
import 'package:flutter/material.dart';

final class AppScreenLoading {
  const AppScreenLoading({required this.semanticId, this.semanticsLabel});

  final String? semanticsLabel;
  final ds.SemanticId semanticId;
}

/// App-specific screen behavior composed from provider-free design primitives.
class AppScreenFrame extends StatelessWidget {
  const AppScreenFrame({
    required this.semanticId,
    required this.title,
    required this.child,
    this.loading,
    this.onRefresh,
    this.actions = const [],
    this.leading,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.semanticsValue,
    super.key,
  });

  final ds.SemanticId semanticId;
  final Widget title;
  final Widget child;

  /// Keeps the child mounted while blocking screen interactions.
  final AppScreenLoading? loading;

  /// Enables pull-to-refresh for the child's primary vertical scrollable.
  ///
  /// The child must contain a vertical ScrollView (also for empty content).
  /// Default scroll physics allow pulling even when content fits the viewport;
  /// explicit physics on the child take precedence. The screen owns refresh
  /// errors and feedback, and the returned future controls the indicator.
  final RefreshCallback? onRefresh;
  final List<Widget> actions;
  final Widget? leading;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final String? semanticsValue;

  @override
  Widget build(BuildContext context) {
    final loading = this.loading;
    final onRefresh = this.onRefresh;
    return Semantics(
      identifier: semanticId.value,
      container: true,
      value: semanticsValue,
      child: Stack(
        children: [
          AbsorbPointer(
            absorbing: loading != null,
            child: Scaffold(
              appBar: AppBar(title: title, leading: leading, actions: actions),
              floatingActionButton: floatingActionButton,
              bottomNavigationBar: bottomNavigationBar,
              body: SafeArea(
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  excludeFromSemantics: true,
                  onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
                  child: onRefresh == null
                      ? child
                      : RefreshIndicator(
                          onRefresh: onRefresh,
                          child: ScrollConfiguration(
                            behavior: ScrollConfiguration.of(context).copyWith(
                              physics: AlwaysScrollableScrollPhysics(
                                parent: ScrollConfiguration.of(context).getScrollPhysics(context),
                              ),
                            ),
                            child: child,
                          ),
                        ),
                ),
              ),
            ),
          ),
          if (loading != null) ...[
            const Positioned.fill(child: ModalBarrier(dismissible: false, color: Colors.black26)),
            Center(
              child: ds.LoadingIndicator(semanticId: loading.semanticId, semanticsLabel: loading.semanticsLabel),
            ),
          ],
        ],
      ),
    );
  }
}
