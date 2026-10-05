// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_count.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InventoryCount _$InventoryCountFromJson(Map<String, dynamic> json) =>
    _InventoryCount(
      countId: json['countId'] as String,
      warehouseId: json['warehouseId'] as String,
      scopeLocationId: json['scopeLocationId'] as String?,
      state: InventoryCountState.fromJson(json['state'] as String),
      openedAt: DateTime.parse(json['openedAt'] as String),
      lines: (json['lines'] as List<dynamic>)
          .map((e) => InventoryCountLine.fromJson(e as Map<String, dynamic>))
          .toList(),
      approvedAt: json['approvedAt'] == null
          ? null
          : DateTime.parse(json['approvedAt'] as String),
    );

Map<String, dynamic> _$InventoryCountToJson(_InventoryCount instance) =>
    <String, dynamic>{
      'countId': instance.countId,
      'warehouseId': instance.warehouseId,
      'scopeLocationId': instance.scopeLocationId,
      'state': _$InventoryCountStateEnumMap[instance.state]!,
      'openedAt': instance.openedAt.toIso8601String(),
      'lines': instance.lines,
      'approvedAt': instance.approvedAt?.toIso8601String(),
    };

const _$InventoryCountStateEnumMap = {
  InventoryCountState.open: 'open',
  InventoryCountState.approved: 'approved',
  InventoryCountState.$unknown: r'$unknown',
};
