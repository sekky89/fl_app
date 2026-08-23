import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../../tools/dart/src/change_impact.dart';

void main() {
  late Directory fixture;

  setUp(() {
    fixture = Directory.systemTemp.createTempSync('change-impact-test-');
    _write(fixture, 'pubspec.yaml', 'name: sample_app\n');
    _write(fixture, 'lib/domain/item.dart', 'class Item {}\n');
    _write(
      fixture,
      'lib/data/item_repository.dart',
      "import '../domain/item.dart';\nclass ItemRepository { Item read() => Item(); }\n",
    );
    _write(
      fixture,
      'lib/ui/item_screen.dart',
      "import 'package:sample_app/data/item_repository.dart';\npart 'item_screen.g.dart';\nvoid showItem() {}\n",
    );
    _write(
      fixture,
      'test/ui/item_screen_test.dart',
      "import 'package:sample_app/ui/item_screen.dart';\nvoid main() {}\n",
    );
    _write(fixture, 'lib/ui/item_screen.g.dart', "part of 'item_screen.dart';\n");
  });

  tearDown(() => fixture.deleteSync(recursive: true));

  test('reports transitive consumers, modules, and focused tests', () {
    final report = ChangeImpactAnalyzer(fixture).analyze(['lib/domain/item.dart']);

    expect(report.changedHandwrittenFiles, ['lib/domain/item.dart']);
    expect(
      report.downstreamDartFiles,
      containsAll(['lib/data/item_repository.dart', 'lib/ui/item_screen.dart', 'test/ui/item_screen_test.dart']),
    );
    expect(
      report.impactedModules,
      containsAll(['domain/item.dart', 'data/item_repository.dart', 'ui/item_screen.dart']),
    );
    expect(report.impactedPackages, ['fl_app']);
    expect(report.impactedTestFiles, ['test/ui/item_screen_test.dart']);
    expect(report.recommendedTasks, contains('mise run architecture:validate'));
    expect(report.recommendedTasks, contains('mise exec -- flutter test test/ui/item_screen_test.dart'));
  });

  test('separates generated changes and flags central files', () {
    final report = ChangeImpactAnalyzer(fixture).analyze(['lib/ui/item_screen.g.dart', 'pubspec.yaml']);

    expect(report.changedGeneratedFiles, ['lib/ui/item_screen.g.dart']);
    expect(report.changedHandwrittenFiles, ['pubspec.yaml']);
    expect(report.centralFileTouches, ['pubspec.yaml']);
    expect(report.recommendedTasks, containsAll(['mise run generate:dart:check', 'mise run test']));
    expect(report.toPrettyJson(), contains('"changedGenerated": 1'));
    expect(report.toMarkdown(), contains('# Change impact report'));
  });

  test('makes deleted Dart dependency uncertainty explicit', () {
    final report = ChangeImpactAnalyzer(fixture).analyze(['lib/domain/deleted.dart']);

    expect(report.unresolvedChangedDartFiles, ['lib/domain/deleted.dart']);
    expect(report.toPrettyJson(), contains('"unresolvedChangedDart": 1'));
  });

  test('resolves imports across workspace packages', () {
    _write(fixture, 'packages/shared/pubspec.yaml', 'name: shared\n');
    _write(fixture, 'packages/shared/lib/shared.dart', 'class Shared {}\n');
    _write(
      fixture,
      'lib/ui/shared_consumer.dart',
      "import 'package:shared/shared.dart';\nvoid consume(Shared value) {}\n",
    );

    final report = ChangeImpactAnalyzer(fixture).analyze(['packages/shared/lib/shared.dart']);

    expect(report.downstreamDartFiles, contains('lib/ui/shared_consumer.dart'));
    expect(report.impactedPackages, ['fl_app', 'packages/shared']);
  });
}

void _write(Directory root, String path, String contents) {
  final file = File.fromUri(root.uri.resolve(path));
  file.parent.createSync(recursive: true);
  file.writeAsStringSync(contents);
}
