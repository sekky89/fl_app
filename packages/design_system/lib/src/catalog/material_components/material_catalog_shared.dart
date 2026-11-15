import 'package:design_system/src/foundations/app_tokens.dart';
import 'package:material_ui/material_ui.dart';

/// Scrollable catalog page that supplies fallback bounds in unbounded previews.
class MaterialCatalogPage extends StatelessWidget {
  /// Creates a scrollable page with ordered sections and stable derived keys.
  const MaterialCatalogPage({
    required this.id,
    required this.title,
    required this.description,
    required this.sections,
    super.key,
  });

  /// Catalog identity used to derive stable keys for the page or section.
  final String id;

  /// Caller-provided heading; localization belongs to the caller.
  final String title;

  /// Introductory text explaining the catalog examples.
  final String description;

  /// Ordered component sections rendered in the scrollable catalog.
  final List<Widget> sections;

  @override
  Widget build(BuildContext context) {
    final content = ListView(
      key: ValueKey<String>('material.$id.scroll'),
      padding: const EdgeInsets.all(AppSpacing.medium),
      children: [
        Text(title, style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: AppSpacing.small),
        Text(description, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: AppSpacing.large),
        ...sections,
        SizedBox(key: ValueKey<String>('material.$id.end')),
      ],
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.hasBoundedWidth && constraints.hasBoundedHeight) {
          return content;
        }
        return SizedBox(
          width: constraints.hasBoundedWidth ? constraints.maxWidth : 960,
          height: constraints.hasBoundedHeight ? constraints.maxHeight : 844,
          child: content,
        );
      },
    );
  }
}

/// Titled catalog section with a stable section key.
class MaterialCatalogSection extends StatelessWidget {
  /// Creates a titled section and derives its key from the supplied identity.
  const MaterialCatalogSection({required this.id, required this.title, required this.child, super.key});

  /// Catalog identity used to derive stable keys for the page or section.
  final String id;

  /// Caller-provided heading; localization belongs to the caller.
  final String title;

  /// Content rendered inside this presentation surface.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      key: ValueKey<String>('material.$id'),
      padding: const EdgeInsets.only(bottom: AppSpacing.xLarge),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: AppSpacing.medium),
          child,
        ],
      ),
    );
  }
}

/// Labeled variant group for comparing component configurations.
class MaterialVariantGroup extends StatelessWidget {
  /// Groups one component variant with an explanatory label.
  const MaterialVariantGroup({required this.label, required this.child, super.key});

  /// Visible label supplied by the caller.
  final String label;

  /// Content rendered inside this presentation surface.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.medium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: AppSpacing.small),
          child,
        ],
      ),
    );
  }
}

/// Leading alignment shared by wrapping catalog specimens.
const WrapAlignment materialCatalogWrap = WrapAlignment.start;
