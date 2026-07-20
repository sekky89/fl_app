import 'dart:io';

import 'package:integration_test/integration_test_driver.dart';

import '../tool/src/http_performance_profile_artifact.dart';

Future<void> main() => integrationDriver(
  responseDataCallback: (data) => writeHttpPerformanceProfileArtifact(data, environment: Platform.environment),
  writeResponseOnFailure: true,
);
