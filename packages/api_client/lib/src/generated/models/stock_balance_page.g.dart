// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_balance_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StockBalancePage _$StockBalancePageFromJson(Map<String, dynamic> json) => _StockBalancePage(
  items: (json['items'] as List<dynamic>).map((e) => StockBalance.fromJson(e as Map<String, dynamic>)).toList(),
  nextAfterId: (json['nextAfterId'] as num?)?.toInt(),
);

Map<String, dynamic> _$StockBalancePageToJson(_StockBalancePage instance) => <String, dynamic>{
  'items': instance.items,
  'nextAfterId': instance.nextAfterId,
};
