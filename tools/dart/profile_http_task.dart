import 'dart:convert';
import 'dart:io';

import 'package:fl_app/domain/validation/api_performance_probe.dart';

const _measurementServiceIdentity = 'fieldflow-measurement-mock';
const _measurementHealthPath = '/_measurement/health';
const _measurementHealthTimeout = Duration(seconds: 30);
const _localLoopbackHosts = {'127.0.0.1', 'localhost', '::1'};

void main(List<String> arguments) async {
  final forwardedArguments = _normalizeForwardedArguments(arguments);
  final mode = _requiredEnvironment('HTTP_PROFILE_BUILD_MODE');
  final flavor = _requiredEnvironment('HTTP_PROFILE_FLAVOR');
  final explicitBaseUrl = Platform.environment['HTTP_PROFILE_BASE_URL'];
  final baseUrl = _requiredEnvironmentOrFallback(
    name: 'HTTP_PROFILE_BASE_URL',
    fallback: Platform.environment['API_BASE_URL'],
  );
  stdout.writeln(
    '[http-profile] base URL: $baseUrl'
    ' (source: ${explicitBaseUrl == null || explicitBaseUrl.trim().isEmpty ? "API_BASE_URL" : "HTTP_PROFILE_BASE_URL"})',
  );

  _validateRequestedMode(mode: mode, forwarded: forwardedArguments);
  _validateForwardedFlutterArguments(forwarded: forwardedArguments);
  _validateDeviceReachability(baseUrl: baseUrl, forwarded: forwardedArguments);
  _preflightOutputPath();
  await _preflightApi(baseUrl: baseUrl);
  const profileName = 'dev,measurement';
  final command = [
    'fnox',
    'exec',
    '--profile',
    profileName,
    '--if-missing',
    'error',
    '--',
    'flutter',
    'drive',
    ...forwardedArguments,
  ];

  stderr.writeln('[http-profile] flavor=$flavor mode=$mode launch');
  final child = await Process.start(command.first, command.sublist(1), mode: ProcessStartMode.inheritStdio);
  final exitCode = await child.exitCode;
  exit(exitCode);
}

List<String> _normalizeForwardedArguments(List<String> arguments) {
  if (arguments.isEmpty) return const [];
  if (arguments.first == '--') return arguments.sublist(1);
  return arguments;
}

void _validateRequestedMode({required String mode, required List<String> forwarded}) {
  if (mode != 'profile' && mode != 'debug') {
    _fail('HTTP_PROFILE_BUILD_MODE must be "profile" or "debug", got: $mode');
  }
  final expectedProfile = mode == 'profile';
  final hasProfile = forwarded.contains('--profile');
  final hasDebug = forwarded.contains('--debug');
  if (expectedProfile && !hasProfile) _fail('HTTP_PROFILE_BUILD_MODE=profile requires flutter drive --profile');
  if (!expectedProfile && mode == 'debug' && !hasDebug) {
    _fail('HTTP_PROFILE_BUILD_MODE=debug requires flutter drive --debug');
  }
  if (mode == 'profile' && hasDebug) _fail('Do not pass --debug when HTTP_PROFILE_BUILD_MODE=profile');
  if (mode == 'debug' && hasProfile) _fail('Do not pass --profile when HTTP_PROFILE_BUILD_MODE=debug');
}

void _validateForwardedFlutterArguments({required List<String> forwarded}) {
  final (hasDriver, hasTarget) = (
    _containsFlagValuePair(forwarded, '--driver'),
    _containsFlagValuePair(forwarded, '--target'),
  );
  if (!hasDriver) {
    _fail('Missing required --driver argument for flutter drive.');
  }
  if (!hasTarget) {
    _fail('Missing required --target argument for flutter drive.');
  }
  if (_extractFlagValue(forwarded, '--device-id', short: '-d') == null) {
    _fail('HTTP measurement requires an explicit --device-id/-d target.');
  }
  if (_extractFlagValue(forwarded, '--flavor') != 'dev') {
    _fail('HTTP measurement must use the canonical dev native flavor.');
  }
  if (!forwarded.contains('--dart-define=ENABLE_HTTP_MEASUREMENT=true')) {
    _fail(
      'HTTP measurement requires '
      '--dart-define=ENABLE_HTTP_MEASUREMENT=true.',
    );
  }
  if (_containsFlag(forwarded, '--trace-startup')) {
    stdout.writeln('[http-profile] warning: --trace-startup is enabled; this may distort timing.');
  }
}

void _validateDeviceReachability({required String baseUrl, required List<String> forwarded}) {
  final uri = Uri.tryParse(baseUrl);
  if (uri == null) return;

  final host = uri.host;
  if (!_localLoopbackHosts.contains(host)) return;

  final targetDevice = _extractFlagValue(forwarded, '--device-id', short: '-d');
  final isAndroidEmulator = targetDevice != null && targetDevice.contains('emulator-');
  if (isAndroidEmulator) {
    _fail(
      'Android emulators cannot reach host loopback via $host. '
      'Use 10.0.2.2 for API_BASE_URL/HTTP_PROFILE_BASE_URL.',
    );
  }

  if (targetDevice == 'ios' || targetDevice == 'android') {
    _fail('HTTP measurement requires a concrete device id, not the platform alias "$targetDevice".');
  }
  if (targetDevice != null) {
    stdout.writeln(
      '[http-profile] note: base URL uses host loopback $host. '
      'Confirm it is reachable from the selected iOS target; physical devices normally require a LAN-reachable URL.',
    );
  }
}

bool _containsFlag(List<String> arguments, String flag) => arguments.any((value) => value == flag);

bool _containsFlagValuePair(List<String> arguments, String flag) {
  for (var index = 0; index < arguments.length; index++) {
    if (arguments[index] == flag) {
      return index + 1 < arguments.length && arguments[index + 1].isNotEmpty && !arguments[index + 1].startsWith('-');
    }
    if (arguments[index].startsWith('$flag=')) {
      return arguments[index].length > '$flag='.length;
    }
  }
  return false;
}

String? _extractFlagValue(List<String> arguments, String flag, {String? short}) {
  for (var index = 0; index < arguments.length; index++) {
    if (arguments[index] == flag) {
      if (index + 1 >= arguments.length) return null;
      return arguments[index + 1];
    }
    if (short != null && arguments[index] == short) {
      if (index + 1 >= arguments.length) return null;
      return arguments[index + 1];
    }
    if (arguments[index].startsWith('$flag=')) {
      return arguments[index].substring('$flag='.length);
    }
    if (short != null && arguments[index].startsWith('$short=')) {
      return arguments[index].substring('$short='.length);
    }
  }
  return null;
}

Future<void> _preflightApi({required String baseUrl}) async {
  final uri = Uri.tryParse(baseUrl);
  if (uri == null) _fail('HTTP_PROFILE_BASE_URL is invalid: $baseUrl');

  final deadline = DateTime.now().add(_measurementHealthTimeout);
  HttpClientException? lastError;
  final client = HttpClient();
  try {
    while (DateTime.now().isBefore(deadline)) {
      try {
        final request = await client.getUrl(uri.replace(path: _measurementHealthPath));
        final response = await request.close();
        final body = await response.transform(utf8.decoder).join();
        final decoded = jsonDecode(body);
        if (response.statusCode != HttpStatus.ok) {
          _fail('Health endpoint returned HTTP ${response.statusCode}: $body');
        }
        if (decoded is! Map<String, Object?>) {
          _fail('Health endpoint returned unexpected payload: $body');
        }
        if (decoded['service'] != _measurementServiceIdentity) {
          _fail('Health endpoint service mismatch: got ${decoded['service']}, expected $_measurementServiceIdentity');
        }
        if (decoded['schemaVersion'] != 1) {
          _fail('Health endpoint schemaVersion invalid: ${decoded['schemaVersion']}');
        }
        final payloads = decoded['payloads'];
        if (payloads is! Map<String, dynamic>) {
          _fail('Health endpoint did not declare measurement payload capabilities.');
        }
        for (final payload in ApiProbePayload.values) {
          if (payloads[payload.name] != payload.expectedItemCount) {
            _fail(
              'Health endpoint payload ${payload.name} expected '
              '${payload.expectedItemCount}, got ${payloads[payload.name]}.',
            );
          }
        }
        stdout.writeln('[http-profile] measurement mock API preflight OK: $uri');
        return;
      } on SocketException catch (error) {
        lastError = HttpClientException('socket', error);
      } on HttpClientException catch (error) {
        lastError = error;
      } on FormatException catch (error) {
        lastError = HttpClientException('parse', error);
      }
      await Future<void>.delayed(const Duration(milliseconds: 200));
    }
  } finally {
    client.close(force: true);
  }

  _fail(
    'Could not preflight measurement API at $baseUrl within ${_measurementHealthTimeout.inSeconds}s. Last error: $lastError',
  );
}

void _preflightOutputPath() {
  final outputPath = Platform.environment['HTTP_PROFILE_OUTPUT_PATH'];
  if (outputPath == null || outputPath.trim().isEmpty) return;
  final outputFile = File(outputPath);
  try {
    if (!outputFile.parent.existsSync()) {
      outputFile.parent.createSync(recursive: true);
    }
    final parentStat = outputFile.parent.statSync();
    if (parentStat.type != FileSystemEntityType.directory) {
      _fail('HTTP_PROFILE_OUTPUT_PATH parent must be a directory: ${outputFile.parent.path}');
    }
    final probe = File(
      '${outputFile.parent.path}/.http-profile-write-probe-$pid-${DateTime.now().microsecondsSinceEpoch}',
    );
    probe.writeAsStringSync('write-probe', flush: true);
    probe.deleteSync();
  } on FileSystemException catch (error) {
    _fail('HTTP_PROFILE_OUTPUT_PATH parent is not writable: ${outputFile.parent.path} ($error)');
  }
}

Never _fail(String message) {
  stderr.writeln(message);
  exit(64);
}

String _requiredEnvironment(String name) {
  final value = Platform.environment[name];
  if (value == null || value.trim().isEmpty) _fail('Missing required environment variable: $name');
  return value;
}

String _requiredEnvironmentOrFallback({required String name, required String? fallback}) {
  final value = Platform.environment[name];
  if (value != null && value.trim().isNotEmpty) return value;
  if (fallback != null && fallback.trim().isNotEmpty) return fallback;
  _fail('Missing required environment variable: $name (and no fallback available)');
}

final class HttpClientException implements Exception {
  HttpClientException(this.context, this.error);

  final String context;
  final Object error;

  @override
  String toString() => '$context: $error';
}
