import 'dart:io';

import 'package:clock/clock.dart';
import 'package:drift/native.dart';
import 'package:fl_app/data/outbox/outbox_database.dart';

enum OutboxDatabaseIntegrityFailure { corrupt, unavailable }

/// Indicates that the durable outbox could not be proven safe to use.
///
/// Callers must fail closed. In particular, they must not silently create a
/// replacement database because the damaged file can contain unsent updates.
final class OutboxDatabaseIntegrityException implements Exception {
  const OutboxDatabaseIntegrityException(this.failure);

  final OutboxDatabaseIntegrityFailure failure;

  @override
  String toString() => 'OutboxDatabaseIntegrityException($failure)';
}

/// Runs SQLite's full logical integrity check before an outbox is trusted.
Future<void> verifyOutboxDatabaseIntegrity(OutboxDatabase database) async {
  try {
    final rows = await database.customSelect('PRAGMA integrity_check').get();
    final messages = rows.expand((row) => row.data.values).map((value) => value.toString().toLowerCase()).toList();
    if (messages.length != 1 || messages.single != 'ok') {
      throw const OutboxDatabaseIntegrityException(OutboxDatabaseIntegrityFailure.corrupt);
    }
  } on OutboxDatabaseIntegrityException {
    rethrow;
  } on SqliteException catch (error, stackTrace) {
    final failure = switch (error.resultCode) {
      11 || 26 => OutboxDatabaseIntegrityFailure.corrupt,
      _ => OutboxDatabaseIntegrityFailure.unavailable,
    };
    Error.throwWithStackTrace(OutboxDatabaseIntegrityException(failure), stackTrace);
  } on Exception catch (_, stackTrace) {
    Error.throwWithStackTrace(
      const OutboxDatabaseIntegrityException(OutboxDatabaseIntegrityFailure.unavailable),
      stackTrace,
    );
  }
}

final class OutboxDatabaseQuarantine {
  const OutboxDatabaseQuarantine({required this.directory, required this.artifacts});

  final Directory directory;
  final List<File> artifacts;
}

/// Preserves a corrupt database and its SQLite sidecars before an explicit reset.
///
/// This operation is intentionally gated by [dataLossConfirmed]. Once it
/// succeeds, constructing the normal outbox database again creates a fresh
/// queue. The quarantined files are retained for support-led recovery and are
/// never replayed automatically.
Future<OutboxDatabaseQuarantine> quarantineOutboxDatabaseForReset({
  required File databaseFile,
  required Future<void> Function() closeDatabase,
  required bool dataLossConfirmed,
  Clock clock = const Clock(),
}) async {
  if (!dataLossConfirmed) {
    throw StateError('Reset requires confirmation that unsent updates can be lost');
  }

  await closeDatabase();
  final candidates = [databaseFile, File('${databaseFile.path}-wal'), File('${databaseFile.path}-shm')];
  final existing = <File>[];
  for (final candidate in candidates) {
    if (await candidate.exists()) existing.add(candidate);
  }
  if (existing.isEmpty) throw StateError('No outbox database artifacts were found');

  final databaseName = databaseFile.uri.pathSegments.last;
  final quarantineDirectory = Directory(
    '${databaseFile.parent.path}${Platform.pathSeparator}$databaseName.corrupt-'
    '${clock.now().toUtc().microsecondsSinceEpoch}',
  );
  await quarantineDirectory.create();

  final moved = <File>[];
  for (final artifact in existing) {
    final artifactName = artifact.uri.pathSegments.last;
    moved.add(await artifact.rename('${quarantineDirectory.path}${Platform.pathSeparator}$artifactName'));
  }
  return OutboxDatabaseQuarantine(directory: quarantineDirectory, artifacts: List.unmodifiable(moved));
}
