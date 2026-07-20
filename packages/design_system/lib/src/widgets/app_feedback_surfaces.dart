import 'package:flutter/material.dart';

import '../automation/automation_id.dart';

void showAppSnackbar({required BuildContext context, required AutomationId automationId, required String message}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Semantics(
        key: ValueKey<String>(automationId.value),
        identifier: automationId.value,
        liveRegion: true,
        child: Text(message),
      ),
    ),
  );
}

Future<T?> showAppBottomSheet<T>({
  required BuildContext context,
  required AutomationId automationId,
  required WidgetBuilder builder,
  bool isScrollControlled = false,
  bool useSafeArea = true,
}) => showModalBottomSheet<T>(
  context: context,
  isScrollControlled: isScrollControlled,
  useSafeArea: useSafeArea,
  builder: (context) => Semantics(
    key: ValueKey<String>(automationId.value),
    identifier: automationId.value,
    container: true,
    explicitChildNodes: true,
    child: builder(context),
  ),
);
