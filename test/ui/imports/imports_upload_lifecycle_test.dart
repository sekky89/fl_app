import 'dart:async';
import 'dart:typed_data';
import 'package:fl_app/app/composition/imports/imports_providers.dart';
import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/domain/core/operation_cancellation.dart';
import 'package:fl_app/domain/imports/imports_repository.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/imports/flow/imports_flow_data.dart';
import 'package:fl_app/ui/imports/flow/imports_flow_store.dart';
import 'package:fl_app/ui/imports/flow/imports_upload_store.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('failed unchanged upload reuses keys; abandoned A-B-A starts fresh', () async {
    final repository = _Repository();
    var nextKey = 0;
    final container = ProviderContainer(
      overrides: [
        importsRepositoryProvider.overrideWithValue(repository),
        logisticsOperationIdFactoryProvider.overrideWithValue(() => '${nextKey++}'),
      ],
    );
    addTearDown(container.dispose);
    container.listen(importsFlowStoreProvider, (_, _) {});
    final flow = container.read(importsFlowStoreProvider.notifier)
      ..editSetting(_setting)
      ..setCsv('A');
    await flow.importCsv();
    await flow.importCsv();
    expect(repository.keys[0], repository.keys[1]);
    flow.setCsv('B');
    await flow.importCsv();
    flow.setCsv('A');
    await flow.importCsv();
    expect(repository.keys[2], isNot(repository.keys[0]));
    expect(repository.keys[3], isNot(repository.keys[0]));
    expect(repository.cancellations[0]?.isCancelled, isTrue);
  });
  test('changing upload content cancels status and discards its late result', () async {
    final repository = _Repository()..fail = false;
    final container = ProviderContainer(overrides: [importsRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
    container.listen(importsFlowStoreProvider, (_, _) {});
    final flow = container.read(importsFlowStoreProvider.notifier)
      ..editSetting(_setting)
      ..setCsv('A');
    await flow.importCsv();
    final child = container.listen(importsUploadStoreProvider, (_, _) {});
    addTearDown(child.close);
    final pending = flow.refreshImport();
    flow.setCsv('B');
    expect(repository.statusCancellation?.isCancelled, isTrue);
    await flow.importCsv();
    expect(container.read(importsFlowDataProvider).importJob?.id, 2);
    repository.status.complete(const LogisticsImportJob(id: 1, state: 'completed'));
    await pending;
    expect(container.read(importsFlowDataProvider).importJob?.id, 2);
    expect(container.read(importsUploadStoreProvider).job?.id, 2);
    expect(container.read(importsFlowStoreProvider).csvText, 'B');
    expect(container.read(importsFlowStoreProvider).busy, isFalse);
    expect(repository.keys[1], isNot(repository.keys[0]));
  });

  test('saving setting after an upload completes save cleanup and list refresh', () async {
    final repository = _Repository()..fail = false;
    final container = ProviderContainer(overrides: [importsRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
    container.listen(importsFlowStoreProvider, (_, _) {});
    final flow = container.read(importsFlowStoreProvider.notifier)
      ..setPartner(1)
      ..editSetting(_setting)
      ..setCsv('A');
    await flow.importCsv();
    flow.setSettingName('Updated');
    await flow.saveSetting();
    final state = container.read(importsFlowStoreProvider);
    expect(state.setting?.version, 2);
    expect(state.settings.single.version, 2);
    expect(state.notice, 'saved');
    expect(state.busy, isFalse);
    expect(state.uploadActive, isFalse);
    expect(repository.cancellations.single?.isCancelled, isTrue);
  });
}

const _setting = LogisticsCsvSetting(
  id: 1,
  orgId: 1,
  code: 'one',
  name: 'One',
  skipRecords: 0,
  mappings: [
    LogisticsCsvMapping(
      voucherType: 'receiving',
      columns: [LogisticsCsvColumn(number: 1, field: 'detail.looseQuantity')],
    ),
  ],
);

class _Repository implements ImportsRepository {
  bool fail = true;
  final status = Completer<LogisticsImportJob>();
  OperationCancellation? statusCancellation;
  final keys = <(String, String)>[];
  final cancellations = <OperationCancellation?>[];
  @override
  Future<LogisticsImportJob> importCsv(
    LogisticsCsvSetting setting,
    String voucherType,
    String fileName,
    Uint8List bytes,
    String createKey,
    String uploadKey,
    LogisticsCsvEncoding encoding, {
    OperationCancellation? cancellation,
  }) async {
    keys.add((createKey, uploadKey));
    cancellations.add(cancellation);
    if (fail) throw const LogisticsFailure('network');
    return LogisticsImportJob(id: keys.length, state: 'uploaded');
  }

  @override
  Future<LogisticsImportJob> importStatus(int id, {OperationCancellation? cancellation}) {
    statusCancellation = cancellation;
    return status.future;
  }

  @override
  Future<LogisticsCsvSetting> saveCsvSetting(LogisticsCsvSetting setting, String operationKey) async =>
      setting.copyWith(version: 2);
  @override
  Future<List<LogisticsCsvSetting>> csvSettings(int orgId, int? officeId) async => [_setting.copyWith(version: 2)];
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
