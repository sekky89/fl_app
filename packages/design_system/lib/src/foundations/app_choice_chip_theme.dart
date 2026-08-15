import 'package:flutter/material.dart';

/// Theme values for the application single-selection chip.
@immutable
final class AppChoiceChipThemeData
    extends ThemeExtension<AppChoiceChipThemeData> {
  const AppChoiceChipThemeData({
    required this.unselectedBackgroundColor,
    required this.unselectedForegroundColor,
    required this.selectedBackgroundColor,
    required this.selectedForegroundColor,
    required this.borderColor,
    required this.disabledBackgroundColor,
    required this.disabledForegroundColor,
  });

  final Color unselectedBackgroundColor;
  final Color unselectedForegroundColor;
  final Color selectedBackgroundColor;
  final Color selectedForegroundColor;
  final Color borderColor;
  final Color disabledBackgroundColor;
  final Color disabledForegroundColor;

  @override
  AppChoiceChipThemeData copyWith({
    Color? unselectedBackgroundColor,
    Color? unselectedForegroundColor,
    Color? selectedBackgroundColor,
    Color? selectedForegroundColor,
    Color? borderColor,
    Color? disabledBackgroundColor,
    Color? disabledForegroundColor,
  }) {
    return AppChoiceChipThemeData(
      unselectedBackgroundColor:
          unselectedBackgroundColor ?? this.unselectedBackgroundColor,
      unselectedForegroundColor:
          unselectedForegroundColor ?? this.unselectedForegroundColor,
      selectedBackgroundColor:
          selectedBackgroundColor ?? this.selectedBackgroundColor,
      selectedForegroundColor:
          selectedForegroundColor ?? this.selectedForegroundColor,
      borderColor: borderColor ?? this.borderColor,
      disabledBackgroundColor:
          disabledBackgroundColor ?? this.disabledBackgroundColor,
      disabledForegroundColor:
          disabledForegroundColor ?? this.disabledForegroundColor,
    );
  }

  @override
  AppChoiceChipThemeData lerp(
    covariant AppChoiceChipThemeData? other,
    double t,
  ) {
    if (other == null) {
      return this;
    }
    return AppChoiceChipThemeData(
      unselectedBackgroundColor: Color.lerp(
        unselectedBackgroundColor,
        other.unselectedBackgroundColor,
        t,
      )!,
      unselectedForegroundColor: Color.lerp(
        unselectedForegroundColor,
        other.unselectedForegroundColor,
        t,
      )!,
      selectedBackgroundColor: Color.lerp(
        selectedBackgroundColor,
        other.selectedBackgroundColor,
        t,
      )!,
      selectedForegroundColor: Color.lerp(
        selectedForegroundColor,
        other.selectedForegroundColor,
        t,
      )!,
      borderColor: Color.lerp(borderColor, other.borderColor, t)!,
      disabledBackgroundColor: Color.lerp(
        disabledBackgroundColor,
        other.disabledBackgroundColor,
        t,
      )!,
      disabledForegroundColor: Color.lerp(
        disabledForegroundColor,
        other.disabledForegroundColor,
        t,
      )!,
    );
  }
}
