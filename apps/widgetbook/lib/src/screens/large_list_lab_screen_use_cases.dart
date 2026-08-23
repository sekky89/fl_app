import 'package:fl_app/ui/devtools/large_list/large_list_lab_screen.dart';
import 'package:fl_app/ui/devtools/large_list/view_models/large_list_lab_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(name: 'Loaded 3,000 records', type: LargeListLabScreen, path: '[App Screens]/Large List Lab')
Widget largeListLabScreenLoadedUseCase(BuildContext context) => const _LoadedLargeListLabFixture();

final class _LoadedLargeListLabFixture extends StatefulWidget {
  const _LoadedLargeListLabFixture();

  @override
  State<_LoadedLargeListLabFixture> createState() => _LoadedLargeListLabFixtureState();
}

final class _LoadedLargeListLabFixtureState extends State<_LoadedLargeListLabFixture> {
  late final ProviderContainer _container = ProviderContainer(
    overrides: [
      largeListLabViewModelProvider.overrideWithBuild(
        (ref, notifier) => const LargeListLabState(
          phase: LargeListLoadPhase.ready,
          selectedRecordCount: 3000,
          loadedRecordCount: 3000,
        ),
      ),
    ],
  );

  @override
  void dispose() {
    _container.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      UncontrolledProviderScope(container: _container, child: const LargeListLabScreen());
}
