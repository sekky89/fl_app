import 'dart:io';

const _generatorVersion = '7.23.0';

Future<void> main() async {
  final root = File.fromUri(Platform.script).parent.parent.parent;
  final package = Directory.fromUri(root.uri.resolve('packages/api_client/'));
  final generatorMetadata = Directory.fromUri(package.uri.resolve('.openapi-generator/'));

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

  await _run(Platform.environment['UVX'] ?? 'uvx', [
    '--from',
    'openapi-generator-cli==$_generatorVersion',
    'openapi-generator-cli',
    'generate',
    '--config',
    'tooling/openapi/config.yaml',
  ], workingDirectory: root.path);
  if (generatorMetadata.existsSync()) {
    generatorMetadata.deleteSync(recursive: true);
  }
  await _run(Platform.resolvedExecutable, ['pub', 'get'], workingDirectory: package.path);
  await _run(Platform.resolvedExecutable, ['run', 'build_runner', 'build'], workingDirectory: package.path);
  await _run(Platform.resolvedExecutable, ['format', 'lib', 'test'], workingDirectory: package.path);
  await _run('uv', ['run', 'tooling/quality/check_api_client_generated.py', '--write'], workingDirectory: root.path);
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
