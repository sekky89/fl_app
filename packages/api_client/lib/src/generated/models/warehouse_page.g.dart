// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'warehouse_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WarehousePage _$WarehousePageFromJson(Map<String, dynamic> json) =>
    _WarehousePage(
      items: (json['items'] as List<dynamic>)
          .map((e) => Warehouse.fromJson(e as Map<String, dynamic>))
          .toList(),
      hasMore: json['hasMore'] as bool,
      nextCursor: json['nextCursor'] as String?,
    );

Map<String, dynamic> _$WarehousePageToJson(_WarehousePage instance) =>
    <String, dynamic>{
      'items': instance.items,
      'hasMore': instance.hasMore,
      'nextCursor': instance.nextCursor,
    };
