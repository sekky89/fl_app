// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_reservation_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StockReservationPage _$StockReservationPageFromJson(Map<String, dynamic> json) => _StockReservationPage(
  items: (json['items'] as List<dynamic>).map((e) => StockReservation.fromJson(e as Map<String, dynamic>)).toList(),
  nextAfterId: (json['nextAfterId'] as num?)?.toInt(),
);

Map<String, dynamic> _$StockReservationPageToJson(_StockReservationPage instance) => <String, dynamic>{
  'items': instance.items,
  'nextAfterId': instance.nextAfterId,
};
