// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'warehouse_work.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WarehouseWork _$WarehouseWorkFromJson(Map<String, dynamic> json) =>
    _WarehouseWork(
      workId: json['workId'] as String,
      type: WarehouseWorkType.fromJson(json['type'] as String),
      status: WarehouseWorkStatus.fromJson(json['status'] as String),
      lines: (json['lines'] as List<dynamic>)
          .map((e) => WarehouseWorkLine.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$WarehouseWorkToJson(_WarehouseWork instance) =>
    <String, dynamic>{
      'workId': instance.workId,
      'type': _$WarehouseWorkTypeEnumMap[instance.type]!,
      'status': _$WarehouseWorkStatusEnumMap[instance.status]!,
      'lines': instance.lines,
    };

const _$WarehouseWorkTypeEnumMap = {
  WarehouseWorkType.receipt: 'receipt',
  WarehouseWorkType.shipment: 'shipment',
  WarehouseWorkType.transfer: 'transfer',
  WarehouseWorkType.$unknown: r'$unknown',
};

const _$WarehouseWorkStatusEnumMap = {
  WarehouseWorkStatus.draft: 'draft',
  WarehouseWorkStatus.released: 'released',
  WarehouseWorkStatus.completed: 'completed',
  WarehouseWorkStatus.$unknown: r'$unknown',
};
