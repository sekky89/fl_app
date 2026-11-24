// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Transaction _$TransactionFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['voucherNumber', 'id'],
    requiredKeys: const ['voucherNumber', 'id'],
    disallowNullValues: const ['voucherNumber', 'id'],
  );
  return Transaction(voucherNumber: json['voucherNumber'] as String, id: Transaction._read_id(json['id']));
}

Map<String, dynamic> _$TransactionToJson(Transaction instance) => <String, dynamic>{
  'voucherNumber': instance.voucherNumber,
  'id': ?Transaction._write_id(instance.id),
};
