import 'dart:io';

import 'package:drift_flutter/drift_flutter.dart';
import 'package:fl_app/data/outbox/drift_outbox_repository.dart';
import 'package:fl_app/data/outbox/outbox_database.dart';
import 'package:fl_app/data/outbox/outbox_database_recovery.dart';
import 'package:fl_app/data/outbox/outbox_repository_handle.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

const _databaseName = 'fl_app_outbox';
const _configurationChannel = MethodChannel('fl_app/configuration');

Future<Directory> _outboxDatabaseDirectory() async {
  late final Directory directory;
  if (!Platform.isAndroid && !Platform.isIOS) {
    final support = await getApplicationSupportDirectory();
    directory = Directory('${support.path}${Platform.pathSeparator}outbox');
  } else {
    final path = await _configurationChannel.invokeMethod<String>('outboxDirectory');
    if (path == null || path.trim().isEmpty) {
      throw StateError('The platform did not provide a backup-excluded outbox directory');
    }
    directory = Directory(path);
  }
  await directory.create(recursive: true);
  return directory;
}

OutboxRepositoryHandle createOutboxRepositoryHandle() {
  final database = OutboxDatabase(
    driftDatabase(
      name: _databaseName,
      native: const DriftNativeOptions(databaseDirectory: _outboxDatabaseDirectory),
    ),
  );
  Future<void>? closeFuture;
  Future<void> closeDatabase() => closeFuture ??= database.close();
  return OutboxRepositoryHandle(
    repository: DriftOutboxRepository(database),
    dispose: closeDatabase,
    verifyIntegrity: () => verifyOutboxDatabaseIntegrity(database),
    resetCorruptStorage: ({required dataLossConfirmed}) async {
      final directory = await _outboxDatabaseDirectory();
      await quarantineOutboxDatabaseForReset(
        databaseFile: File('${directory.path}${Platform.pathSeparator}$_databaseName.sqlite'),
        closeDatabase: closeDatabase,
        dataLossConfirmed: dataLossConfirmed,
      );
    },
  );
}
