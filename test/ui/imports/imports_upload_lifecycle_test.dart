import 'dart:async';
import 'dart:typed_data';
import 'package:fl_app/app/composition/imports/imports_providers.dart';
import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/domain/core/operation_cancellation.dart';
import 'package:fl_app/domain/imports/imports_repository.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/imports/screens/settings/csv_setting_draft.dart';
import 'package:fl_app/ui/imports/screens/settings/imports_settings_view_model.dart';
import 'package:fl_app/ui/imports/screens/upload/imports_upload_view_model.dart';
import 'package:fl_app/ui/imports/stores/upload/imports_upload_store.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final input in ['0', '1', '-1', '1.5', 'invalid']) {
    test('setting model validates column input $input without I/O', () {
      final state = const ImportsSettingsViewState(partnerId: 1, officeId: 2)
          .withSetting(_setting)
          .copyWith(
            mappingDrafts: [
              CsvTypeDraft(
                voucherType: 'receipt',
                columns: [CsvColumnDraft(field: LogisticsCsvField.looseQuantity, rawNumber: input)],
              ),
            ],
          );
      final definition = state.toDefinition();
      if (input == '1') {
        expect(definition?.mappings.single.columns.single.number, 1);
        expect(definition?.orgId, 1);
        expect(definition?.officeId, 2);
      } else {
        expect(definition, isNull);
      }
    });
  }

  test('saved setting loads from route scope without the settings screen', () async {
    final repository = _Repository();
    final fake = _UploadAccess();
    final container = ProviderContainer(
      overrides: [
        importsRepositoryProvider.overrideWithValue(repository),
        importsUploadAccessProvider(1, 4, officeId: 2).overrideWith((ref) => fake),
      ],
    );
    addTearDown(container.dispose);
    final provider = importsUploadViewModelProvider(1, 4, officeId: 2);
    final subscription = container.listen(provider, (_, _) {});
    await container.pump();
    expect(repository.scopes, [(1, 2)]);
    expect(container.read(provider).setting?.id, 4);
    final vm = container.read(provider.notifier)..setCsv('value');
    await vm.importCsv();
    expect(fake.sent.single, (4, 'receipt', 'import.csv', 'value'));
    subscription.close();
    await container.pump();
    expect(fake.closed, isTrue);
  });

  test('changing upload content rejects a late result through the Interface', () async {
    final fake = _UploadAccess()..pending = Completer<LogisticsImportJob?>();
    final container = ProviderContainer(
      overrides: [
        importsRepositoryProvider.overrideWithValue(_Repository()),
        importsUploadAccessProvider(1, 4).overrideWith((ref) => fake),
      ],
    );
    addTearDown(container.dispose);
    final provider = importsUploadViewModelProvider(1, 4);
    container.listen(provider, (_, _) {});
    await container.pump();
    final vm = container.read(provider.notifier)..setCsv('A');
    final request = vm.importCsv();
    vm.setCsv('B');
    fake.pending!.complete(const LogisticsImportJob(id: 1, state: 'completed'));
    await request;
    expect(container.read(provider).csvText, 'B');
    expect(container.read(provider).notice, isNull);
    expect(container.read(provider).busy, isFalse);
    expect(fake.ends, 1);
  });

  test('same upload attempt retries IDs; abandoning A-B-A starts a new attempt', () async {
    final repository = _Repository()..failUpload = true;
    var key = 0;
    final container = ProviderContainer(
      overrides: [
        importsRepositoryProvider.overrideWithValue(repository),
        logisticsOperationIdFactoryProvider.overrideWithValue(() => '${key++}'),
      ],
    );
    addTearDown(container.dispose);
    container.listen(importsUploadAccessProvider(1, 4), (_, _) {});
    final upload = container.read(importsUploadAccessProvider(1, 4))..begin();
    Future<LogisticsImportJob?> send(String content) => upload.upload(
      _setting,
      'receipt',
      'file.csv',
      Uint8List.fromList(content.codeUnits),
      LogisticsCsvEncoding.utf8,
    );
    await expectLater(send('A'), throwsA(isA<LogisticsFailure>()));
    await expectLater(send('A'), throwsA(isA<LogisticsFailure>()));
    expect(repository.keys[0], repository.keys[1]);
    upload
      ..end()
      ..begin();
    await expectLater(send('B'), throwsA(isA<LogisticsFailure>()));
    upload
      ..end()
      ..begin();
    await expectLater(send('A'), throwsA(isA<LogisticsFailure>()));
    expect(repository.keys[2], isNot(repository.keys[0]));
    expect(repository.keys[3], isNot(repository.keys[0]));
  });

  test('upload snapshot survives byte mutation and rejects a changed unknown attempt', () async {
    final repository = _Repository()..failUpload = true;
    final container = ProviderContainer(overrides: [importsRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
    container.listen(importsUploadAccessProvider(1, 4), (_, _) {});
    final upload = container.read(importsUploadAccessProvider(1, 4))..begin();
    final bytes = Uint8List.fromList('A'.codeUnits);
    await expectLater(
      upload.upload(_setting, 'receipt', 'a.csv', bytes, LogisticsCsvEncoding.utf8),
      throwsA(isA<LogisticsFailure>()),
    );
    bytes[0] = 'B'.codeUnitAt(0);
    await expectLater(
      upload.upload(_setting, 'receipt', 'a.csv', bytes, LogisticsCsvEncoding.utf8),
      throwsA(isA<LogisticsFailure>().having((failure) => failure.code, 'code', 'request.in_progress')),
    );
    await expectLater(upload.retry(), throwsA(isA<LogisticsFailure>()));
    expect(repository.uploadedBytes, ['A', 'A']);
    expect(repository.keys[0], repository.keys[1]);
  });

  test('edited draft cannot replace unknown upload; explicit retry sends the original body', () async {
    final repository = _Repository()..failUpload = true;
    var key = 0;
    final container = ProviderContainer(
      overrides: [
        importsRepositoryProvider.overrideWithValue(repository),
        logisticsOperationIdFactoryProvider.overrideWithValue(() => '${key++}'),
      ],
    );
    addTearDown(container.dispose);
    final provider = importsUploadViewModelProvider(1, 4);
    container.listen(provider, (_, _) {});
    await container.pump();
    final vm = container.read(provider.notifier)..setCsv('A');
    await vm.importCsv();
    expect(container.read(provider).hasPendingUpload, isTrue);
    vm.setCsv('B');
    await vm.importCsv();
    expect(container.read(provider).error, 'request.in_progress');
    expect(repository.uploadedBytes, ['A']);
    repository.failUpload = false;
    await vm.retryPending();
    expect(repository.uploadedBytes, ['A', 'A']);
    expect(repository.keys[0], repository.keys[1]);
    expect(container.read(provider).csvText, 'B');
    expect(container.read(provider).hasPendingUpload, isFalse);
    await vm.importCsv();
    expect(repository.uploadedBytes.last, 'B');
    expect(repository.keys.last, isNot(repository.keys.first));
  });

  test('changing upload route target cannot cancel replacement work', () async {
    final repository = _Repository()
      ..availableSettings = [_setting, _setting.copyWith(id: 5)]
      ..uploadResponses[4] = Completer<LogisticsImportJob>()
      ..uploadResponses[5] = Completer<LogisticsImportJob>();
    final container = ProviderContainer(overrides: [importsRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
    final firstProvider = importsUploadViewModelProvider(1, 4);
    final first = container.listen(firstProvider, (_, _) {});
    await container.pump();
    final firstVm = container.read(firstProvider.notifier)..setCsv('A');
    final oldRequest = firstVm.importCsv();
    final replacement = importsUploadViewModelProvider(1, 5);
    container.listen(replacement, (_, _) {});
    await container.pump();
    final secondVm = container.read(replacement.notifier)..setCsv('B');
    final newRequest = secondVm.importCsv();
    first.close();
    await container.pump();
    expect(repository.cancellations[4]?.isCancelled, isTrue);
    expect(repository.cancellations[5]?.isCancelled, isFalse);
    repository.uploadResponses[5]!.complete(const LogisticsImportJob(id: 5, state: 'uploaded'));
    await newRequest;
    repository.uploadResponses[4]!.complete(const LogisticsImportJob(id: 4, state: 'uploaded'));
    await oldRequest;
    expect(container.read(replacement).importJob?.id, 5);
  });

  test('settings save validates draft and refreshes only its scoped list', () async {
    final repository = _Repository();
    final container = ProviderContainer(overrides: [importsRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
    final provider = importsSettingsViewModelProvider(1, officeId: 2);
    container.listen(provider, (_, _) {});
    await container.pump();
    final vm = container.read(provider.notifier);
    await vm.saveSetting();
    expect(repository.saved, isEmpty);
    expect(container.read(provider).error, 'invalid_input');
    vm
      ..editSetting(_setting)
      ..setSettingName('Updated');
    await vm.saveSetting();
    expect(repository.saved.single.name, 'Updated');
    expect(container.read(provider).setting?.version, 2);
    expect(container.read(provider).busy, isFalse);
    expect(repository.scopes, everyElement((1, 2)));
  });
  test('settings retry keeps the saved definition after draft editing and list reload', () async {
    final repository = _Repository()..failSave = true;
    var key = 0;
    final container = ProviderContainer(
      overrides: [
        importsRepositoryProvider.overrideWithValue(repository),
        logisticsOperationIdFactoryProvider.overrideWithValue(() => '${key++}'),
      ],
    );
    addTearDown(container.dispose);
    final provider = importsSettingsViewModelProvider(1, officeId: 2);
    container.listen(provider, (_, _) {});
    await container.pump();
    final vm = container.read(provider.notifier)
      ..editSetting(_setting)
      ..setSettingName('Original request');
    await vm.saveSetting();
    vm.setSettingName('New draft');
    repository.availableSettings = [_setting.copyWith(version: 2)];
    await vm.loadSettings();
    expect(container.read(provider).hasPendingUpdate, isTrue);
    repository.failSave = false;
    await vm.retryPending();
    expect(repository.saved.map((setting) => setting.name), ['Original request', 'Original request']);
    expect(repository.saveKeys, ['0', '0']);
    expect(container.read(provider).settingName, 'New draft');
    expect(container.read(provider).setting?.version, 2);
    expect(container.read(provider).notice, 'saved');
    expect(container.read(provider).hasPendingUpdate, isFalse);
  });
}

const _setting = LogisticsCsvSetting(
  id: 4,
  orgId: 1,
  officeId: 2,
  code: 'sample',
  name: 'Sample',
  skipRecords: 0,
  mappings: [
    LogisticsCsvMapping(
      voucherType: 'receipt',
      columns: [LogisticsCsvColumn(number: 1, field: 'detail.looseQuantity')],
    ),
  ],
);

class _Repository implements ImportsRepository {
  final scopes = <(int, int?)>[];
  final saved = <LogisticsCsvSetting>[];
  final saveKeys = <String>[];
  bool failSave = false;
  final keys = <(String, String)>[];
  bool failUpload = false;
  List<LogisticsCsvSetting> availableSettings = [_setting];
  final uploadedBytes = <String>[];
  final uploadResponses = <int, Completer<LogisticsImportJob>>{};
  final cancellations = <int, OperationCancellation?>{};
  @override
  Future<List<LogisticsCsvSetting>> csvSettings(int orgId, int? officeId) async {
    scopes.add((orgId, officeId));
    return availableSettings;
  }

  @override
  Future<LogisticsCsvSetting> saveCsvSetting(LogisticsCsvSetting setting, String operationKey) async {
    saved.add(setting);
    saveKeys.add(operationKey);
    if (failSave) throw const LogisticsFailure('unavailable');
    return setting.copyWith(version: 2);
  }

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
    uploadedBytes.add(String.fromCharCodes(bytes));
    cancellations[setting.id!] = cancellation;
    if (uploadResponses[setting.id] case final pending?) return await pending.future;
    if (failUpload) throw const LogisticsFailure('request.in_progress');
    return const LogisticsImportJob(id: 1, state: 'uploaded');
  }

  @override
  Never noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('Unexpected test dependency call: ${invocation.memberName}');
}

class _UploadAccess implements ImportsUploadAccess {
  final sent = <(int?, String, String, String)>[];
  Completer<LogisticsImportJob?>? pending;
  int ends = 0;
  bool closed = false;
  @override
  ImportsUploadState get snapshot => const ImportsUploadState();
  @override
  bool get hasPendingUpdate => sent.isNotEmpty && pending != null && !pending!.isCompleted;
  @override
  Future<LogisticsImportJob?> retry() async => await pending?.future;
  @override
  void begin() {}
  @override
  void end() {
    ends++;
  }

  @override
  void close() {
    closed = true;
  }

  @override
  Future<void> refresh() async {}
  @override
  Future<LogisticsImportJob?> upload(
    LogisticsCsvSetting setting,
    String voucherType,
    String fileName,
    Uint8List bytes,
    LogisticsCsvEncoding encoding,
  ) async {
    sent.add((setting.id, voucherType, fileName, String.fromCharCodes(bytes)));
    return await (pending?.future ?? Future.syncValue(const LogisticsImportJob(id: 1, state: 'uploaded')));
  }
}
