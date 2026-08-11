// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outbox_database.dart';

// ignore_for_file: type=lint
class $OutboxEntriesTable extends OutboxEntries
    with TableInfo<$OutboxEntriesTable, OutboxEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OutboxEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _operationIdMeta = const VerificationMeta(
    'operationId',
  );
  @override
  late final GeneratedColumn<String> operationId = GeneratedColumn<String>(
    'operation_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _configVersionMeta = const VerificationMeta(
    'configVersion',
  );
  @override
  late final GeneratedColumn<String> configVersion = GeneratedColumn<String>(
    'config_version',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idempotencyKeyMeta = const VerificationMeta(
    'idempotencyKey',
  );
  @override
  late final GeneratedColumn<String> idempotencyKey = GeneratedColumn<String>(
    'idempotency_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _retryPolicyIdMeta = const VerificationMeta(
    'retryPolicyId',
  );
  @override
  late final GeneratedColumn<String> retryPolicyId = GeneratedColumn<String>(
    'retry_policy_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attemptsMeta = const VerificationMeta(
    'attempts',
  );
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
    'attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nextAttemptAtMeta = const VerificationMeta(
    'nextAttemptAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextAttemptAt =
      GeneratedColumn<DateTime>(
        'next_attempt_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _sendingStartedAtMeta = const VerificationMeta(
    'sendingStartedAt',
  );
  @override
  late final GeneratedColumn<DateTime> sendingStartedAt =
      GeneratedColumn<DateTime>(
        'sending_started_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _failureClassificationMeta =
      const VerificationMeta('failureClassification');
  @override
  late final GeneratedColumn<String> failureClassification =
      GeneratedColumn<String>(
        'failure_classification',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _failureCauseMeta = const VerificationMeta(
    'failureCause',
  );
  @override
  late final GeneratedColumn<String> failureCause = GeneratedColumn<String>(
    'failure_cause',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _failureCodeMeta = const VerificationMeta(
    'failureCode',
  );
  @override
  late final GeneratedColumn<String> failureCode = GeneratedColumn<String>(
    'failure_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    operationId,
    userId,
    type,
    payloadJson,
    configVersion,
    idempotencyKey,
    retryPolicyId,
    state,
    attempts,
    createdAt,
    nextAttemptAt,
    sendingStartedAt,
    failureClassification,
    failureCause,
    failureCode,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'outbox_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<OutboxEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('operation_id')) {
      context.handle(
        _operationIdMeta,
        operationId.isAcceptableOrUnknown(
          data['operation_id']!,
          _operationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_operationIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('config_version')) {
      context.handle(
        _configVersionMeta,
        configVersion.isAcceptableOrUnknown(
          data['config_version']!,
          _configVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_configVersionMeta);
    }
    if (data.containsKey('idempotency_key')) {
      context.handle(
        _idempotencyKeyMeta,
        idempotencyKey.isAcceptableOrUnknown(
          data['idempotency_key']!,
          _idempotencyKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_idempotencyKeyMeta);
    }
    if (data.containsKey('retry_policy_id')) {
      context.handle(
        _retryPolicyIdMeta,
        retryPolicyId.isAcceptableOrUnknown(
          data['retry_policy_id']!,
          _retryPolicyIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_retryPolicyIdMeta);
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    } else if (isInserting) {
      context.missing(_stateMeta);
    }
    if (data.containsKey('attempts')) {
      context.handle(
        _attemptsMeta,
        attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('next_attempt_at')) {
      context.handle(
        _nextAttemptAtMeta,
        nextAttemptAt.isAcceptableOrUnknown(
          data['next_attempt_at']!,
          _nextAttemptAtMeta,
        ),
      );
    }
    if (data.containsKey('sending_started_at')) {
      context.handle(
        _sendingStartedAtMeta,
        sendingStartedAt.isAcceptableOrUnknown(
          data['sending_started_at']!,
          _sendingStartedAtMeta,
        ),
      );
    }
    if (data.containsKey('failure_classification')) {
      context.handle(
        _failureClassificationMeta,
        failureClassification.isAcceptableOrUnknown(
          data['failure_classification']!,
          _failureClassificationMeta,
        ),
      );
    }
    if (data.containsKey('failure_cause')) {
      context.handle(
        _failureCauseMeta,
        failureCause.isAcceptableOrUnknown(
          data['failure_cause']!,
          _failureCauseMeta,
        ),
      );
    }
    if (data.containsKey('failure_code')) {
      context.handle(
        _failureCodeMeta,
        failureCode.isAcceptableOrUnknown(
          data['failure_code']!,
          _failureCodeMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {operationId};
  @override
  OutboxEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OutboxEntry(
      operationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      configVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}config_version'],
      )!,
      idempotencyKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}idempotency_key'],
      )!,
      retryPolicyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}retry_policy_id'],
      )!,
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
      attempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempts'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      nextAttemptAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_attempt_at'],
      ),
      sendingStartedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}sending_started_at'],
      ),
      failureClassification: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}failure_classification'],
      ),
      failureCause: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}failure_cause'],
      ),
      failureCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}failure_code'],
      ),
    );
  }

  @override
  $OutboxEntriesTable createAlias(String alias) {
    return $OutboxEntriesTable(attachedDatabase, alias);
  }
}

class OutboxEntry extends DataClass implements Insertable<OutboxEntry> {
  final String operationId;
  final String userId;
  final String type;
  final String payloadJson;
  final String configVersion;
  final String idempotencyKey;
  final String retryPolicyId;
  final String state;
  final int attempts;
  final DateTime createdAt;
  final DateTime? nextAttemptAt;
  final DateTime? sendingStartedAt;
  final String? failureClassification;
  final String? failureCause;
  final String? failureCode;
  const OutboxEntry({
    required this.operationId,
    required this.userId,
    required this.type,
    required this.payloadJson,
    required this.configVersion,
    required this.idempotencyKey,
    required this.retryPolicyId,
    required this.state,
    required this.attempts,
    required this.createdAt,
    this.nextAttemptAt,
    this.sendingStartedAt,
    this.failureClassification,
    this.failureCause,
    this.failureCode,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['operation_id'] = Variable<String>(operationId);
    map['user_id'] = Variable<String>(userId);
    map['type'] = Variable<String>(type);
    map['payload_json'] = Variable<String>(payloadJson);
    map['config_version'] = Variable<String>(configVersion);
    map['idempotency_key'] = Variable<String>(idempotencyKey);
    map['retry_policy_id'] = Variable<String>(retryPolicyId);
    map['state'] = Variable<String>(state);
    map['attempts'] = Variable<int>(attempts);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || nextAttemptAt != null) {
      map['next_attempt_at'] = Variable<DateTime>(nextAttemptAt);
    }
    if (!nullToAbsent || sendingStartedAt != null) {
      map['sending_started_at'] = Variable<DateTime>(sendingStartedAt);
    }
    if (!nullToAbsent || failureClassification != null) {
      map['failure_classification'] = Variable<String>(failureClassification);
    }
    if (!nullToAbsent || failureCause != null) {
      map['failure_cause'] = Variable<String>(failureCause);
    }
    if (!nullToAbsent || failureCode != null) {
      map['failure_code'] = Variable<String>(failureCode);
    }
    return map;
  }

  OutboxEntriesCompanion toCompanion(bool nullToAbsent) {
    return OutboxEntriesCompanion(
      operationId: Value(operationId),
      userId: Value(userId),
      type: Value(type),
      payloadJson: Value(payloadJson),
      configVersion: Value(configVersion),
      idempotencyKey: Value(idempotencyKey),
      retryPolicyId: Value(retryPolicyId),
      state: Value(state),
      attempts: Value(attempts),
      createdAt: Value(createdAt),
      nextAttemptAt: nextAttemptAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextAttemptAt),
      sendingStartedAt: sendingStartedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(sendingStartedAt),
      failureClassification: failureClassification == null && nullToAbsent
          ? const Value.absent()
          : Value(failureClassification),
      failureCause: failureCause == null && nullToAbsent
          ? const Value.absent()
          : Value(failureCause),
      failureCode: failureCode == null && nullToAbsent
          ? const Value.absent()
          : Value(failureCode),
    );
  }

  factory OutboxEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OutboxEntry(
      operationId: serializer.fromJson<String>(json['operationId']),
      userId: serializer.fromJson<String>(json['userId']),
      type: serializer.fromJson<String>(json['type']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      configVersion: serializer.fromJson<String>(json['configVersion']),
      idempotencyKey: serializer.fromJson<String>(json['idempotencyKey']),
      retryPolicyId: serializer.fromJson<String>(json['retryPolicyId']),
      state: serializer.fromJson<String>(json['state']),
      attempts: serializer.fromJson<int>(json['attempts']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      nextAttemptAt: serializer.fromJson<DateTime?>(json['nextAttemptAt']),
      sendingStartedAt: serializer.fromJson<DateTime?>(
        json['sendingStartedAt'],
      ),
      failureClassification: serializer.fromJson<String?>(
        json['failureClassification'],
      ),
      failureCause: serializer.fromJson<String?>(json['failureCause']),
      failureCode: serializer.fromJson<String?>(json['failureCode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'operationId': serializer.toJson<String>(operationId),
      'userId': serializer.toJson<String>(userId),
      'type': serializer.toJson<String>(type),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'configVersion': serializer.toJson<String>(configVersion),
      'idempotencyKey': serializer.toJson<String>(idempotencyKey),
      'retryPolicyId': serializer.toJson<String>(retryPolicyId),
      'state': serializer.toJson<String>(state),
      'attempts': serializer.toJson<int>(attempts),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'nextAttemptAt': serializer.toJson<DateTime?>(nextAttemptAt),
      'sendingStartedAt': serializer.toJson<DateTime?>(sendingStartedAt),
      'failureClassification': serializer.toJson<String?>(
        failureClassification,
      ),
      'failureCause': serializer.toJson<String?>(failureCause),
      'failureCode': serializer.toJson<String?>(failureCode),
    };
  }

  OutboxEntry copyWith({
    String? operationId,
    String? userId,
    String? type,
    String? payloadJson,
    String? configVersion,
    String? idempotencyKey,
    String? retryPolicyId,
    String? state,
    int? attempts,
    DateTime? createdAt,
    Value<DateTime?> nextAttemptAt = const Value.absent(),
    Value<DateTime?> sendingStartedAt = const Value.absent(),
    Value<String?> failureClassification = const Value.absent(),
    Value<String?> failureCause = const Value.absent(),
    Value<String?> failureCode = const Value.absent(),
  }) => OutboxEntry(
    operationId: operationId ?? this.operationId,
    userId: userId ?? this.userId,
    type: type ?? this.type,
    payloadJson: payloadJson ?? this.payloadJson,
    configVersion: configVersion ?? this.configVersion,
    idempotencyKey: idempotencyKey ?? this.idempotencyKey,
    retryPolicyId: retryPolicyId ?? this.retryPolicyId,
    state: state ?? this.state,
    attempts: attempts ?? this.attempts,
    createdAt: createdAt ?? this.createdAt,
    nextAttemptAt: nextAttemptAt.present
        ? nextAttemptAt.value
        : this.nextAttemptAt,
    sendingStartedAt: sendingStartedAt.present
        ? sendingStartedAt.value
        : this.sendingStartedAt,
    failureClassification: failureClassification.present
        ? failureClassification.value
        : this.failureClassification,
    failureCause: failureCause.present ? failureCause.value : this.failureCause,
    failureCode: failureCode.present ? failureCode.value : this.failureCode,
  );
  OutboxEntry copyWithCompanion(OutboxEntriesCompanion data) {
    return OutboxEntry(
      operationId: data.operationId.present
          ? data.operationId.value
          : this.operationId,
      userId: data.userId.present ? data.userId.value : this.userId,
      type: data.type.present ? data.type.value : this.type,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      configVersion: data.configVersion.present
          ? data.configVersion.value
          : this.configVersion,
      idempotencyKey: data.idempotencyKey.present
          ? data.idempotencyKey.value
          : this.idempotencyKey,
      retryPolicyId: data.retryPolicyId.present
          ? data.retryPolicyId.value
          : this.retryPolicyId,
      state: data.state.present ? data.state.value : this.state,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      nextAttemptAt: data.nextAttemptAt.present
          ? data.nextAttemptAt.value
          : this.nextAttemptAt,
      sendingStartedAt: data.sendingStartedAt.present
          ? data.sendingStartedAt.value
          : this.sendingStartedAt,
      failureClassification: data.failureClassification.present
          ? data.failureClassification.value
          : this.failureClassification,
      failureCause: data.failureCause.present
          ? data.failureCause.value
          : this.failureCause,
      failureCode: data.failureCode.present
          ? data.failureCode.value
          : this.failureCode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OutboxEntry(')
          ..write('operationId: $operationId, ')
          ..write('userId: $userId, ')
          ..write('type: $type, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('configVersion: $configVersion, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('retryPolicyId: $retryPolicyId, ')
          ..write('state: $state, ')
          ..write('attempts: $attempts, ')
          ..write('createdAt: $createdAt, ')
          ..write('nextAttemptAt: $nextAttemptAt, ')
          ..write('sendingStartedAt: $sendingStartedAt, ')
          ..write('failureClassification: $failureClassification, ')
          ..write('failureCause: $failureCause, ')
          ..write('failureCode: $failureCode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    operationId,
    userId,
    type,
    payloadJson,
    configVersion,
    idempotencyKey,
    retryPolicyId,
    state,
    attempts,
    createdAt,
    nextAttemptAt,
    sendingStartedAt,
    failureClassification,
    failureCause,
    failureCode,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OutboxEntry &&
          other.operationId == this.operationId &&
          other.userId == this.userId &&
          other.type == this.type &&
          other.payloadJson == this.payloadJson &&
          other.configVersion == this.configVersion &&
          other.idempotencyKey == this.idempotencyKey &&
          other.retryPolicyId == this.retryPolicyId &&
          other.state == this.state &&
          other.attempts == this.attempts &&
          other.createdAt == this.createdAt &&
          other.nextAttemptAt == this.nextAttemptAt &&
          other.sendingStartedAt == this.sendingStartedAt &&
          other.failureClassification == this.failureClassification &&
          other.failureCause == this.failureCause &&
          other.failureCode == this.failureCode);
}

class OutboxEntriesCompanion extends UpdateCompanion<OutboxEntry> {
  final Value<String> operationId;
  final Value<String> userId;
  final Value<String> type;
  final Value<String> payloadJson;
  final Value<String> configVersion;
  final Value<String> idempotencyKey;
  final Value<String> retryPolicyId;
  final Value<String> state;
  final Value<int> attempts;
  final Value<DateTime> createdAt;
  final Value<DateTime?> nextAttemptAt;
  final Value<DateTime?> sendingStartedAt;
  final Value<String?> failureClassification;
  final Value<String?> failureCause;
  final Value<String?> failureCode;
  final Value<int> rowid;
  const OutboxEntriesCompanion({
    this.operationId = const Value.absent(),
    this.userId = const Value.absent(),
    this.type = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.configVersion = const Value.absent(),
    this.idempotencyKey = const Value.absent(),
    this.retryPolicyId = const Value.absent(),
    this.state = const Value.absent(),
    this.attempts = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.nextAttemptAt = const Value.absent(),
    this.sendingStartedAt = const Value.absent(),
    this.failureClassification = const Value.absent(),
    this.failureCause = const Value.absent(),
    this.failureCode = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OutboxEntriesCompanion.insert({
    required String operationId,
    required String userId,
    required String type,
    required String payloadJson,
    required String configVersion,
    required String idempotencyKey,
    required String retryPolicyId,
    required String state,
    this.attempts = const Value.absent(),
    required DateTime createdAt,
    this.nextAttemptAt = const Value.absent(),
    this.sendingStartedAt = const Value.absent(),
    this.failureClassification = const Value.absent(),
    this.failureCause = const Value.absent(),
    this.failureCode = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : operationId = Value(operationId),
       userId = Value(userId),
       type = Value(type),
       payloadJson = Value(payloadJson),
       configVersion = Value(configVersion),
       idempotencyKey = Value(idempotencyKey),
       retryPolicyId = Value(retryPolicyId),
       state = Value(state),
       createdAt = Value(createdAt);
  static Insertable<OutboxEntry> custom({
    Expression<String>? operationId,
    Expression<String>? userId,
    Expression<String>? type,
    Expression<String>? payloadJson,
    Expression<String>? configVersion,
    Expression<String>? idempotencyKey,
    Expression<String>? retryPolicyId,
    Expression<String>? state,
    Expression<int>? attempts,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? nextAttemptAt,
    Expression<DateTime>? sendingStartedAt,
    Expression<String>? failureClassification,
    Expression<String>? failureCause,
    Expression<String>? failureCode,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (operationId != null) 'operation_id': operationId,
      if (userId != null) 'user_id': userId,
      if (type != null) 'type': type,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (configVersion != null) 'config_version': configVersion,
      if (idempotencyKey != null) 'idempotency_key': idempotencyKey,
      if (retryPolicyId != null) 'retry_policy_id': retryPolicyId,
      if (state != null) 'state': state,
      if (attempts != null) 'attempts': attempts,
      if (createdAt != null) 'created_at': createdAt,
      if (nextAttemptAt != null) 'next_attempt_at': nextAttemptAt,
      if (sendingStartedAt != null) 'sending_started_at': sendingStartedAt,
      if (failureClassification != null)
        'failure_classification': failureClassification,
      if (failureCause != null) 'failure_cause': failureCause,
      if (failureCode != null) 'failure_code': failureCode,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OutboxEntriesCompanion copyWith({
    Value<String>? operationId,
    Value<String>? userId,
    Value<String>? type,
    Value<String>? payloadJson,
    Value<String>? configVersion,
    Value<String>? idempotencyKey,
    Value<String>? retryPolicyId,
    Value<String>? state,
    Value<int>? attempts,
    Value<DateTime>? createdAt,
    Value<DateTime?>? nextAttemptAt,
    Value<DateTime?>? sendingStartedAt,
    Value<String?>? failureClassification,
    Value<String?>? failureCause,
    Value<String?>? failureCode,
    Value<int>? rowid,
  }) {
    return OutboxEntriesCompanion(
      operationId: operationId ?? this.operationId,
      userId: userId ?? this.userId,
      type: type ?? this.type,
      payloadJson: payloadJson ?? this.payloadJson,
      configVersion: configVersion ?? this.configVersion,
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      retryPolicyId: retryPolicyId ?? this.retryPolicyId,
      state: state ?? this.state,
      attempts: attempts ?? this.attempts,
      createdAt: createdAt ?? this.createdAt,
      nextAttemptAt: nextAttemptAt ?? this.nextAttemptAt,
      sendingStartedAt: sendingStartedAt ?? this.sendingStartedAt,
      failureClassification:
          failureClassification ?? this.failureClassification,
      failureCause: failureCause ?? this.failureCause,
      failureCode: failureCode ?? this.failureCode,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (operationId.present) {
      map['operation_id'] = Variable<String>(operationId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (configVersion.present) {
      map['config_version'] = Variable<String>(configVersion.value);
    }
    if (idempotencyKey.present) {
      map['idempotency_key'] = Variable<String>(idempotencyKey.value);
    }
    if (retryPolicyId.present) {
      map['retry_policy_id'] = Variable<String>(retryPolicyId.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (nextAttemptAt.present) {
      map['next_attempt_at'] = Variable<DateTime>(nextAttemptAt.value);
    }
    if (sendingStartedAt.present) {
      map['sending_started_at'] = Variable<DateTime>(sendingStartedAt.value);
    }
    if (failureClassification.present) {
      map['failure_classification'] = Variable<String>(
        failureClassification.value,
      );
    }
    if (failureCause.present) {
      map['failure_cause'] = Variable<String>(failureCause.value);
    }
    if (failureCode.present) {
      map['failure_code'] = Variable<String>(failureCode.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OutboxEntriesCompanion(')
          ..write('operationId: $operationId, ')
          ..write('userId: $userId, ')
          ..write('type: $type, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('configVersion: $configVersion, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('retryPolicyId: $retryPolicyId, ')
          ..write('state: $state, ')
          ..write('attempts: $attempts, ')
          ..write('createdAt: $createdAt, ')
          ..write('nextAttemptAt: $nextAttemptAt, ')
          ..write('sendingStartedAt: $sendingStartedAt, ')
          ..write('failureClassification: $failureClassification, ')
          ..write('failureCause: $failureCause, ')
          ..write('failureCode: $failureCode, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OutboxSyncStatusesTable extends OutboxSyncStatuses
    with TableInfo<$OutboxSyncStatusesTable, OutboxSyncStatuse> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OutboxSyncStatusesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastCompletedAtMeta = const VerificationMeta(
    'lastCompletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastCompletedAt =
      GeneratedColumn<DateTime>(
        'last_completed_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [userId, lastCompletedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'outbox_sync_statuses';
  @override
  VerificationContext validateIntegrity(
    Insertable<OutboxSyncStatuse> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('last_completed_at')) {
      context.handle(
        _lastCompletedAtMeta,
        lastCompletedAt.isAcceptableOrUnknown(
          data['last_completed_at']!,
          _lastCompletedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastCompletedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId};
  @override
  OutboxSyncStatuse map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OutboxSyncStatuse(
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      lastCompletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_completed_at'],
      )!,
    );
  }

  @override
  $OutboxSyncStatusesTable createAlias(String alias) {
    return $OutboxSyncStatusesTable(attachedDatabase, alias);
  }
}

class OutboxSyncStatuse extends DataClass
    implements Insertable<OutboxSyncStatuse> {
  final String userId;
  final DateTime lastCompletedAt;
  const OutboxSyncStatuse({
    required this.userId,
    required this.lastCompletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['last_completed_at'] = Variable<DateTime>(lastCompletedAt);
    return map;
  }

  OutboxSyncStatusesCompanion toCompanion(bool nullToAbsent) {
    return OutboxSyncStatusesCompanion(
      userId: Value(userId),
      lastCompletedAt: Value(lastCompletedAt),
    );
  }

  factory OutboxSyncStatuse.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OutboxSyncStatuse(
      userId: serializer.fromJson<String>(json['userId']),
      lastCompletedAt: serializer.fromJson<DateTime>(json['lastCompletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'lastCompletedAt': serializer.toJson<DateTime>(lastCompletedAt),
    };
  }

  OutboxSyncStatuse copyWith({String? userId, DateTime? lastCompletedAt}) =>
      OutboxSyncStatuse(
        userId: userId ?? this.userId,
        lastCompletedAt: lastCompletedAt ?? this.lastCompletedAt,
      );
  OutboxSyncStatuse copyWithCompanion(OutboxSyncStatusesCompanion data) {
    return OutboxSyncStatuse(
      userId: data.userId.present ? data.userId.value : this.userId,
      lastCompletedAt: data.lastCompletedAt.present
          ? data.lastCompletedAt.value
          : this.lastCompletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OutboxSyncStatuse(')
          ..write('userId: $userId, ')
          ..write('lastCompletedAt: $lastCompletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(userId, lastCompletedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OutboxSyncStatuse &&
          other.userId == this.userId &&
          other.lastCompletedAt == this.lastCompletedAt);
}

class OutboxSyncStatusesCompanion extends UpdateCompanion<OutboxSyncStatuse> {
  final Value<String> userId;
  final Value<DateTime> lastCompletedAt;
  final Value<int> rowid;
  const OutboxSyncStatusesCompanion({
    this.userId = const Value.absent(),
    this.lastCompletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OutboxSyncStatusesCompanion.insert({
    required String userId,
    required DateTime lastCompletedAt,
    this.rowid = const Value.absent(),
  }) : userId = Value(userId),
       lastCompletedAt = Value(lastCompletedAt);
  static Insertable<OutboxSyncStatuse> custom({
    Expression<String>? userId,
    Expression<DateTime>? lastCompletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (lastCompletedAt != null) 'last_completed_at': lastCompletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OutboxSyncStatusesCompanion copyWith({
    Value<String>? userId,
    Value<DateTime>? lastCompletedAt,
    Value<int>? rowid,
  }) {
    return OutboxSyncStatusesCompanion(
      userId: userId ?? this.userId,
      lastCompletedAt: lastCompletedAt ?? this.lastCompletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (lastCompletedAt.present) {
      map['last_completed_at'] = Variable<DateTime>(lastCompletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OutboxSyncStatusesCompanion(')
          ..write('userId: $userId, ')
          ..write('lastCompletedAt: $lastCompletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$OutboxDatabase extends GeneratedDatabase {
  _$OutboxDatabase(QueryExecutor e) : super(e);
  $OutboxDatabaseManager get managers => $OutboxDatabaseManager(this);
  late final $OutboxEntriesTable outboxEntries = $OutboxEntriesTable(this);
  late final $OutboxSyncStatusesTable outboxSyncStatuses =
      $OutboxSyncStatusesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    outboxEntries,
    outboxSyncStatuses,
  ];
}

typedef $$OutboxEntriesTableCreateCompanionBuilder =
    OutboxEntriesCompanion Function({
      required String operationId,
      required String userId,
      required String type,
      required String payloadJson,
      required String configVersion,
      required String idempotencyKey,
      required String retryPolicyId,
      required String state,
      Value<int> attempts,
      required DateTime createdAt,
      Value<DateTime?> nextAttemptAt,
      Value<DateTime?> sendingStartedAt,
      Value<String?> failureClassification,
      Value<String?> failureCause,
      Value<String?> failureCode,
      Value<int> rowid,
    });
typedef $$OutboxEntriesTableUpdateCompanionBuilder =
    OutboxEntriesCompanion Function({
      Value<String> operationId,
      Value<String> userId,
      Value<String> type,
      Value<String> payloadJson,
      Value<String> configVersion,
      Value<String> idempotencyKey,
      Value<String> retryPolicyId,
      Value<String> state,
      Value<int> attempts,
      Value<DateTime> createdAt,
      Value<DateTime?> nextAttemptAt,
      Value<DateTime?> sendingStartedAt,
      Value<String?> failureClassification,
      Value<String?> failureCause,
      Value<String?> failureCode,
      Value<int> rowid,
    });

class $$OutboxEntriesTableFilterComposer
    extends Composer<_$OutboxDatabase, $OutboxEntriesTable> {
  $$OutboxEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get operationId => $composableBuilder(
    column: $table.operationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get configVersion => $composableBuilder(
    column: $table.configVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get retryPolicyId => $composableBuilder(
    column: $table.retryPolicyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get sendingStartedAt => $composableBuilder(
    column: $table.sendingStartedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get failureClassification => $composableBuilder(
    column: $table.failureClassification,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get failureCause => $composableBuilder(
    column: $table.failureCause,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get failureCode => $composableBuilder(
    column: $table.failureCode,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OutboxEntriesTableOrderingComposer
    extends Composer<_$OutboxDatabase, $OutboxEntriesTable> {
  $$OutboxEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get operationId => $composableBuilder(
    column: $table.operationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get configVersion => $composableBuilder(
    column: $table.configVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get retryPolicyId => $composableBuilder(
    column: $table.retryPolicyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get sendingStartedAt => $composableBuilder(
    column: $table.sendingStartedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get failureClassification => $composableBuilder(
    column: $table.failureClassification,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get failureCause => $composableBuilder(
    column: $table.failureCause,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get failureCode => $composableBuilder(
    column: $table.failureCode,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OutboxEntriesTableAnnotationComposer
    extends Composer<_$OutboxDatabase, $OutboxEntriesTable> {
  $$OutboxEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get operationId => $composableBuilder(
    column: $table.operationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get configVersion => $composableBuilder(
    column: $table.configVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get retryPolicyId => $composableBuilder(
    column: $table.retryPolicyId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get sendingStartedAt => $composableBuilder(
    column: $table.sendingStartedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get failureClassification => $composableBuilder(
    column: $table.failureClassification,
    builder: (column) => column,
  );

  GeneratedColumn<String> get failureCause => $composableBuilder(
    column: $table.failureCause,
    builder: (column) => column,
  );

  GeneratedColumn<String> get failureCode => $composableBuilder(
    column: $table.failureCode,
    builder: (column) => column,
  );
}

class $$OutboxEntriesTableTableManager
    extends
        RootTableManager<
          _$OutboxDatabase,
          $OutboxEntriesTable,
          OutboxEntry,
          $$OutboxEntriesTableFilterComposer,
          $$OutboxEntriesTableOrderingComposer,
          $$OutboxEntriesTableAnnotationComposer,
          $$OutboxEntriesTableCreateCompanionBuilder,
          $$OutboxEntriesTableUpdateCompanionBuilder,
          (
            OutboxEntry,
            BaseReferences<_$OutboxDatabase, $OutboxEntriesTable, OutboxEntry>,
          ),
          OutboxEntry,
          PrefetchHooks Function()
        > {
  $$OutboxEntriesTableTableManager(
    _$OutboxDatabase db,
    $OutboxEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OutboxEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OutboxEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OutboxEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> operationId = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<String> configVersion = const Value.absent(),
                Value<String> idempotencyKey = const Value.absent(),
                Value<String> retryPolicyId = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> nextAttemptAt = const Value.absent(),
                Value<DateTime?> sendingStartedAt = const Value.absent(),
                Value<String?> failureClassification = const Value.absent(),
                Value<String?> failureCause = const Value.absent(),
                Value<String?> failureCode = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutboxEntriesCompanion(
                operationId: operationId,
                userId: userId,
                type: type,
                payloadJson: payloadJson,
                configVersion: configVersion,
                idempotencyKey: idempotencyKey,
                retryPolicyId: retryPolicyId,
                state: state,
                attempts: attempts,
                createdAt: createdAt,
                nextAttemptAt: nextAttemptAt,
                sendingStartedAt: sendingStartedAt,
                failureClassification: failureClassification,
                failureCause: failureCause,
                failureCode: failureCode,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String operationId,
                required String userId,
                required String type,
                required String payloadJson,
                required String configVersion,
                required String idempotencyKey,
                required String retryPolicyId,
                required String state,
                Value<int> attempts = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> nextAttemptAt = const Value.absent(),
                Value<DateTime?> sendingStartedAt = const Value.absent(),
                Value<String?> failureClassification = const Value.absent(),
                Value<String?> failureCause = const Value.absent(),
                Value<String?> failureCode = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutboxEntriesCompanion.insert(
                operationId: operationId,
                userId: userId,
                type: type,
                payloadJson: payloadJson,
                configVersion: configVersion,
                idempotencyKey: idempotencyKey,
                retryPolicyId: retryPolicyId,
                state: state,
                attempts: attempts,
                createdAt: createdAt,
                nextAttemptAt: nextAttemptAt,
                sendingStartedAt: sendingStartedAt,
                failureClassification: failureClassification,
                failureCause: failureCause,
                failureCode: failureCode,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OutboxEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$OutboxDatabase,
      $OutboxEntriesTable,
      OutboxEntry,
      $$OutboxEntriesTableFilterComposer,
      $$OutboxEntriesTableOrderingComposer,
      $$OutboxEntriesTableAnnotationComposer,
      $$OutboxEntriesTableCreateCompanionBuilder,
      $$OutboxEntriesTableUpdateCompanionBuilder,
      (
        OutboxEntry,
        BaseReferences<_$OutboxDatabase, $OutboxEntriesTable, OutboxEntry>,
      ),
      OutboxEntry,
      PrefetchHooks Function()
    >;
typedef $$OutboxSyncStatusesTableCreateCompanionBuilder =
    OutboxSyncStatusesCompanion Function({
      required String userId,
      required DateTime lastCompletedAt,
      Value<int> rowid,
    });
typedef $$OutboxSyncStatusesTableUpdateCompanionBuilder =
    OutboxSyncStatusesCompanion Function({
      Value<String> userId,
      Value<DateTime> lastCompletedAt,
      Value<int> rowid,
    });

class $$OutboxSyncStatusesTableFilterComposer
    extends Composer<_$OutboxDatabase, $OutboxSyncStatusesTable> {
  $$OutboxSyncStatusesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastCompletedAt => $composableBuilder(
    column: $table.lastCompletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OutboxSyncStatusesTableOrderingComposer
    extends Composer<_$OutboxDatabase, $OutboxSyncStatusesTable> {
  $$OutboxSyncStatusesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastCompletedAt => $composableBuilder(
    column: $table.lastCompletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OutboxSyncStatusesTableAnnotationComposer
    extends Composer<_$OutboxDatabase, $OutboxSyncStatusesTable> {
  $$OutboxSyncStatusesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<DateTime> get lastCompletedAt => $composableBuilder(
    column: $table.lastCompletedAt,
    builder: (column) => column,
  );
}

class $$OutboxSyncStatusesTableTableManager
    extends
        RootTableManager<
          _$OutboxDatabase,
          $OutboxSyncStatusesTable,
          OutboxSyncStatuse,
          $$OutboxSyncStatusesTableFilterComposer,
          $$OutboxSyncStatusesTableOrderingComposer,
          $$OutboxSyncStatusesTableAnnotationComposer,
          $$OutboxSyncStatusesTableCreateCompanionBuilder,
          $$OutboxSyncStatusesTableUpdateCompanionBuilder,
          (
            OutboxSyncStatuse,
            BaseReferences<
              _$OutboxDatabase,
              $OutboxSyncStatusesTable,
              OutboxSyncStatuse
            >,
          ),
          OutboxSyncStatuse,
          PrefetchHooks Function()
        > {
  $$OutboxSyncStatusesTableTableManager(
    _$OutboxDatabase db,
    $OutboxSyncStatusesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OutboxSyncStatusesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OutboxSyncStatusesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OutboxSyncStatusesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                Value<DateTime> lastCompletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutboxSyncStatusesCompanion(
                userId: userId,
                lastCompletedAt: lastCompletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String userId,
                required DateTime lastCompletedAt,
                Value<int> rowid = const Value.absent(),
              }) => OutboxSyncStatusesCompanion.insert(
                userId: userId,
                lastCompletedAt: lastCompletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OutboxSyncStatusesTableProcessedTableManager =
    ProcessedTableManager<
      _$OutboxDatabase,
      $OutboxSyncStatusesTable,
      OutboxSyncStatuse,
      $$OutboxSyncStatusesTableFilterComposer,
      $$OutboxSyncStatusesTableOrderingComposer,
      $$OutboxSyncStatusesTableAnnotationComposer,
      $$OutboxSyncStatusesTableCreateCompanionBuilder,
      $$OutboxSyncStatusesTableUpdateCompanionBuilder,
      (
        OutboxSyncStatuse,
        BaseReferences<
          _$OutboxDatabase,
          $OutboxSyncStatusesTable,
          OutboxSyncStatuse
        >,
      ),
      OutboxSyncStatuse,
      PrefetchHooks Function()
    >;

class $OutboxDatabaseManager {
  final _$OutboxDatabase _db;
  $OutboxDatabaseManager(this._db);
  $$OutboxEntriesTableTableManager get outboxEntries =>
      $$OutboxEntriesTableTableManager(_db, _db.outboxEntries);
  $$OutboxSyncStatusesTableTableManager get outboxSyncStatuses =>
      $$OutboxSyncStatusesTableTableManager(_db, _db.outboxSyncStatuses);
}
