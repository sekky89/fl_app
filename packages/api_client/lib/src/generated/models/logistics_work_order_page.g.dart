// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_work_order_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LogisticsWorkOrderPage _$LogisticsWorkOrderPageFromJson(Map<String, dynamic> json) => _LogisticsWorkOrderPage(
  items: (json['items'] as List<dynamic>).map((e) => LogisticsWorkOrder.fromJson(e as Map<String, dynamic>)).toList(),
  nextAfterId: (json['nextAfterId'] as num?)?.toInt(),
);

Map<String, dynamic> _$LogisticsWorkOrderPageToJson(_LogisticsWorkOrderPage instance) => <String, dynamic>{
  'items': instance.items,
  'nextAfterId': instance.nextAfterId,
};
