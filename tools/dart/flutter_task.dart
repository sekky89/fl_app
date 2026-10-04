import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'src/flavor_contract.dart';

Future<void> main(List<String> arguments) async {
  final resolved = arguments.firstOrNull == '--resolved';
  final args = resolved ? arguments.skip(1).toList() : arguments;
  if (args.isEmpty) _fail('Usage: flutter_task.dart <debug|build> [ios|android|web] [flutter arguments]');

  final operation = args[0];
  final hasPlatform = args.length > 1 && {'ios', 'android', 'web'}.contains(args[1]);
  final platform = hasPlatform ? args[1] : 'native';
  final forwarded = normalizeForwardedArguments(args.skip(hasPlatform ? 2 : 1));
  final argumentError = managedFlutterArgumentError(operation: operation, platform: platform, forwarded: forwarded);
  if (argumentError != null) _fail(argumentError);
  if (!{'debug', 'build'}.contains(operation) || (operation == 'build' && platform == 'native')) {
    _fail('Unsupported operation/platform: $operation $platform');
  }

  final repositoryRoot = findRepositoryRoot(Directory.current);
  final contract = FlavorContract.load(File.fromUri(repositoryRoot.uri.resolve('config/flavors.json')));
  final contractErrors = contract.validateRepository(repositoryRoot);
  if (contractErrors.isNotEmpty) _fail('Flavor configuration is inconsistent:\n${contractErrors.join('\n')}');
  final profile = Platform.environment['FNOX_PROFILE'];
  if (profile == null || profile.trim().isEmpty) {
    _fail('FNOX_PROFILE is required; select one configured flavor explicitly (dev, stg, or prod)');
  }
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
      'tools/dart/flutter_task.dart',
      '--resolved',
      ...args,
    ], mode: ProcessStartMode.inheritStdio);
    exitCode = await child.exitCode;
    return;
  }

  final isWebDebug = operation == 'debug' && platform == 'web';
  final requiredNames = isWebDebug
      ? contract.webRuntimeEnvironment
      : platform == 'web'
      ? const <String>[]
      : contract.nativeBuildEnvironment;
  final resolvedEnvironment = {for (final name in requiredNames) name: _requiredEnvironment(name)};
  if (platform != 'web') {
    final errors = contract.validateResolvedEnvironment(flavor, resolvedEnvironment, repositoryRoot);
    if (errors.isNotEmpty) _fail('Native build configuration is invalid:\n${errors.join('\n')}');
  }
  if (platform == 'ios' && flavor.name == 'dev') {
    final teamId = Platform.environment['APPLE_TEAM_ID'];
    if (teamId == null || !RegExp(r'^[A-Z0-9]{10}$').hasMatch(teamId)) {
      _fail('The dev iOS build requires a valid APPLE_TEAM_ID from the selected fnox profile');
    }
  }

  if (isWebDebug) {
    final port = resolvedEnvironment['WEB_PORT']!;
    final parsedPort = int.tryParse(port);
    if (parsedPort == null || parsedPort < 1 || parsedPort > 65535) _fail('WEB_PORT must be between 1 and 65535');
    if (!await isTcpPortAvailable(parsedPort)) {
      _fail('WEB_PORT $parsedPort is already in use; choose an available port in the selected fnox profile');
    }
  }

  final deviceId = operation == 'debug' && {'ios', 'android'}.contains(platform) && !_hasExplicitDevice(forwarded)
      ? await _resolveDeviceId(platform)
      : null;

  if (platform == 'web') {
    await generateWebAppConfig();
  } else {
    await generateNativeAppConfig();
  }

  final flutterArguments = buildFlutterArguments(
    operation: operation,
    platform: platform,
    nativeFlavor: flavor.name,
    webPort: resolvedEnvironment['WEB_PORT'],
    deviceId: deviceId,
    forwarded: forwarded,
  );
  if (isWebDebug) {
    exitCode = await runWebFlutterProcess(flutterArguments, expectedPort: int.parse(resolvedEnvironment['WEB_PORT']!));
  } else {
    final child = await Process.start('flutter', flutterArguments, mode: ProcessStartMode.inheritStdio);
    exitCode = await child.exitCode;
  }
}

List<String> buildFlutterArguments({
  required String operation,
  required String platform,
  required String nativeFlavor,
  required String? webPort,
  required List<String> forwarded,
  String? deviceId,
}) => switch ((operation, platform)) {
  ('debug', 'web') => ['run', '-d', 'web-server', '--web-port', webPort!, ...forwarded],
  ('debug', _) => [
    'run',
    '--flavor',
    nativeFlavor,
    if (deviceId != null) ...['-d', deviceId],
    ...forwarded,
  ],
  ('build', 'ios') => ['build', 'ios', '--flavor', nativeFlavor, ...forwarded],
  ('build', 'android') => ['build', 'appbundle', '--flavor', nativeFlavor, ...forwarded],
  ('build', 'web') => ['build', 'web', ...forwarded],
  _ => throw StateError('unreachable'),
};

/// The envied builder reads the generator process environment, which build_runner
/// does not track as an input. Clear its cache so a profile switch cannot reuse
/// the previous profile's generated values.
Future<void> generateNativeAppConfig() async {
  for (final action in ['clean', 'build']) {
    final child = await Process.start('dart', ['run', 'build_runner', action], mode: ProcessStartMode.inheritStdio);
    final result = await child.exitCode;
    if (result != 0) _fail('Dart code generation $action failed ($result)');
  }
}

Future<void> generateWebAppConfig() async {
  final child = await Process.start('mise', ['run', 'generate:dart:fixture'], mode: ProcessStartMode.inheritStdio);
  final result = await child.exitCode;
  if (result != 0) _fail('Web fixture code generation failed ($result)');
}

List<String> normalizeForwardedArguments(Iterable<String> arguments) {
  final result = arguments.toList();
  return result.firstOrNull == '--' ? result.skip(1).toList() : result;
}

bool _hasExplicitDevice(List<String> arguments) =>
    arguments.any((argument) => argument == '-d' || argument == '--device-id' || argument.startsWith('--device-id='));

Future<String> _resolveDeviceId(String platform) async {
  final result = await Process.run('flutter', ['devices', '--machine']);
  if (result.exitCode != 0) _fail('Could not discover Flutter devices:\n${result.stderr}');

  late final List<FlutterDevice> devices;
  try {
    devices = parseFlutterDevices(result.stdout as String);
  } on FormatException catch (error) {
    _fail('Could not parse Flutter devices: ${error.message}');
  }

  final selected = selectPlatformDevice(devices, platform);
  if (selected != null) return selected.id;
  final candidates = devices.where((device) => device.isSupported && device.supports(platform)).toList();
  if (candidates.isEmpty) {
    _fail('No supported $platform device is connected. Start a Simulator/emulator or pass -d <deviceId>.');
  }
  _fail(
    'More than one $platform device is connected. Pass -d <deviceId>: '
    '${candidates.map((device) => '${device.name} (${device.id})').join(', ')}',
  );
}

List<FlutterDevice> parseFlutterDevices(String source) {
  final decoded = jsonDecode(source);
  if (decoded is! List<Object?>) throw const FormatException('flutter devices did not return a JSON array');
  return decoded
      .map((value) {
        if (value is! Map<String, Object?>) throw const FormatException('flutter device entry is not an object');
        final id = value['id'];
        final name = value['name'];
        final targetPlatform = value['targetPlatform'];
        final emulator = value['emulator'];
        if (id is! String || name is! String || targetPlatform is! String || emulator is! bool) {
          throw const FormatException('flutter device entry is missing required fields');
        }
        return FlutterDevice(
          id: id,
          name: name,
          targetPlatform: targetPlatform,
          emulator: emulator,
          isSupported: value['isSupported'] != false,
        );
      })
      .toList(growable: false);
}

FlutterDevice? selectPlatformDevice(List<FlutterDevice> devices, String platform) {
  final candidates = devices.where((device) => device.isSupported && device.supports(platform)).toList();
  if (candidates.length == 1) return candidates.single;

  // Prefer a single booted iOS Simulator over attached physical devices. This
  // keeps local debug independent from Apple signing unless -d is explicit.
  if (platform == 'ios') {
    final simulators = candidates.where((device) => device.emulator).toList();
    if (simulators.length == 1) return simulators.single;
  }
  return null;
}

final class FlutterDevice {
  const FlutterDevice({
    required this.id,
    required this.name,
    required this.targetPlatform,
    required this.emulator,
    required this.isSupported,
  });

  final String id;
  final String name;
  final String targetPlatform;
  final bool emulator;
  final bool isSupported;

  bool supports(String platform) => switch (platform) {
    'ios' => targetPlatform == 'ios',
    'android' => targetPlatform.startsWith('android'),
    _ => false,
  };
}

String? managedFlutterArgumentError({
  required String operation,
  required String platform,
  required List<String> forwarded,
}) {
  if (forwarded.any((argument) => argument == '--flavor' || argument.startsWith('--flavor='))) {
    return 'Do not pass --flavor directly; select the canonical flavor with FNOX_PROFILE';
  }
  if (platform != 'web' &&
      forwarded.any(
        (argument) =>
            argument == '--dart-define' ||
            argument.startsWith('--dart-define=') ||
            argument == '--dart-define-from-file' ||
            argument.startsWith('--dart-define-from-file='),
      )) {
    return 'Native app configuration is selected by FNOX_PROFILE; do not override --dart-define';
  }
  if (operation == 'debug' && platform == 'web') {
    final overridesManagedWebServer = forwarded.any(
      (argument) =>
          argument == '-d' ||
          argument == '--device-id' ||
          argument.startsWith('--device-id=') ||
          argument == '--web-port' ||
          argument.startsWith('--web-port='),
    );
    if (overridesManagedWebServer) {
      return 'debug:web owns the web-server device and WEB_PORT; do not override -d, --device-id, or --web-port';
    }
  }
  return null;
}

Future<bool> isTcpPortAvailable(int port) async {
  try {
    final socket = await ServerSocket.bind(InternetAddress.loopbackIPv4, port);
    await socket.close();
    return true;
  } on SocketException {
    return false;
  }
}

Uri? webServerUriFromOutput(String line, {required int expectedPort}) {
  for (final match in RegExp(r'https?://(?:localhost|127\.0\.0\.1|\[::1\]):\d+').allMatches(line)) {
    final uri = Uri.tryParse(match.group(0)!);
    if (uri != null && uri.port == expectedPort) return uri;
  }
  return null;
}

Future<int> runWebFlutterProcess(List<String> arguments, {required int expectedPort}) async {
  final child = await Process.start('flutter', arguments);
  var browserOpened = false;
  final stdoutDone = child.stdout.transform(utf8.decoder).transform(const LineSplitter()).forEach((line) {
    stdout.writeln(line);
    final uri = webServerUriFromOutput(line, expectedPort: expectedPort);
    if (!browserOpened && uri != null) {
      browserOpened = true;
      unawaited(_openBrowser(uri));
    }
  });
  final stderrDone = child.stderr.transform(utf8.decoder).transform(const LineSplitter()).forEach(stderr.writeln);
  final childExitCode = await child.exitCode;
  await Future.wait([stdoutDone, stderrDone]);
  return childExitCode;
}

String _requiredEnvironment(String name) {
  final value = Platform.environment[name];
  if (value == null || value.trim().isEmpty) _fail('$name is required for the selected flavor');
  return value;
}

Future<void> _openBrowser(Uri uri) async {
  try {
    if (Platform.isMacOS) {
      await Process.start('open', [uri.toString()]);
    } else if (Platform.isWindows) {
      await Process.start('cmd', ['/c', 'start', '', uri.toString()]);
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
