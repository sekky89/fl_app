import 'package:flutter/material.dart';

import '../../foundations/app_tokens.dart';

class MaterialCatalogPage extends StatelessWidget {
  const MaterialCatalogPage({
    required this.id,
    required this.title,
    required this.description,
    required this.sections,
    super.key,
  });

  final String id;
  final String title;
  final String description;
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

class MaterialCatalogSection extends StatelessWidget {
  const MaterialCatalogSection({
    required this.id,
    required this.title,
    required this.child,
    super.key,
  });

  final String id;
  final String title;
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

class MaterialVariantGroup extends StatelessWidget {
  const MaterialVariantGroup({
    required this.label,
    required this.child,
    super.key,
  });

  final String label;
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

const materialCatalogWrap = WrapAlignment.start;
