import 'package:flutter/material.dart';

void showAppSnackbar({required BuildContext context, required String automationId, required String message}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Semantics(
        key: ValueKey<String>(automationId),
        identifier: automationId,
        liveRegion: true,
        child: Text(message),
      ),
    ),
  );
}

Future<T?> showAppBottomSheet<T>({
  required BuildContext context,
  required String automationId,
  required WidgetBuilder builder,
  bool isScrollControlled = false,
  bool useSafeArea = true,
}) => showModalBottomSheet<T>(
  context: context,
  isScrollControlled: isScrollControlled,
  useSafeArea: useSafeArea,
  builder: (context) => Semantics(
    key: ValueKey<String>(automationId),
    identifier: automationId,
    container: true,
    explicitChildNodes: true,
    child: builder(context),
  ),
);
