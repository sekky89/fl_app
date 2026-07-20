import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:fl_app/core/logging/development_dio_diagnostics.dart';
import 'package:fl_app/data/api/api_performance_probe.dart';
import 'package:fl_app/data/api/measured_api_client.dart';
import 'package:fl_app/data/inventory/api_inventory_repository.dart';
import 'package:fl_app/data/inventory/api_inventory_submission_service.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:talker/talker.dart';

const _host = '127.0.0.1';
const _port = 18081;

Future<void> main() async {
  final temporaryDirectory = await Directory.systemTemp.createTemp('fieldflow-mock-api-');
  final executable = '${temporaryDirectory.path}/mock-api';
  final build = await Process.run('go', ['build', '-o', executable, '.'], workingDirectory: '../../tools/mock_api');
  if (build.exitCode != 0) {
    await temporaryDirectory.delete(recursive: true);
    throw StateError('Mock API build failed:\n${build.stdout}\n${build.stderr}');
  }
  final process = await Process.start(
    executable,
    const [],
    environment: {...Platform.environment, 'MOCK_API_ADDR': '$_host:$_port'},
  );
  final stdoutLines = <String>[];
  final stderrLines = <String>[];
  final stdoutSubscription = process.stdout
      .transform(const SystemEncoding().decoder)
      .transform(const LineSplitter())
      .listen(stdoutLines.add);
  final stderrSubscription = process.stderr
      .transform(const SystemEncoding().decoder)
      .transform(const LineSplitter())
      .listen(stderrLines.add);

  try {
    await _waitUntilListening(process);
    final talker = Talker(settings: TalkerSettings(enabled: false));
    final probe = ApiPerformanceProbe(MeasuredApiClientFactory(diagnostics: DevelopmentDioDiagnostics(talker)));
    final result = await probe.run(
      const ApiPerformanceProbeRequest(
        baseUrl: 'http://$_host:$_port',
        payload: ApiProbePayload.large,
        gzip: true,
        delay: Duration(milliseconds: 25),
      ),
    );
    if (result.itemCount != 5000 || result.responseBodyBytes <= 0 || result.httpTotal <= Duration.zero) {
      throw StateError('Unexpected mock API probe result: ${result.observableSummary}');
    }
    await _verifyInventoryAdapters(MeasuredApiClientFactory(diagnostics: DevelopmentDioDiagnostics(talker)));
    stdout.writeln('Strict mock API client integration passed: ${result.observableSummary}');
  } finally {
    process.kill(ProcessSignal.sigterm);
    try {
      await process.exitCode.timeout(const Duration(seconds: 5));
    } on TimeoutException {
      process.kill();
      await process.exitCode.timeout(const Duration(seconds: 2));
    }
    await stdoutSubscription.cancel();
    await stderrSubscription.cancel();
    if (stdoutLines.isNotEmpty) {
      stdout.writeln(stdoutLines.join('\n'));
    }
    if (stderrLines.isNotEmpty) {
      stdout.writeln(stderrLines.join('\n'));
    }
    await temporaryDirectory.delete(recursive: true);
  }
  // Flutter native-asset build hooks can leave helper ports alive after the
  // integration work and child process have both completed.
  exit(0);
}

Future<void> _verifyInventoryAdapters(MeasuredApiClientFactory factory) async {
  final client = factory.create('http://$_host:$_port');
  try {
    final headers = <String, dynamic>{'X-Mock-Count': '8', 'X-Mock-Gzip': 'true'};
    final repository = ApiInventoryRepository(
      api: client.getWorkflowsApi(),
      workflowId: 'inventory',
      acceptLanguage: 'ja',
      additionalHeaders: headers,
    );
    final shelves = await repository.loadShelves();
    final products = await repository.loadProducts(shelves.first.id);
    if (shelves.length != 8 || products.length != 8 || products.any((product) => product.version.isEmpty)) {
      throw StateError('Generated inventory read adapter returned an invalid fixture.');
    }

    const operationId = '10000000-0000-4000-8000-000000000001';
    final service = ApiInventorySubmissionService(
      api: client.getWorkflowsApi(),
      operationsApi: client.getOperationsApi(),
      acceptLanguage: 'ja',
      additionalHeaders: const {'X-Mock-Async': 'true'},
      pollInterval: Duration.zero,
    );
    final command = InventorySubmissionCommand(
      request: InventorySubmissionRequest(
        operationId: operationId,
        shelfId: shelves.first.id,
        lines: [
          InventorySubmissionLine(
            productId: products.first.id,
            expectedVersion: products.first.expectedVersion,
            quantity: 1,
          ),
        ],
      ),
      userId: 'mock-user',
      workflowId: 'inventory',
      actionId: 'confirm',
      configurationVersion: 'mock-1',
      actionContractVersion: 'inventory-submission-v2',
      idempotencyKey: '20000000-0000-4000-8000-000000000001',
      retryPolicyId: 'standard',
      createdAt: DateTime.utc(2026, 7, 20),
    );
    final receipt = await service.submit(command);
    final replayedReceipt = await service.submit(command);
    if (receipt.submissionId.isEmpty || replayedReceipt.submissionId != receipt.submissionId) {
      throw StateError('Generated inventory submission adapter did not complete an idempotent async replay.');
    }
  } finally {
    client.dio.close(force: true);
  }
}

Future<void> _waitUntilListening(Process process) async {
  final deadline = DateTime.now().add(const Duration(seconds: 30));
  while (DateTime.now().isBefore(deadline)) {
    final exitCode = await _completedExitCode(process);
    if (exitCode != null) throw StateError('Mock API exited before listening with code $exitCode');
    try {
      final socket = await Socket.connect(_host, _port, timeout: const Duration(milliseconds: 200));
      await socket.close();
      return;
    } on SocketException {
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
  }
  throw TimeoutException('Mock API did not listen on $_host:$_port');
}

Future<int?> _completedExitCode(Process process) async {
  try {
    return await process.exitCode.timeout(Duration.zero);
  } on TimeoutException {
    return null;
  }
}

extension on ApiPerformanceProbeResult {
  String get observableSummary =>
      'items=$itemCount bytes=$responseBodyBytes totalUs=${total.inMicroseconds} '
      'httpUs=${httpTotal.inMicroseconds} waitUs=${asynchronousWaitApproximation.inMicroseconds} '
      'decodeUs=${responseTransform.inMicroseconds} modelUs=${generatedModelConversionApproximation.inMicroseconds}';
}
