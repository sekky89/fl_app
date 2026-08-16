import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../../tools/dart/flutter_task.dart' as flutter_task;
import '../../../tools/dart/src/flavor_contract.dart';

void main() {
  test('repository flavor contract matches fnox and native projects', () {
    final root = findRepositoryRoot(Directory.current);
    final contract = FlavorContract.load(File.fromUri(root.uri.resolve('config/flavors.json')));

    expect(contract.validateRepository(root), isEmpty);
    expect(contract.defaultProfile, 'dev');
    expect(contract.iosDeploymentTarget, '15.0');
    expect(contract.requireFlavor('stg').iosBundleIdentifier, 'jp.example.fieldflow.stg');
  });

  test('rejects an unknown profile and implicit prod default', () {
    final root = findRepositoryRoot(Directory.current);
    final original = jsonDecode(File.fromUri(root.uri.resolve('config/flavors.json')).readAsStringSync());
    final temporaryDirectory = Directory.systemTemp.createTempSync('flavor-contract-test-');
    addTearDown(() => temporaryDirectory.deleteSync(recursive: true));
    final json = (original as Map<String, Object?>)..['defaultProfile'] = 'prod';
    final file = File.fromUri(temporaryDirectory.uri.resolve('flavors.json'))..writeAsStringSync(jsonEncode(json));
    final contract = FlavorContract.load(file);

    expect(() => contract.requireFlavor('unknown'), throwsFormatException);
    expect(contract.validateRepository(root), contains('defaultProfile must not select prod implicitly'));
  });

  test('detects a native mapping that differs from the canonical contract', () {
    final root = findRepositoryRoot(Directory.current);
    final original = jsonDecode(File.fromUri(root.uri.resolve('config/flavors.json')).readAsStringSync());
    final temporaryDirectory = Directory.systemTemp.createTempSync('flavor-contract-test-');
    addTearDown(() => temporaryDirectory.deleteSync(recursive: true));
    final json = original as Map<String, Object?>;
    final flavors = json['flavors']! as Map<String, Object?>;
    final dev = flavors['dev']! as Map<String, Object?>;
    dev['displayName'] = 'Unexpected Name';
    final file = File.fromUri(temporaryDirectory.uri.resolve('flavors.json'))..writeAsStringSync(jsonEncode(json));
    final contract = FlavorContract.load(file);

    final errors = contract.validateRepository(root);

    expect(errors, contains('Android display name dev does not match config/flavors.json'));
    expect(errors, contains('iOS Debug-dev settings does not match config/flavors.json'));
  });

  test('uses native flavor name when fnox profile has a different name', () {
    const definition = FlavorDefinition(
      name: 'dev',
      fnoxProfile: 'local-development',
      androidApplicationId: 'jp.example.fieldflow.dev',
      iosBundleIdentifier: 'jp.example.fieldflow.dev',
      displayName: 'FieldFlow Dev',
      androidIcon: 'ic_launcher_dev',
      iosIcon: 'AppIcon-dev',
      auth0Scheme: 'https',
    );

    final arguments = flutter_task.buildFlutterArguments(
      operation: 'build',
      platform: 'android',
      nativeFlavor: definition.name,
      webPort: null,
      forwarded: const ['--release'],
    );

    expect(arguments, ['build', 'appbundle', '--flavor', 'dev', '--release']);
    expect(arguments, isNot(contains(definition.fnoxProfile)));
  });

  test('selects the only booted iOS Simulator ahead of physical devices', () {
    final devices = flutter_task.parseFlutterDevices('''
      [
        {"name":"Physical iPhone","id":"phone","isSupported":true,"targetPlatform":"ios","emulator":false},
        {"name":"iPhone Simulator","id":"simulator","isSupported":true,"targetPlatform":"ios","emulator":true},
        {"name":"Android","id":"android","isSupported":true,"targetPlatform":"android-arm64","emulator":true}
      ]
    ''');

    expect(flutter_task.selectPlatformDevice(devices, 'ios')?.id, 'simulator');
    expect(flutter_task.selectPlatformDevice(devices, 'android')?.id, 'android');
  });

  test('adds a resolved device to debug arguments', () {
    expect(
      flutter_task.buildFlutterArguments(
        operation: 'debug',
        platform: 'ios',
        nativeFlavor: 'dev',
        webPort: null,
        deviceId: 'simulator-id',
        forwarded: const ['--verbose'],
      ),
      ['run', '--flavor', 'dev', '-d', 'simulator-id', '--verbose'],
    );
  });
}
