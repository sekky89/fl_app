import 'dart:convert';
import 'dart:io';

const httpProfileOutputPathEnvironmentKey = 'HTTP_PROFILE_OUTPUT_PATH';
const _metadataEnvironmentKeys = <String, String>{
  'HTTP_PROFILE_RUN_ID': 'runId',
  'HTTP_PROFILE_BUILD_MODE': 'buildMode',
  'HTTP_PROFILE_DEVICE_ID': 'deviceId',
  'HTTP_PROFILE_DEVICE_NAME': 'deviceName',
  'HTTP_PROFILE_OS_VERSION': 'osVersion',
  'HTTP_PROFILE_REFRESH_RATE_HZ': 'refreshRateHz',
  'HTTP_PROFILE_FLAVOR': 'flavor',
  'HTTP_PROFILE_REVISION': 'revision',
};

/// Writes and validates the measurement driver result.
Future<void> writeHttpPerformanceProfileArtifact(
  Map<String, dynamic>? data, {
  required Map<String, String> environment,
}) async {
  final rawSamples = data?['httpProfileSamples'];
  final rawSummary = data?['httpProfileSummary'];
  _validateCompletedArtifact(rawSamples: rawSamples, rawSummary: rawSummary);

  final samples = rawSamples is List<dynamic> ? rawSamples : const <dynamic>[];
  final output = samples.isEmpty ? '' : '${samples.map(jsonEncode).join('\n')}\n';
  final outputPath = environment[httpProfileOutputPathEnvironmentKey];
  final metadata = <String, Object?>{
    'artifactSchemaVersion': 2,
    'valid': true,
    'sampleSchemaVersion': 3,
    'capturedSampleCount': samples.length,
    'profile': _environmentMetadata(environment),
    if (rawSummary is Map<String, dynamic>) 'summary': rawSummary,
  };

  if (outputPath == null || outputPath.isEmpty) {
    stdout.write(output);
    stdout.writeln('HTTP_PROFILE_METADATA ${jsonEncode(metadata)}');
  } else {
    final file = File(outputPath);
    await file.parent.create(recursive: true);
    await file.writeAsString(output);
    final metadataFile = File('$outputPath.metadata.json');
    await metadataFile.writeAsString('${const JsonEncoder.withIndent('  ').convert(metadata)}\n');
    stdout.writeln('HTTP profile samples written: ${file.absolute.path} (${samples.length} samples)');
    stdout.writeln('HTTP profile metadata written: ${metadataFile.absolute.path}');
  }
}

Map<String, String> _environmentMetadata(Map<String, String> environment) => {
  for (final entry in _metadataEnvironmentKeys.entries)
    if (environment[entry.key]?.isNotEmpty ?? false) entry.value: environment[entry.key]!,
};

void _validateCompletedArtifact({required Object? rawSamples, required Object? rawSummary}) {
  if (rawSamples is! List<dynamic>) {
    throw StateError('Integration test did not return httpProfileSamples.');
  }
  if (rawSummary is! Map<String, dynamic>) {
    throw StateError('Integration test did not return httpProfileSummary.');
  }
  if (rawSummary['schemaVersion'] != 3) {
    throw StateError('Unsupported HTTP profile summary schema: ${rawSummary['schemaVersion']}.');
  }
  for (var index = 0; index < rawSamples.length; index++) {
    final sample = rawSamples[index];
    if (sample is! Map<String, dynamic> || sample['schemaVersion'] != 3) {
      throw StateError('HTTP profile sample $index does not use schema version 3.');
    }
    if (sample['itemCount'] != sample['expectedItemCount']) {
      throw StateError('HTTP profile sample $index has an unexpected item count.');
    }
    final runtime = sample['runtime'];
    if (runtime is! Map<String, dynamic> || runtime['eventLoopObservationValid'] != true) {
      throw StateError('HTTP profile sample $index has no valid main-isolate event-loop observation.');
    }
  }
  final expectedSampleCount = rawSummary['expectedSampleCount'];
  if (expectedSampleCount is! int || expectedSampleCount < 1) {
    throw StateError('HTTP profile summary has no valid expectedSampleCount.');
  }
  if (rawSummary['sampleCount'] != rawSamples.length || rawSamples.length != expectedSampleCount) {
    throw StateError(
      'Incomplete HTTP profile artifact: captured ${rawSamples.length} of $expectedSampleCount expected samples.',
    );
  }
  if (rawSummary['completed'] != true) {
    throw StateError('HTTP profile run did not complete.');
  }
}
