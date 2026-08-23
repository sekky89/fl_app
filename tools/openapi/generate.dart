import 'dart:io';

Future<void> main() async {
  final root = File.fromUri(Platform.script).parent.parent.parent;
  final package = Directory.fromUri(root.uri.resolve('packages/api_client/'));
  final generatorMetadata = Directory.fromUri(package.uri.resolve('.openapi-generator/'));
  final generatorConfiguration = File.fromUri(root.uri.resolve('tools/checks/openapitools.json'));
  final clientConfiguration = File.fromUri(root.uri.resolve('tools/openapi/config.yaml'));

  if (!File.fromUri(root.uri.resolve('openapi/openapi.yaml')).existsSync()) {
    stderr.writeln('Run this tool from a checkout containing openapi/openapi.yaml.');
    exitCode = 2;
    return;
  }

  for (final output in [Directory.fromUri(package.uri.resolve('lib/')), generatorMetadata]) {
    if (output.existsSync()) {
      output.deleteSync(recursive: true);
    }
  }

  await _run('bun', [
    'x',
    'openapi-generator-cli',
    '--openapitools',
    generatorConfiguration.path,
    'generate',
    '--config',
    clientConfiguration.path,
  ], workingDirectory: Directory.fromUri(root.uri.resolve('tools/checks/')).path);
  if (generatorMetadata.existsSync()) {
    generatorMetadata.deleteSync(recursive: true);
  }
  await _run(Platform.resolvedExecutable, ['pub', 'get'], workingDirectory: package.path);
  await _run(Platform.resolvedExecutable, ['run', 'build_runner', 'build'], workingDirectory: package.path);
  await _run(Platform.resolvedExecutable, ['format', 'lib', 'test'], workingDirectory: package.path);
  await _run('bun', [
    'run',
    'tools/checks/src/quality/check-api-client-generated.ts',
    root.path,
    '--write',
  ], workingDirectory: root.path);
}

Future<void> _run(String executable, List<String> arguments, {required String workingDirectory}) async {
  stdout.writeln('> $executable ${arguments.join(' ')}');
  final process = await Process.start(
    executable,
    arguments,
    workingDirectory: workingDirectory,
    mode: ProcessStartMode.inheritStdio,
  );
  final result = await process.exitCode;
  if (result != 0) {
    throw ProcessException(executable, arguments, 'Command failed', result);
  }
}
