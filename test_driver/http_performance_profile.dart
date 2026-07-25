import 'dart:io';

import 'package:integration_test/integration_test_driver.dart';

import 'package:fl_app/measurement/http_performance_profile_artifact.dart';

Future<void> main() => integrationDriver(
  responseDataCallback: (data) => writeHttpPerformanceProfileArtifact(data, environment: Platform.environment),
  writeResponseOnFailure: true,
);
