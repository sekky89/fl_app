import 'dart:convert';
import 'dart:io';

import 'package:yaml/yaml.dart';

const _fatalFlags = ['--fatal-style', '--fatal-performance', '--fatal-warnings'];

Future<void> main(List<String> arguments) async {
  final root = File.fromUri(Platform.script).parent.parent.parent;
  try {
    final options = _yaml(File.fromUri(root.uri.resolve('analysis_options.yaml')));
    _checkParity(options);
    if (arguments.isNotEmpty) {
      if (arguments.length != 1 || arguments.single != '--verify') {
        throw ArgumentError('Expected --verify or no arguments');
      }
      await _verify(root, options);
    } else {
      final pubspec = _yaml(File.fromUri(root.uri.resolve('pubspec.yaml')));
      final members = pubspec['workspace']! as List<Object?>;
      final directories = <String>[
        for (final member in ['.', ...members.cast<String>()])
          for (final suffix in ['lib', 'test', 'integration_test'])
            if (Directory.fromUri(root.uri.resolve('$member/$suffix')).existsSync()) '$member/$suffix',
        'tools/dart',
      ];
      final process = await Process.start(
        Platform.resolvedExecutable,
        ['run', 'dart_code_linter:metrics', 'analyze', ...directories, ..._fatalFlags],
        workingDirectory: root.path,
        mode: ProcessStartMode.inheritStdio,
      );
      exitCode = await process.exitCode;
    }
  } on Object catch (error) {
    stderr.writeln('DCL gate failed: $error');
    exitCode = 1;
  }
}

Map<String, Object?> _yaml(File file) =>
    (jsonDecode(jsonEncode(loadYaml(file.readAsStringSync()))) as Map).cast<String, Object?>();

void _checkParity(Map<String, Object?> options) {
  final dcl = (options['dart_code_linter']! as Map).cast<String, Object?>();
  final plugins = (options['plugins']! as Map).cast<String, Object?>();
  final plugin = (plugins['dart_code_linter']! as Map).cast<String, Object?>();
  final diagnostics = (plugin['diagnostics']! as Map).cast<String, Object?>();
  final rules = <String, String>{};
  for (final entry in dcl['rules']! as List) {
    final rule = (entry as Map).entries.single;
    final configuration = rule.value as Map;
    rules[rule.key as String] = configuration['severity'] as String;
  }
  if (rules.length != diagnostics.length || rules.entries.any((entry) => diagnostics[entry.key] != entry.value)) {
    throw StateError('DCL plugin diagnostics and CLI rules must enable the same rules and severities');
  }
}

Future<void> _verify(Directory root, Map<String, Object?> options) async {
  final fixture = await Directory.systemTemp.createTemp('fl-app-dcl-contract-');
  try {
    final dcl = options['dart_code_linter']! as Map;
    final plugins = options['plugins']! as Map;
    final plugin = plugins['dart_code_linter']! as Map;
    final enabledDiagnostics = plugin['diagnostics']! as Map;
    await File.fromUri(fixture.uri.resolve('analysis_options.yaml')).writeAsString(
      'analyzer:\n  exclude: ${jsonEncode(dcl['rules-exclude'])}\n'
      'plugins:\n  dart_code_linter:\n    version: ${plugin['version']}\n    diagnostics:\n'
      '${enabledDiagnostics.entries.map((entry) => '      ${entry.key}: ${entry.value}').join('\n')}\n'
      'dart_code_linter: ${jsonEncode(dcl)}\n',
    );
    await File.fromUri(
      fixture.uri.resolve('pubspec.yaml'),
    ).writeAsString('name: dcl_contract_fixture\nenvironment:\n  sdk: ^3.12.0\n');
    final resolution = await Process.run(Platform.resolvedExecutable, [
      'pub',
      'get',
      '--offline',
    ], workingDirectory: fixture.path);
    if (resolution.exitCode != 0) throw StateError('Fixture dependency resolution failed: ${resolution.stderr}');
    await Directory.fromUri(fixture.uri.resolve('lib/')).create();
    const source = '''
int mutableState = 0;
void acceptsSync(void Function() callback) {}
void broken(bool condition) {
  acceptsSync(() async {});
  if (condition) { mutableState++; } else { mutableState++; }
}
''';
    await File.fromUri(fixture.uri.resolve('lib/violation.dart')).writeAsString(source);
    await File.fromUri(fixture.uri.resolve('lib/excluded.g.dart')).writeAsString(source);
    final cli = await Process.run(Platform.resolvedExecutable, [
      'run',
      'dart_code_linter:metrics',
      'analyze',
      '${fixture.path}/lib',
      '--root-folder',
      fixture.path,
      '--reporter=json',
      '--json-path',
      '${fixture.path}/report.json',
      ..._fatalFlags,
    ], workingDirectory: root.path);
    if (cli.exitCode == 0) throw StateError('DCL CLI accepted intentional violations');
    final report =
        jsonDecode(await File.fromUri(fixture.uri.resolve('report.json')).readAsString()) as Map<String, Object?>;
    final records = (report['records']! as List).cast<Map<String, Object?>>();
    final ids = <String>{};
    for (final record in records) {
      if ((record['path']! as String).endsWith('excluded.g.dart')) {
        throw StateError('DCL CLI inspected generated code');
      }
      for (final issue in (record['issues']! as List).cast<Map<String, Object?>>()) {
        ids.add(issue['ruleId']! as String);
      }
    }
    const expected = {'avoid-global-state', 'avoid-passing-async-when-sync-expected', 'no-equal-then-else'};
    if (!ids.containsAll(expected)) throw StateError('DCL CLI missed required violations: ${expected.difference(ids)}');
    final analyzer = await Process.run(Platform.resolvedExecutable, ['analyze', '.'], workingDirectory: fixture.path);
    final diagnostics = '${analyzer.stdout}\n${analyzer.stderr}'.toLowerCase();
    if (analyzer.exitCode == 0 || expected.any((id) => !diagnostics.contains(id))) {
      throw StateError('Analysis Server plugin did not reject the same violations:\n$diagnostics');
    }
    if (diagnostics.contains('excluded.g.dart')) throw StateError('Analysis Server plugin inspected generated code');
    stdout.writeln(
      'DCL contract verified: same rules/severities, CLI and Analysis Server fail on violations, generated code excluded.',
    );
  } finally {
    await fixture.delete(recursive: true);
  }
}
