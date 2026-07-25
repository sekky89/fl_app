import 'dart:io';

Future<void> main(List<String> arguments) async {
  final checkOnly = arguments.contains('--check');
  final packagePaths = arguments.where((argument) => argument != '--check').toList(growable: false);
  if (packagePaths.isEmpty) {
    stderr.writeln('Usage: check_dart_generation.dart [--check] <package-path>...');
    exit(64);
  }

  final packages = packagePaths.map(Directory.new).toList(growable: false);
  for (final package in packages) {
    if (!package.existsSync()) {
      stderr.writeln('${package.path}: generation package directory does not exist');
      exit(64);
    }
  }

  final before = _generatedSources(packages);
  for (final package in packages) {
    final catalogGenerator = File.fromUri(package.absolute.uri.resolve('tool/generate_catalog_use_cases.dart'));
    if (catalogGenerator.existsSync()) {
      final catalogProcess = await Process.start(
        Platform.resolvedExecutable,
        const ['run', 'tool/generate_catalog_use_cases.dart'],
        workingDirectory: package.path,
        mode: ProcessStartMode.inheritStdio,
      );
      final catalogExitCode = await catalogProcess.exitCode;
      if (catalogExitCode != 0) exit(catalogExitCode);
    }
    final process = await Process.start(
      Platform.resolvedExecutable,
      const ['run', 'build_runner', 'build'],
      workingDirectory: package.path,
      mode: ProcessStartMode.inheritStdio,
    );
    final exitCode = await process.exitCode;
    if (exitCode != 0) exit(exitCode);
  }

  final generatedPaths = _generatedFiles(packages).map((file) => file.absolute.path).toList(growable: false)..sort();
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

  final after = _generatedSources(packages);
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

Map<String, String> _generatedSources(List<Directory> packages) => {
  for (final file in _generatedFiles(packages)) file.path.replaceAll('\\', '/'): file.readAsStringSync(),
};

Iterable<File> _generatedFiles(List<Directory> packages) sync* {
  for (final package in packages) {
    final lib = Directory.fromUri(package.absolute.uri.resolve('lib/'));
    if (!lib.existsSync()) continue;
    for (final entity in lib.listSync(recursive: true, followLinks: false)) {
      if (entity is File && _isGenerated(entity.path)) yield entity;
    }
  }
}

bool _isGenerated(String path) => path.endsWith('.g.dart') || path.endsWith('.freezed.dart');

void _normalizeTrailingWhitespace(File file) {
  final source = file.readAsStringSync();
  final normalized = source.split('\n').map((line) => line.trimRight()).join('\n');
  if (normalized != source) file.writeAsStringSync(normalized);
}
