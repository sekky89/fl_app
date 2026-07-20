import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http_performance_harness/src/http_performance_profile_artifact.dart';

void main() {
  late Directory temporaryDirectory;

  setUp(() async {
    temporaryDirectory = await Directory.systemTemp.createTemp('http-profile-artifact-test-');
  });

  tearDown(() async {
    await temporaryDirectory.delete(recursive: true);
  });

  test('writes completed samples and host run metadata', () async {
    final outputPath = '${temporaryDirectory.path}/profile.ndjson';
    final data = _profileData(completed: true, expectedSampleCount: 1);

    await writeHttpPerformanceProfileArtifact(
      data,
      environment: {
        httpProfileOutputPathEnvironmentKey: outputPath,
        'HTTP_PROFILE_BUILD_MODE': 'profile',
        'HTTP_PROFILE_DEVICE_NAME': 'Pixel 10',
      },
    );

    final outputLines = await File(outputPath).readAsLines();
    expect(outputLines, hasLength(1));
    expect((jsonDecode(outputLines.single) as Map<String, dynamic>)['schemaVersion'], 3);
    final metadata = jsonDecode(await File('$outputPath.metadata.json').readAsString()) as Map<String, dynamic>;
    expect(metadata['capturedSampleCount'], 1);
    expect(metadata['profile'], {'buildMode': 'profile', 'deviceName': 'Pixel 10'});
    expect((metadata['summary'] as Map<String, dynamic>)['completed'], isTrue);
  });

  test('writes partial samples before rejecting an incomplete run', () async {
    final outputPath = '${temporaryDirectory.path}/partial.ndjson';
    final data = _profileData(completed: false, expectedSampleCount: 2);

    await expectLater(
      writeHttpPerformanceProfileArtifact(data, environment: {httpProfileOutputPathEnvironmentKey: outputPath}),
      throwsA(isA<StateError>()),
    );

    expect(await File(outputPath).readAsLines(), hasLength(1));
    final metadata = jsonDecode(await File('$outputPath.metadata.json').readAsString()) as Map<String, dynamic>;
    expect(metadata['capturedSampleCount'], 1);
    expect((metadata['summary'] as Map<String, dynamic>)['completed'], isFalse);
  });

  test('rejects a full-count artifact that was not marked completed', () async {
    final data = _profileData(completed: false, expectedSampleCount: 1);

    await expectLater(
      writeHttpPerformanceProfileArtifact(
        data,
        environment: {httpProfileOutputPathEnvironmentKey: '${temporaryDirectory.path}/not-completed.ndjson'},
      ),
      throwsA(isA<StateError>().having((error) => error.message, 'message', contains('did not complete'))),
    );
  });

  test('rejects a completed artifact with an unsupported sample schema', () async {
    final data = _profileData(completed: true, expectedSampleCount: 1);
    final samples = data['httpProfileSamples'] as List<dynamic>;
    (samples.single as Map<String, dynamic>)['schemaVersion'] = 1;

    await expectLater(
      writeHttpPerformanceProfileArtifact(
        data,
        environment: {httpProfileOutputPathEnvironmentKey: '${temporaryDirectory.path}/invalid.ndjson'},
      ),
      throwsA(isA<StateError>()),
    );
  });

  test('rejects an artifact without valid main-isolate observation', () async {
    final data = _profileData(completed: true, expectedSampleCount: 1);
    final samples = data['httpProfileSamples'] as List<dynamic>;
    final sample = samples.single as Map<String, dynamic>;
    sample['runtime'] = <String, dynamic>{'eventLoopObservationValid': false};

    await expectLater(
      writeHttpPerformanceProfileArtifact(
        data,
        environment: {httpProfileOutputPathEnvironmentKey: '${temporaryDirectory.path}/inconclusive.ndjson'},
      ),
      throwsA(isA<StateError>().having((error) => error.message, 'message', contains('event-loop observation'))),
    );
  });

  test('rejects an artifact whose actual and expected record counts differ', () async {
    final data = _profileData(completed: true, expectedSampleCount: 1);
    final samples = data['httpProfileSamples'] as List<dynamic>;
    (samples.single as Map<String, dynamic>)['itemCount'] = 99999;

    await expectLater(
      writeHttpPerformanceProfileArtifact(
        data,
        environment: {httpProfileOutputPathEnvironmentKey: '${temporaryDirectory.path}/wrong-count.ndjson'},
      ),
      throwsA(isA<StateError>().having((error) => error.message, 'message', contains('unexpected item count'))),
    );
  });
}

Map<String, dynamic> _profileData({required bool completed, required int expectedSampleCount}) => {
  'httpProfileSamples': <dynamic>[
    <String, dynamic>{
      'schemaVersion': 3,
      'iteration': 1,
      'itemCount': 2,
      'expectedItemCount': 2,
      'runtime': <String, dynamic>{'eventLoopObservationValid': true},
    },
  ],
  'httpProfileSummary': <String, dynamic>{
    'schemaVersion': 3,
    'sampleCount': 1,
    'expectedSampleCount': expectedSampleCount,
    'scenarioCount': expectedSampleCount,
    'completed': completed,
  },
};
