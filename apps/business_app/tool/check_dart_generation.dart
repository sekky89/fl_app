import 'dart:io';

Future<void> main(List<String> arguments) async {
  final checkOnly = arguments.contains('--check');
  final before = _generatedSources();
  final process = await Process.start(Platform.resolvedExecutable, const [
    'run',
    'build_runner',
    'build',
  ], mode: ProcessStartMode.inheritStdio);
  final exitCode = await process.exitCode;
  if (exitCode != 0) exit(exitCode);

  final generatedPaths = _generatedSources().keys.toList(growable: false)..sort();
  if (generatedPaths.isNotEmpty) {
    final formatProcess = await Process.start(Platform.resolvedExecutable, [
      'format',
      '--line-length',
      '120',
      ...generatedPaths,
    ], mode: ProcessStartMode.inheritStdio);
    final formatExitCode = await formatProcess.exitCode;
    if (formatExitCode != 0) exit(formatExitCode);
    for (final path in generatedPaths) {
      _normalizeTrailingWhitespace(File(path));
    }
  }

  if (!checkOnly) {
    stdout.writeln('Dart generated sources updated.');
    return;
  }

  final after = _generatedSources();
  final changed = <String>{
    ...before.keys,
    ...after.keys,
  }.where((path) => before[path] != after[path]).toList(growable: false)..sort();
  if (changed.isEmpty) {
    stdout.writeln('Dart generated sources are current.');
    return;
  }

  stderr.writeln('Dart generated sources were stale. Regenerated:');
  for (final path in changed) {
    stderr.writeln('  $path');
  }
  stderr.writeln('Run mise run generate:dart, review the outputs, then run this check again.');
  exit(1);
}

Map<String, String> _generatedSources() {
  final sources = <String, String>{};
  for (final entity in Directory('lib').listSync(recursive: true, followLinks: false)) {
    if (entity is! File || !_isGenerated(entity.path)) continue;
    final relativePath = entity.path.replaceAll('\\', '/');
    sources[relativePath] = entity.readAsStringSync();
  }
  return sources;
}

bool _isGenerated(String path) => path.endsWith('.g.dart') || path.endsWith('.freezed.dart');

void _normalizeTrailingWhitespace(File file) {
  final source = file.readAsStringSync();
  final normalized = source.split('\n').map((line) => line.trimRight()).join('\n');
  if (normalized != source) file.writeAsStringSync(normalized);
}
