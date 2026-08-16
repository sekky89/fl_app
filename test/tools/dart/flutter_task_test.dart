import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../../tools/dart/flutter_task.dart' as flutter_task;

void main() {
  test('drops the mise argument separator before forwarding Flutter arguments', () {
    expect(flutter_task.normalizeForwardedArguments(const ['--', '--no-resident']), ['--no-resident']);
    expect(flutter_task.normalizeForwardedArguments(const ['--verbose']), ['--verbose']);
  });

  test('web build neither requires nor forwards a development server port', () {
    final arguments = flutter_task.buildFlutterArguments(
      operation: 'build',
      platform: 'web',
      nativeFlavor: 'dev',
      webPort: null,
      forwarded: const ['--release'],
    );

    expect(arguments, ['build', 'web', '--release']);
  });

  test('web debug forwards server arguments and configured port', () {
    final arguments = flutter_task.buildFlutterArguments(
      operation: 'debug',
      platform: 'web',
      nativeFlavor: 'dev',
      webPort: '8123',
      forwarded: const ['--web-hostname', '127.0.0.1'],
    );

    expect(arguments, ['run', '-d', 'web-server', '--web-port', '8123', '--web-hostname', '127.0.0.1']);
  });

  test('web debug rejects arguments that bypass its device and port ownership', () {
    expect(
      flutter_task.managedFlutterArgumentError(
        operation: 'debug',
        platform: 'web',
        forwarded: const ['--web-port=9000'],
      ),
      contains('debug:web owns'),
    );
    expect(
      flutter_task.managedFlutterArgumentError(
        operation: 'debug',
        platform: 'native',
        forwarded: const ['-d', 'pixel'],
      ),
      isNull,
    );
  });

  test('recognizes only the configured web server readiness URL', () {
    expect(
      flutter_task.webServerUriFromOutput('lib/main.dart is being served at http://localhost:8123', expectedPort: 8123),
      Uri.parse('http://localhost:8123'),
    );
    expect(
      flutter_task.webServerUriFromOutput('Another service is at http://localhost:9000', expectedPort: 8123),
      isNull,
    );
    expect(flutter_task.webServerUriFromOutput('Compiling...', expectedPort: 8123), isNull);
  });

  test('detects an occupied loopback port before starting Flutter', () async {
    final listener = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0, shared: false);
    addTearDown(listener.close);

    expect(await flutter_task.isTcpPortAvailable(listener.port), isFalse);
  });
}
