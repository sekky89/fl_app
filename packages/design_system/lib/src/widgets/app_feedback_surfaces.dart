import 'package:flutter/material.dart';
import '../automation/semantic_id.dart';

void showSnackbar({required BuildContext context, required SemanticId semanticId, required String message}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Semantics(
        key: ValueKey<String>(semanticId.value),
        identifier: semanticId.value,
        liveRegion: true,
        child: Text(message),
      ),
    ),
  );
}

Future<T?> showBottomSheet<T>({
  required BuildContext context,
  required SemanticId semanticId,
  required WidgetBuilder builder,
  bool isScrollControlled = false,
  bool useSafeArea = true,
}) => showModalBottomSheet<T>(
  context: context,
  isScrollControlled: isScrollControlled,
  useSafeArea: useSafeArea,
  builder: (context) => Semantics(
    key: ValueKey<String>(semanticId.value),
    identifier: semanticId.value,
    container: true,
    explicitChildNodes: true,
    child: builder(context),
  ),
);
