import 'package:app_widgetbook/src/app_widgetbook_app.dart';
import 'package:fl_app/ui/large_list_lab/view_models/large_list_lab_view_model.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(
    ProviderScope(
      overrides: [
        largeListLabViewModelProvider.overrideWithBuild(
          (ref, notifier) => const LargeListLabState(
            phase: LargeListLoadPhase.ready,
            selectedRecordCount: 3000,
            loadedRecordCount: 3000,
          ),
        ),
      ],
      child: const AppWidgetbookApp(),
    ),
  );
}
