import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../tool/flutter_task.dart' as flutter_task;
import '../../tool/src/flavor_contract.dart';

void main() {
  test('repository flavor contract matches fnox and native projects', () {
    final root = findRepositoryRoot(Directory.current);
    final contract = FlavorContract.load(File.fromUri(root.uri.resolve('config/flavors.json')));

    expect(contract.validateRepository(root), isEmpty);
    expect(contract.defaultProfile, 'dev');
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
}
