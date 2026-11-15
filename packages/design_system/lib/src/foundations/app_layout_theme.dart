import 'package:material_ui/material_ui.dart';

/// Layout values that Flutter's built-in component themes do not expose.
@immutable
final class AppLayoutThemeData extends ThemeExtension<AppLayoutThemeData> {
  /// Creates layout tokens consumed by custom widgets and catalog specimens.
  const AppLayoutThemeData({
    required this.appBarTitlePadding,
    required this.appBarTitleSpacingWithLeading,
    required this.searchLeadingPadding,
  });

  /// Inset applied by the design-system app-bar title widget.
  final EdgeInsets appBarTitlePadding;

  /// Spacing between the leading control and app-bar title.
  final double appBarTitleSpacingWithLeading;

  /// Inset around the leading icon in search specimens.
  final EdgeInsets searchLeadingPadding;

  @override
  AppLayoutThemeData copyWith({
    EdgeInsets? appBarTitlePadding,
    double? appBarTitleSpacingWithLeading,
    EdgeInsets? searchLeadingPadding,
  }) {
    return AppLayoutThemeData(
      appBarTitlePadding: appBarTitlePadding ?? this.appBarTitlePadding,
      appBarTitleSpacingWithLeading: appBarTitleSpacingWithLeading ?? this.appBarTitleSpacingWithLeading,
      searchLeadingPadding: searchLeadingPadding ?? this.searchLeadingPadding,
    );
  }

  @override
  AppLayoutThemeData lerp(covariant AppLayoutThemeData? other, double t) {
    if (other == null) {
      return this;
    }
    return AppLayoutThemeData(
      appBarTitlePadding: EdgeInsets.lerp(appBarTitlePadding, other.appBarTitlePadding, t)!,
      appBarTitleSpacingWithLeading:
          appBarTitleSpacingWithLeading + (other.appBarTitleSpacingWithLeading - appBarTitleSpacingWithLeading) * t,
      searchLeadingPadding: EdgeInsets.lerp(searchLeadingPadding, other.searchLeadingPadding, t)!,
    );
  }
}
