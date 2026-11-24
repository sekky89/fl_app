// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_reservation_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StockReservationPage _$StockReservationPageFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['items', 'nextAfterId'],
    requiredKeys: const ['items', 'nextAfterId'],
    disallowNullValues: const ['items'],
  );
  return StockReservationPage(
    items: (json['items'] as List<dynamic>).map((e) => StockReservation.fromJson(e as Map<String, dynamic>)).toList(),
    nextAfterId: StockReservationPage._read_nextAfterId(json['nextAfterId']),
  );
}

Map<String, dynamic> _$StockReservationPageToJson(StockReservationPage instance) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'nextAfterId': StockReservationPage._write_nextAfterId(instance.nextAfterId),
};
