import 'package:material_ui/material_ui.dart';
// Dev-only catalog support; Widgetbook remains a package dev dependency.
// ignore: depend_on_referenced_packages
import 'package:widgetbook/widgetbook.dart';
// Catalog metadata stays in dev dependencies and is excluded from production exports.
// ignore: depend_on_referenced_packages
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// Spacing values used by shared application components.
abstract final class AppSpacing {
  /// Spacing of 4 logical pixels.
  static const double xSmall = 4;

  /// Spacing of 8 logical pixels.
  static const double small = 8;

  /// Spacing of 16 logical pixels.
  static const double medium = 16;

  /// Spacing of 24 logical pixels.
  static const double large = 24;

  /// Spacing of 32 logical pixels.
  static const double xLarge = 32;
}

/// Corner radii used by shared application components.
abstract final class AppRadii {
  /// Corner radius of 8 logical pixels.
  static const double small = 8;

  /// Corner radius of 12 logical pixels.
  static const double medium = 12;

  /// Corner radius of 20 logical pixels.
  static const double large = 20;
}

/// Application-specific semantic colors that are not represented by
/// [ColorScheme].
@immutable
final class AppColors extends ThemeExtension<AppColors> {
  /// Creates paired semantic colors for success and warning feedback.
  const AppColors({required this.success, required this.onSuccess, required this.warning, required this.onWarning});

  /// Background color for successful outcomes.
  final Color success;

  /// Foreground color suitable for the success background.
  final Color onSuccess;

  /// Background color for warnings.
  final Color warning;

  /// Foreground color suitable for the warning background.
  final Color onWarning;

  @override
  AppColors copyWith({Color? success, Color? onSuccess, Color? warning, Color? onWarning}) {
    return AppColors(
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      warning: warning ?? this.warning,
      onWarning: onWarning ?? this.onWarning,
    );
  }

  @override
  AppColors lerp(covariant AppColors? other, double t) {
    if (other == null) {
      return this;
    }
    return AppColors(
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      onWarning: Color.lerp(onWarning, other.onWarning, t)!,
    );
  }
}

/// Accesses required application color extensions on a Material theme.
extension AppThemeData on ThemeData {
  /// Semantic colors; the theme must have registered [AppColors].
  AppColors get appColors {
    final colors = extension<AppColors>();
    assert(colors != null, 'AppColors must be registered on ThemeData.');
    return colors!;
  }
}

/// Displays semantic backgrounds with their paired foreground colors.
class ColorPaletteCatalogSpecimen extends StatelessWidget {
  /// Creates the semantic palette preview for the active theme.
  const ColorPaletteCatalogSpecimen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final appColors = Theme.of(context).appColors;
    final colors = <(String, Color, Color)>[
      ('Primary', scheme.primary, scheme.onPrimary),
      ('Secondary', scheme.secondary, scheme.onSecondary),
      ('Surface', scheme.surface, scheme.onSurface),
      ('Error', scheme.error, scheme.onError),
      ('Success', appColors.success, appColors.onSuccess),
      ('Warning', appColors.warning, appColors.onWarning),
    ];
    return SizedBox(
      width: 560,
      child: Wrap(
        spacing: AppSpacing.medium,
        runSpacing: AppSpacing.medium,
        children: [
          for (final (name, background, foreground) in colors)
            Container(
              width: 168,
              height: 96,
              padding: const EdgeInsets.all(AppSpacing.medium),
              decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(AppRadii.medium)),
              alignment: Alignment.bottomLeft,
              child: Text(name, style: Theme.of(context).textTheme.labelLarge?.copyWith(color: foreground)),
            ),
        ],
      ),
    );
  }
}

/// Widgetbook entry point for exercising this component under the active theme.
@widgetbook.UseCase(name: 'Semantic palette', type: ColorPaletteCatalogSpecimen, path: '[Foundations]')
Widget colorPaletteUseCase(BuildContext context) => const SingleChildScrollView(child: ColorPaletteCatalogSpecimen());

/// Compares one sample text across the Material typography scale.
class TypographyCatalogSpecimen extends StatelessWidget {
  /// Creates a typography comparison using the supplied sample text.
  const TypographyCatalogSpecimen({required this.sampleText, super.key});

  /// Text rendered at every typography level for comparison.
  final String sampleText;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final styles = <(String, TextStyle?)>[
      ('Display small', textTheme.displaySmall),
      ('Headline medium', textTheme.headlineMedium),
      ('Title large', textTheme.titleLarge),
      ('Body large', textTheme.bodyLarge),
      ('Body medium', textTheme.bodyMedium),
      ('Label large', textTheme.labelLarge),
    ];
    return SizedBox(
      width: 640,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (name, style) in styles) ...[
            Text(name, style: textTheme.labelSmall),
            Text(sampleText, style: style),
            const SizedBox(height: AppSpacing.medium),
          ],
        ],
      ),
    );
  }
}

/// Widgetbook entry point for exercising this component under the active theme.
@widgetbook.UseCase(name: 'Material type scale', type: TypographyCatalogSpecimen, path: '[Foundations]')
Widget typographyUseCase(BuildContext context) => SingleChildScrollView(
  child: TypographyCatalogSpecimen(
    sampleText: context.knobs.string(
      label: 'Sample text',
      initialValue: 'The quick brown fox jumps over the lazy dog.',
      maxLines: 3,
    ),
  ),
);

/// Visual comparison of shared spacing and corner-radius tokens.
class TokenScaleCatalogSpecimen extends StatelessWidget {
  /// Creates a visual reference of shared spacing and radius values.
  const TokenScaleCatalogSpecimen({super.key});

  @override
  Widget build(BuildContext context) {
    const spacing = <(String, double)>[
      ('xSmall', AppSpacing.xSmall),
      ('small', AppSpacing.small),
      ('medium', AppSpacing.medium),
      ('large', AppSpacing.large),
      ('xLarge', AppSpacing.xLarge),
    ];
    const radii = <(String, double)>[('small', AppRadii.small), ('medium', AppRadii.medium), ('large', AppRadii.large)];
    final primary = Theme.of(context).colorScheme.primary;
    return SizedBox(
      width: 520,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Spacing', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: AppSpacing.medium),
          for (final (name, value) in spacing)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.small),
              child: Row(
                children: [
                  SizedBox(width: 80, child: Text(name)),
                  Container(width: value, height: 16, color: primary),
                  const SizedBox(width: AppSpacing.small),
                  Text('${value.toInt()} px'),
                ],
              ),
            ),
          const SizedBox(height: AppSpacing.large),
          Text('Radius', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: AppSpacing.medium),
          Wrap(
            spacing: AppSpacing.medium,
            children: [
              for (final (name, value) in radii)
                Column(
                  children: [
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(color: primary, borderRadius: BorderRadius.circular(value)),
                    ),
                    const SizedBox(height: AppSpacing.small),
                    Text('$name ${value.toInt()}'),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Widgetbook entry point for exercising this component under the active theme.
@widgetbook.UseCase(name: 'Token scale', type: TokenScaleCatalogSpecimen, path: '[Foundations]')
Widget tokenScaleUseCase(BuildContext context) => const SingleChildScrollView(child: TokenScaleCatalogSpecimen());
