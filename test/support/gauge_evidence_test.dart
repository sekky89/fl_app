import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'gauge_evidence.dart';

void main() {
  testWidgets('failure capture preserves the original exception and writes a readable PNG', (tester) async {
    const directory = String.fromEnvironment('GAUGE_EVIDENCE_DIR');
    final file = File('$directory/1-failure.png');
    if (directory.isNotEmpty && file.existsSync()) file.deleteSync();
    await tester.pumpWidget(
      gaugeEvidenceBoundary(
        const Directionality(textDirection: TextDirection.ltr, child: Text('Failure evidence fixture')),
      ),
    );
    final original = StateError('intentional fixture failure');
    await expectLater(withGaugeEvidence(tester, (capture) async => throw original), throwsA(same(original)));
    if (directory.isNotEmpty) {
      await tester.runAsync(() async {
        final codec = await ui.instantiateImageCodec(await file.readAsBytes());
        try {
          final frame = await codec.getNextFrame();
          expect(frame.image.width, greaterThan(0));
          expect(frame.image.height, greaterThan(0));
          frame.image.dispose();
        } finally {
          codec.dispose();
        }
      });
    }
  });
}
