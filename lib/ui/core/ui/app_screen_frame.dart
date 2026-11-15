import 'package:design_system/design_system.dart' as ds;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:material_ui/material_ui.dart';

part 'app_screen_frame.freezed.dart';

/// Accessible loading feedback that blocks screen interactions.
@Freezed(copyWith: false)
abstract class AppScreenLoading with _$AppScreenLoading {
  /// Creates the loading surface description.
  const factory AppScreenLoading({required ds.SemanticId semanticId, String? semanticsLabel}) = _AppScreenLoading;
}

/// App-specific screen behavior composed from provider-free design primitives.
class AppScreenFrame extends StatelessWidget {
  /// Creates a screen frame with screen-owned content and optional blocking feedback.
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

  /// Stable automation identity for this screen or feedback surface.
  final ds.SemanticId semanticId;

  /// Heading displayed in the screen app bar.
  final Widget title;

  /// Content kept mounted while this wrapper supplies layout or feedback.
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

  /// Trailing app-bar actions owned by the screen.
  final List<Widget> actions;

  /// Optional leading app-bar control.
  final Widget? leading;

  /// Optional primary floating screen action.
  final Widget? floatingActionButton;

  /// Optional navigation controls below the screen body.
  final Widget? bottomNavigationBar;

  /// Observable screen state exposed to assistive technology.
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
              appBar: AppBar(
                title: ds.AppBarTitle(child: title),
                leading: leading,
                actions: actions,
              ),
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
