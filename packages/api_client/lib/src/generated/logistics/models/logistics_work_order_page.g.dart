// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_work_order_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LogisticsWorkOrderPage _$LogisticsWorkOrderPageFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['items', 'nextAfterId'],
    requiredKeys: const ['items', 'nextAfterId'],
    disallowNullValues: const ['items'],
  );
  return LogisticsWorkOrderPage(
    items: (json['items'] as List<dynamic>).map((e) => LogisticsWorkOrder.fromJson(e as Map<String, dynamic>)).toList(),
    nextAfterId: LogisticsWorkOrderPage._read_nextAfterId(json['nextAfterId']),
  );
}

Map<String, dynamic> _$LogisticsWorkOrderPageToJson(LogisticsWorkOrderPage instance) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'nextAfterId': LogisticsWorkOrderPage._write_nextAfterId(instance.nextAfterId),
};
