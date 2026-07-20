import 'dart:async';
import 'dart:io';

const _flavors = {'dev', 'stg', 'prod'};

Future<void> main(List<String> arguments) async {
  final resolved = arguments.firstOrNull == '--resolved';
  final args = resolved ? arguments.skip(1).toList() : arguments;
  if (args.isEmpty) _fail('Usage: flutter_task.dart <debug|build> [ios|android|web] [flutter arguments]');

  final operation = args[0];
  final hasPlatform = args.length > 1 && {'ios', 'android', 'web'}.contains(args[1]);
  final platform = hasPlatform ? args[1] : 'native';
  final forwarded = args.skip(hasPlatform ? 2 : 1).toList();
  if (!{'debug', 'build'}.contains(operation) || (operation == 'build' && platform == 'native')) {
    _fail('Unsupported operation/platform: $operation $platform');
  }

  final flavor = Platform.environment['FNOX_PROFILE'] ?? 'dev';
  if (!_flavors.contains(flavor)) _fail('FNOX_PROFILE must be one of dev, stg, prod');

  if (!resolved) {
    final child = await Process.start('fnox', [
      'exec',
      '--profile',
      flavor,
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

  if (platform == 'web') {
    final port = _requiredEnvironment('WEB_PORT');
    final parsedPort = int.tryParse(port);
    if (parsedPort == null || parsedPort < 1 || parsedPort > 65535) _fail('WEB_PORT must be between 1 and 65535');
    if (operation == 'debug') unawaited(_openBrowser(Uri.parse('http://localhost:$port')));
  } else {
    _requiredEnvironment('API_BASE_URL');
    _requiredEnvironment('AUTH0_DOMAIN');
    _requiredEnvironment('AUTH0_CLIENT_ID');
  }

  final flutterArguments = switch ((operation, platform)) {
    ('debug', 'web') => ['run', '-d', 'web-server', '--web-port', Platform.environment['WEB_PORT']!, ...forwarded],
    ('debug', _) => ['run', '--flavor', flavor, ...forwarded],
    ('build', 'ios') => ['build', 'ios', '--flavor', flavor, ...forwarded],
    ('build', 'android') => ['build', 'appbundle', '--flavor', flavor, ...forwarded],
    ('build', 'web') => ['build', 'web', ...forwarded],
    _ => throw StateError('unreachable'),
  };
  final child = await Process.start('flutter', flutterArguments, mode: ProcessStartMode.inheritStdio);
  exitCode = await child.exitCode;
}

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
