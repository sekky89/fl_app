// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Transaction _$TransactionFromJson(Map<String, dynamic> json) =>
    _Transaction(voucherNumber: json['voucherNumber'] as String, id: (json['id'] as num).toInt());

Map<String, dynamic> _$TransactionToJson(_Transaction instance) => <String, dynamic>{
  'voucherNumber': instance.voucherNumber,
  'id': instance.id,
};
