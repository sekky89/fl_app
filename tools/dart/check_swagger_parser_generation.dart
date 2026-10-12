import 'dart:io';

Future<void> main(List<String> arguments) async {
  final checkOnly = arguments.contains('--check');
  final packagePaths = arguments.where((argument) => argument != '--check').toList(growable: false);
  if (packagePaths.length != 1) {
    stderr.writeln('Usage: check_swagger_parser_generation.dart [--check] <package-path>');
    exit(64);
  }

  final package = Directory(packagePaths.single);
  if (!package.existsSync()) {
    stderr.writeln('${package.path}: generation package directory does not exist');
    exit(64);
  }

  final generated = Directory.fromUri(package.absolute.uri.resolve('lib/src/generated/'));
  final before = _sources(generated);
  // The parser overwrites current files but does not remove retired API outputs.
  if (generated.existsSync()) generated.deleteSync(recursive: true);
  await _run(Platform.resolvedExecutable, const ['run', 'swagger_parser'], package.path);
  if (!generated.existsSync() || _sources(generated).isEmpty) {
    throw StateError('swagger_parser did not produce generated sources.');
  }
  await _run(Platform.resolvedExecutable, const ['run', 'build_runner', 'build'], package.path);
  await _run(Platform.resolvedExecutable, ['format', generated.path], package.path);

  if (!checkOnly) {
    stdout.writeln('swagger_parser generated sources updated.');
    return;
  }

  final after = _sources(generated);
  final changed = <String>{
    ...before.keys,
    ...after.keys,
  }.where((path) => before[path] != after[path]).toList(growable: false)..sort();
  if (changed.isEmpty) {
    stdout.writeln('swagger_parser generated sources are current.');
    return;
  }

  stderr.writeln('swagger_parser generated sources were stale. Regenerated:');
  for (final path in changed) {
    stderr.writeln('  $path');
  }
  stderr.writeln('Run the owning generation task, review the outputs, then run this check again.');
  exit(1);
}

Future<void> _run(String executable, List<String> arguments, String workingDirectory) async {
  final process = await Process.start(
    executable,
    arguments,
    workingDirectory: workingDirectory,
    mode: ProcessStartMode.inheritStdio,
  );
  final result = await process.exitCode;
  if (result != 0) throw ProcessException(executable, arguments, 'Command failed', result);
}

Map<String, String> _sources(Directory directory) {
  if (!directory.existsSync()) return const {};
  return {
    for (final entity in directory.listSync(recursive: true, followLinks: false))
      if (entity is File) entity.absolute.path: entity.readAsStringSync(),
  };
}
