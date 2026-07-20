import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('keeps the harness dependency graph independent from the business app plugins', () {
    final packageRoot = Directory.current;
    final pubspec = File.fromUri(packageRoot.uri.resolve('pubspec.yaml')).readAsStringSync();
    final workspaceRoot = packageRoot.parent.parent;
    final rootPubspec = File.fromUri(workspaceRoot.uri.resolve('pubspec.yaml')).readAsStringSync();

    expect(rootPubspec, contains('  - apps/http_performance_harness\n'));
    expect(pubspec, contains('  api_client:\n'));
    expect(pubspec, contains('  dio:'));
    for (final forbidden in [
      'auth0_flutter',
      'firebase_core',
      'marionette_flutter',
      'patrol',
      'audio_session',
      'flutter_soloud',
      'drift',
      'image_recognition',
      'fl_app',
    ]) {
      expect(pubspec, isNot(contains(forbidden)), reason: '$forbidden must not enter the measurement plugin graph');
    }
  });

  test('owns mobile targets, integration target, and artifact driver in the harness app', () {
    final packageRoot = Directory.current;

    expect(Directory.fromUri(packageRoot.uri.resolve('android/')).existsSync(), isTrue);
    expect(Directory.fromUri(packageRoot.uri.resolve('ios/')).existsSync(), isTrue);
    expect(
      File.fromUri(packageRoot.uri.resolve('integration_test/http_performance_profile_test.dart')).existsSync(),
      isTrue,
    );
    expect(File.fromUri(packageRoot.uri.resolve('test_driver/http_performance_profile.dart')).existsSync(), isTrue);

    final businessApp = '${packageRoot.parent.resolveSymbolicLinksSync()}/business_app';
    expect(File('$businessApp/integration_test/http_performance_profile_test.dart').existsSync(), isFalse);
    expect(File('$businessApp/test_driver/http_performance_profile.dart').existsSync(), isFalse);
  });
}
