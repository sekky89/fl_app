import 'package:fl_app/ui/large_list_lab/large_list_lab_screen.dart';
import 'package:flutter/material.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(name: 'Loaded 3,000 records', type: LargeListLabScreen, path: '[App Screens]/Large List Lab')
Widget largeListLabScreenLoadedUseCase(BuildContext context) => const LargeListLabScreen();
