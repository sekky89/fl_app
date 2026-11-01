import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _directory = String.fromEnvironment('GAUGE_EVIDENCE_DIR');
const _fontDirectory = String.fromEnvironment('GAUGE_EVIDENCE_FONT_DIR');
const _boundaryKey = ValueKey<String>('gauge-evidence-boundary');

/// Adds a capture boundary only when the Gauge runner requests evidence.
Widget gaugeEvidenceBoundary(Widget child) =>
    _directory.isEmpty ? child : RepaintBoundary(key: _boundaryKey, child: child);

/// Preserves the last rendered screen on assertion failure without hiding it.
Future<void> withGaugeEvidence(
  WidgetTester tester,
  Future<void> Function(Future<void> Function(String) capture) body,
) async {
  if (_directory.isNotEmpty) {
    await tester.runAsync(() async {
      for (final family in ['Roboto', '.SF UI Text', '.SF UI Display']) {
        final loader = FontLoader(family)
          ..addFont(File('$_fontDirectory/Roboto-Regular.ttf').readAsBytes().then(ByteData.sublistView));
        await loader.load();
      }
      final icons = FontLoader('MaterialIcons')
        ..addFont(File('$_fontDirectory/MaterialIcons-Regular.otf').readAsBytes().then(ByteData.sublistView));
      await icons.load();
    });
  }
  var sequence = 0;
  Future<void> capture(String name) async {
    if (_directory.isEmpty) return;
    final boundary = tester.renderObject<RenderRepaintBoundary>(find.byKey(_boundaryKey));
    await tester.runAsync(() async {
      final image = await boundary.toImage();
      try {
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        if (bytes == null) throw StateError('Could not encode evidence PNG');
        final file = File('$_directory/${++sequence}-$name.png');
        await file.parent.create(recursive: true);
        await file.writeAsBytes(bytes.buffer.asUint8List(), flush: true);
      } finally {
        image.dispose();
      }
    });
  }

  try {
    await body(capture);
  } on Object {
    try {
      await capture('failure');
    } on Object catch (error) {
      // The original assertion remains the primary failure.
      // ignore: avoid_print
      print('Could not capture failure evidence: $error');
    }
    rethrow;
  }
}
