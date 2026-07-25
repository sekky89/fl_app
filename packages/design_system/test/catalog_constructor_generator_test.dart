import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../tool/catalog_constructor_generator.dart';

void main() {
  test('generates deterministic knobs, defaults, and fixtures', () {
    final root = Directory.systemTemp.createTempSync('catalog_generator_test');
    addTearDown(() => root.deleteSync(recursive: true));
    final widgets = Directory('${root.path}/widgets')..createSync();
    File('${widgets.path}/example.dart').writeAsStringSync('''
import 'package:flutter/material.dart';

enum ExampleVariant { first, second }

class ExampleCard extends StatelessWidget {
  const ExampleCard({
    required this.automationId,
    required this.title,
    required this.onTap,
    this.onHover,
    this.enabled = true,
    this.size = 24,
    this.maxLines,
    this.variant = ExampleVariant.second,
    this.message,
    this.leading,
    required this.icon,
    super.key,
  });

  final AutomationId automationId;
  final String title;
  final VoidCallback? onTap;
  final VoidCallback? onHover;
  final bool enabled;
  final double size;
  final int? maxLines;
  final ExampleVariant variant;
  final String? message;
  final Widget? leading;
  final Widget icon;
}
''');

    final generated = CatalogConstructorGenerator(
      sourceDirectory: widgets,
      outputFile: File('${root.path}/generated.dart'),
    ).generate();

    expect(generated, contains("@widgetbook.UseCase(name: 'Playground', type: ExampleCard)"));
    expect(generated, contains("const AutomationId('catalog.example-card.automation-id')"));
    expect(generated, contains("title: context.knobs.string(label: 'Title', initialValue: 'Title')"));
    expect(
      generated,
      contains(
        "onTap: context.knobs.boolean(label: 'On Tap enabled', "
        'initialValue: true) ? () {} : null',
      ),
    );
    expect(
      generated,
      contains(
        "onHover: context.knobs.boolean(label: 'On Hover enabled', "
        'initialValue: false) ? () {} : null',
      ),
    );
    expect(generated, contains("enabled: context.knobs.boolean(label: 'Enabled', initialValue: true)"));
    expect(generated, contains('size: 24'));
    expect(generated, contains('maxLines: null'));
    expect(
      generated,
      contains(
        'options: ExampleVariant.values, '
        'initialOption: ExampleVariant.second',
      ),
    );
    expect(
      generated,
      contains(
        "message: context.knobs.stringOrNull(label: 'Message', "
        'defaultToNull: true)',
      ),
    );
    expect(
      generated,
      contains(
        "leading: context.knobs.boolean(label: 'Leading', "
        'initialValue: false) ? const Icon(Icons.widgets_outlined) : null',
      ),
    );
    expect(generated, contains('icon: const Icon(Icons.widgets_outlined)'));
    expect(
      generated,
      contains(
        "import 'package:widgetbook_annotation/widgetbook_annotation.dart' "
        'as widgetbook;',
      ),
    );
  });

  test('rejects unsupported required values without a manual use case', () {
    final root = Directory.systemTemp.createTempSync('catalog_generator_test');
    addTearDown(() => root.deleteSync(recursive: true));
    final widgets = Directory('${root.path}/widgets')..createSync();
    File('${widgets.path}/example.dart').writeAsStringSync('''
class ExampleClock extends StatelessWidget {
  const ExampleClock({required this.instant});
  final DateTime instant;
}
''');

    final generator = CatalogConstructorGenerator(
      sourceDirectory: widgets,
      outputFile: File('${root.path}/generated.dart'),
    );

    expect(
      generator.generate,
      throwsA(
        isA<FormatException>().having((error) => error.message, 'message', contains('manual Widgetbook use case')),
      ),
    );
  });

  test('official manual use case safely owns invariant widgets', () {
    final root = Directory.systemTemp.createTempSync('catalog_generator_test');
    addTearDown(() => root.deleteSync(recursive: true));
    final widgets = Directory('${root.path}/widgets')..createSync();
    File('${widgets.path}/example.dart').writeAsStringSync('''
class ExampleFrame extends StatelessWidget {
  const ExampleFrame({this.label, this.onTap})
      : assert((label == null) == (onTap == null));
  final String? label;
  final VoidCallback? onTap;
}
''');
    final manualCatalog = File('${root.path}/manual.dart')
      ..writeAsStringSync('''
@widgetbook.UseCase(name: 'Configured', type: ExampleFrame)
Widget exampleFrameUseCase(BuildContext context) => ExampleFrame();
''');

    final generated = CatalogConstructorGenerator(
      sourceDirectory: widgets,
      outputFile: File('${root.path}/generated.dart'),
      manualCatalogFile: manualCatalog,
    ).generate();

    expect(generated, isNot(contains('type: ExampleFrame')));
  });
}
