// GENERATED CODE - DO NOT MODIFY BY HAND

import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(name: 'Playground', type: AppButton)
Widget appButtonPlayground(BuildContext context) {
  return AppButton(
    automationId: const AutomationId('catalog.app-button.automation-id'),
    label: context.knobs.string(label: 'Label', initialValue: 'Label'),
    onPressed: context.knobs.boolean(label: 'On Pressed enabled', initialValue: true) ? () {} : null,
    variant: context.knobs.object.dropdown<AppButtonVariant>(
      label: 'Variant',
      options: AppButtonVariant.values,
      initialOption: AppButtonVariant.primary,
    ),
    isLoading: context.knobs.boolean(label: 'Is Loading', initialValue: false),
    leading: context.knobs.boolean(label: 'Leading', initialValue: false) ? const Icon(Icons.widgets_outlined) : null,
    expand: context.knobs.boolean(label: 'Expand', initialValue: false),
  );
}

@widgetbook.UseCase(name: 'Playground', type: AppIconButton)
Widget appIconButtonPlayground(BuildContext context) {
  return AppIconButton(
    automationId: const AutomationId('catalog.app-icon-button.automation-id'),
    tooltip: context.knobs.string(label: 'Tooltip', initialValue: 'Tooltip'),
    icon: const Icon(Icons.widgets_outlined),
    onPressed: context.knobs.boolean(label: 'On Pressed enabled', initialValue: true) ? () {} : null,
  );
}
