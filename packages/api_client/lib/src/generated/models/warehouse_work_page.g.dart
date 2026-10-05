// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'warehouse_work_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WarehouseWorkPage _$WarehouseWorkPageFromJson(Map<String, dynamic> json) =>
    _WarehouseWorkPage(
      items: (json['items'] as List<dynamic>)
          .map((e) => WarehouseWork.fromJson(e as Map<String, dynamic>))
          .toList(),
      hasMore: json['hasMore'] as bool,
      nextCursor: json['nextCursor'] as String?,
    );

Map<String, dynamic> _$WarehouseWorkPageToJson(_WarehouseWorkPage instance) =>
    <String, dynamic>{
      'items': instance.items,
      'hasMore': instance.hasMore,
      'nextCursor': instance.nextCursor,
    };
