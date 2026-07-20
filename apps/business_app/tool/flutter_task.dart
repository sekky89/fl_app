import 'dart:async';
import 'dart:io';

import 'src/flavor_contract.dart';

Future<void> main(List<String> arguments) async {
  final resolved = arguments.firstOrNull == '--resolved';
  final args = resolved ? arguments.skip(1).toList() : arguments;
  if (args.isEmpty) _fail('Usage: flutter_task.dart <debug|build> [ios|android|web] [flutter arguments]');

  final operation = args[0];
  final hasPlatform = args.length > 1 && {'ios', 'android', 'web'}.contains(args[1]);
  final platform = hasPlatform ? args[1] : 'native';
  final forwarded = args.skip(hasPlatform ? 2 : 1).toList();
  if (forwarded.any((argument) => argument == '--flavor' || argument.startsWith('--flavor='))) {
    _fail('Do not pass --flavor directly; select the canonical flavor with FNOX_PROFILE');
  }
  if (!{'debug', 'build'}.contains(operation) || (operation == 'build' && platform == 'native')) {
    _fail('Unsupported operation/platform: $operation $platform');
  }

  final repositoryRoot = findRepositoryRoot(Directory.current);
  final contract = FlavorContract.load(File.fromUri(repositoryRoot.uri.resolve('config/flavors.json')));
  final contractErrors = contract.validateRepository(repositoryRoot);
  if (contractErrors.isNotEmpty) _fail('Flavor configuration is inconsistent:\n${contractErrors.join('\n')}');
  final profile = Platform.environment['FNOX_PROFILE'] ?? contract.defaultProfile;
  late final FlavorDefinition flavor;
  try {
    flavor = contract.requireFlavor(profile);
  } on FormatException catch (error) {
    _fail(error.message);
  }

  if (!resolved) {
    final child = await Process.start('fnox', [
      'exec',
      '--profile',
      profile,
      '--if-missing',
      'error',
      '--',
      'dart',
      'run',
      'tool/flutter_task.dart',
      '--resolved',
      ...args,
    ], mode: ProcessStartMode.inheritStdio);
    exitCode = await child.exitCode;
    return;
  }

  final requiredNames = platform == 'web' ? contract.webRuntimeEnvironment : contract.nativeBuildEnvironment;
  final resolvedEnvironment = {for (final name in requiredNames) name: _requiredEnvironment(name)};

  if (platform == 'web') {
    final port = resolvedEnvironment['WEB_PORT']!;
    final parsedPort = int.tryParse(port);
    if (parsedPort == null || parsedPort < 1 || parsedPort > 65535) _fail('WEB_PORT must be between 1 and 65535');
    if (operation == 'debug') unawaited(_openBrowser(Uri.parse('http://localhost:$port')));
  }

  final flutterArguments = buildFlutterArguments(
    operation: operation,
    platform: platform,
    nativeFlavor: flavor.name,
    webPort: resolvedEnvironment['WEB_PORT'],
    forwarded: forwarded,
  );
  final child = await Process.start('flutter', flutterArguments, mode: ProcessStartMode.inheritStdio);
  exitCode = await child.exitCode;
}

List<String> buildFlutterArguments({
  required String operation,
  required String platform,
  required String nativeFlavor,
  required String? webPort,
  required List<String> forwarded,
}) => switch ((operation, platform)) {
  ('debug', 'web') => ['run', '-d', 'web-server', '--web-port', webPort!, ...forwarded],
  ('debug', _) => ['run', '--flavor', nativeFlavor, ...forwarded],
  ('build', 'ios') => ['build', 'ios', '--flavor', nativeFlavor, ...forwarded],
  ('build', 'android') => ['build', 'appbundle', '--flavor', nativeFlavor, ...forwarded],
  ('build', 'web') => ['build', 'web', ...forwarded],
  _ => throw StateError('unreachable'),
};

String _requiredEnvironment(String name) {
  final value = Platform.environment[name];
  if (value == null || value.trim().isEmpty) _fail('$name is required for the selected flavor');
  return value;
}

Future<void> _openBrowser(Uri uri) async {
  await Future<void>.delayed(const Duration(seconds: 2));
  try {
    if (Platform.isMacOS) {
      await Process.start('open', [uri.toString()]);
    } else if (Platform.isWindows) {
      await Process.start('cmd', ['/c', 'start', '', uri.toString()], runInShell: false);
    } else if (Platform.isLinux) {
      await Process.start('xdg-open', [uri.toString()]);
    }
  } on ProcessException catch (error) {
    stderr.writeln('Could not open the browser automatically: $error');
  }
}

Never _fail(String message) {
  stderr.writeln(message);
  exit(64);
}

extension<T> on List<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
