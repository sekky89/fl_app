import 'dart:io';

Future<void> main(List<String> arguments) async {
  final checkOnly = arguments.contains('--check');
  final fresh = arguments.contains('--fresh');
  final packagePaths = arguments
      .where((argument) => argument != '--check' && argument != '--fresh')
      .toList(growable: false);
  if (packagePaths.isEmpty) {
    stderr.writeln('Usage: check_dart_generation.dart [--check] [--fresh] <package-path>...');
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
    if (fresh && package.path == '.') {
      final clean = await Process.start(
        Platform.resolvedExecutable,
        const ['run', 'build_runner', 'clean'],
        workingDirectory: package.path,
        mode: ProcessStartMode.inheritStdio,
      );
      final cleanExitCode = await clean.exitCode;
      if (cleanExitCode != 0) exit(cleanExitCode);
    }
    final process = await Process.start(
      Platform.resolvedExecutable,
      const ['run', 'build_runner', 'build'],
      workingDirectory: package.path,
      // The application config is generated separately with the selected
      // fnox profile before a Flutter run or build. Generic generation checks
      // use harmless values and never depend on a developer's credentials.
      environment: package.path == '.'
          ? const {
              'API_BASE_URL': 'https://api.example.invalid',
              'AUTH0_DOMAIN': 'auth.example.invalid',
              'AUTH0_CLIENT_ID': 'example-client',
              'AUTH0_AUDIENCE': 'urn:example:api',
              'AUTH0_ORGANIZATION_ID': 'org_example',
            }
          : null,
      mode: ProcessStartMode.inheritStdio,
    );
    final exitCode = await process.exitCode;
    if (exitCode != 0) exit(exitCode);
  }

  final generatedPaths = <String>[];
  for (final file in _generatedFiles(packages)) {
    final source = file.readAsStringSync();
    if (before[file.path.replaceAll(r'\', '/')] == source) continue;
    // Freezed disables dart format; normalize whitespace in changed outputs too.
    final normalized = source.replaceAll(RegExp(r'[ \t]+$', multiLine: true), '');
    if (normalized != source) file.writeAsStringSync(normalized);
    generatedPaths.add(file.path);
  }
  if (generatedPaths.isNotEmpty) {
    final formatter = await Process.start(
      Platform.resolvedExecutable,
      ['format', ...generatedPaths],
      mode: ProcessStartMode.inheritStdio,
    );
    final formatExitCode = await formatter.exitCode;
    if (formatExitCode != 0) exit(formatExitCode);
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
  for (final file in _generatedFiles(packages)) file.path.replaceAll(r'\', '/'): file.readAsStringSync(),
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

bool _isGenerated(String path) =>
    !path.replaceAll(r'\', '/').endsWith('/lib/app/config/envied_app_config.g.dart') &&
    (path.endsWith('.g.dart') || path.endsWith('.freezed.dart'));
