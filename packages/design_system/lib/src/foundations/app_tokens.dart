import 'package:flutter/material.dart';
// Dev-only catalog support; Widgetbook remains a package dev dependency.
// ignore: depend_on_referenced_packages
import 'package:widgetbook/widgetbook.dart';
// ignore: depend_on_referenced_packages
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// Spacing values used by shared application components.
abstract final class AppSpacing {
  static const double xSmall = 4;
  static const double small = 8;
  static const double medium = 16;
  static const double large = 24;
  static const double xLarge = 32;
}

/// Corner radii used by shared application components.
abstract final class AppRadii {
  static const double small = 8;
  static const double medium = 12;
  static const double large = 20;
}

/// Application-specific semantic colors that are not represented by
/// [ColorScheme].
@immutable
final class AppColors extends ThemeExtension<AppColors> {
  const AppColors({required this.success, required this.onSuccess, required this.warning, required this.onWarning});

  final Color success;
  final Color onSuccess;
  final Color warning;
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

extension AppThemeData on ThemeData {
  AppColors get appColors {
    final colors = extension<AppColors>();
    assert(colors != null, 'AppColors must be registered on ThemeData.');
    return colors!;
  }
}

class ColorPaletteCatalogSpecimen extends StatelessWidget {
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

@widgetbook.UseCase(name: 'Semantic palette', type: ColorPaletteCatalogSpecimen, path: '[Foundations]')
Widget colorPaletteUseCase(BuildContext context) => const SingleChildScrollView(child: ColorPaletteCatalogSpecimen());

class TypographyCatalogSpecimen extends StatelessWidget {
  const TypographyCatalogSpecimen({required this.sampleText, super.key});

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

class TokenScaleCatalogSpecimen extends StatelessWidget {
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

@widgetbook.UseCase(name: 'Token scale', type: TokenScaleCatalogSpecimen, path: '[Foundations]')
Widget tokenScaleUseCase(BuildContext context) => const SingleChildScrollView(child: TokenScaleCatalogSpecimen());
