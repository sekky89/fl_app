// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_balance_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StockBalancePage _$StockBalancePageFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['items', 'nextAfterId'],
    requiredKeys: const ['items', 'nextAfterId'],
    disallowNullValues: const ['items'],
  );
  return StockBalancePage(
    items: (json['items'] as List<dynamic>).map((e) => StockBalance.fromJson(e as Map<String, dynamic>)).toList(),
    nextAfterId: StockBalancePage._read_nextAfterId(json['nextAfterId']),
  );
}

Map<String, dynamic> _$StockBalancePageToJson(StockBalancePage instance) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'nextAfterId': StockBalancePage._write_nextAfterId(instance.nextAfterId),
};
