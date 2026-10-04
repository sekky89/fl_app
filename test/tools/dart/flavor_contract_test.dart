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
    expect(contract.iosDeploymentTarget, '15.0');
    expect(contract.requireFlavor('stg').fnoxProfile, 'stg');
    expect(
      contract.nativeBuildEnvironment,
      containsAll(['ANDROID_APPLICATION_ID', 'IOS_BUNDLE_IDENTIFIER', 'APP_DISPLAY_NAME_ENV']),
    );
  });

  test('rejects an unknown profile', () {
    final root = findRepositoryRoot(Directory.current);
    final original = jsonDecode(File.fromUri(root.uri.resolve('config/flavors.json')).readAsStringSync());
    final temporaryDirectory = Directory.systemTemp.createTempSync('flavor-contract-test-');
    addTearDown(() => temporaryDirectory.deleteSync(recursive: true));
    final json = original as Map<String, Object?>;
    final file = File.fromUri(temporaryDirectory.uri.resolve('flavors.json'))..writeAsStringSync(jsonEncode(json));
    final contract = FlavorContract.load(file);

    expect(() => contract.requireFlavor('unknown'), throwsFormatException);
    expect(contract.validateRepository(root), isEmpty);
  });

  test('requires fnox-managed native identity values in the flavor contract', () {
    final root = findRepositoryRoot(Directory.current);
    final original = jsonDecode(File.fromUri(root.uri.resolve('config/flavors.json')).readAsStringSync());
    final temporaryDirectory = Directory.systemTemp.createTempSync('flavor-contract-test-');
    addTearDown(() => temporaryDirectory.deleteSync(recursive: true));
    final json = original as Map<String, Object?>;
    final requiredEnvironment = json['requiredEnvironment']! as Map<String, Object?>;
    (requiredEnvironment['nativeBuild']! as List<Object?>).remove('APP_DISPLAY_NAME_ENV');
    final file = File.fromUri(temporaryDirectory.uri.resolve('flavors.json'))..writeAsStringSync(jsonEncode(json));
    final contract = FlavorContract.load(file);

    final errors = contract.validateRepository(root);

    expect(errors, contains('nativeBuild must require APP_DISPLAY_NAME_ENV'));
  });

  test('rejects malformed native identity values before a build', () {
    final root = findRepositoryRoot(Directory.current);
    final contract = FlavorContract.load(File.fromUri(root.uri.resolve('config/flavors.json')));
    final errors = contract.validateResolvedEnvironment(contract.requireFlavor('dev'), {
      'API_BASE_URL': 'https://api.example.invalid',
      'AUTH0_DOMAIN': 'auth.example.invalid',
      'AUTH0_CLIENT_ID': 'client',
      'AUTH0_AUDIENCE': 'urn:example:api',
      'AUTH0_ORGANIZATION_ID': 'org_example',
      'ANDROID_APPLICATION_ID': 'invalid id',
      'IOS_BUNDLE_IDENTIFIER': 'invalid id',
      'APP_DISPLAY_NAME_ENV': ' Bad name ',
    }, root);

    expect(errors, contains('ANDROID_APPLICATION_ID is not a valid Android application ID'));
    expect(errors, contains('IOS_BUNDLE_IDENTIFIER is not a valid iOS bundle identifier'));
    expect(errors, contains('APP_DISPLAY_NAME_ENV must not contain surrounding whitespace or control characters'));
  });

  test('rejects another profile’s reserved app identities before a build', () {
    final root = findRepositoryRoot(Directory.current);
    final contract = FlavorContract.load(File.fromUri(root.uri.resolve('config/flavors.json')));
    final errors = contract.validateResolvedEnvironment(contract.requireFlavor('stg'), {
      'API_BASE_URL': 'https://api.example.invalid',
      'AUTH0_DOMAIN': 'auth.example.invalid',
      'AUTH0_CLIENT_ID': 'client',
      'AUTH0_AUDIENCE': 'urn:example:api',
      'AUTH0_ORGANIZATION_ID': 'org_example',
      'ANDROID_APPLICATION_ID': 'com.h4cca.camel',
      'IOS_BUNDLE_IDENTIFIER': 'com.h4cca.camel',
      'APP_DISPLAY_NAME_ENV': 'Camel Staging',
    }, root);

    expect(errors, contains('ANDROID_APPLICATION_ID for stg matches the reserved identity of prod'));
    expect(errors, contains('IOS_BUNDLE_IDENTIFIER for stg matches the reserved identity of prod'));
  });

  test('uses native flavor name when fnox profile has a different name', () {
    const definition = FlavorDefinition(
      name: 'dev',
      fnoxProfile: 'local-development',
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

  test('rejects native build value overrides', () {
    expect(
      flutter_task.managedFlutterArgumentError(
        operation: 'debug',
        platform: 'ios',
        forwarded: const ['--dart-define=API_BASE_URL=https://other.example.invalid'],
      ),
      contains('FNOX_PROFILE'),
    );
    expect(
      flutter_task.managedFlutterArgumentError(
        operation: 'build',
        platform: 'android',
        forwarded: const ['--dart-define-from-file=local.env'],
      ),
      contains('FNOX_PROFILE'),
    );
  });
}
