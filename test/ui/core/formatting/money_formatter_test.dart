import 'package:fl_app/domain/money/money.dart';
import 'package:fl_app/ui/core/formatting/money_formatter.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const formatter = MoneyFormatter();

  test('formats JPY for both supported locales without fractional digits', () {
    const amount = Money.jpy(1234567);

    expect(formatter.format(amount, const Locale('ja', 'JP')), '¥1,234,567');
    expect(formatter.format(amount, const Locale('en', 'US')), '¥1,234,567');
  });

  test('formats negative JPY without introducing fractional digits', () {
    expect(formatter.format(const Money.jpy(-1234), const Locale('ja', 'JP')), '-¥1,234');
  });

  test('preserves the largest exactly representable Web integer while formatting', () {
    expect(formatter.format(const Money.jpy(9007199254740991), const Locale('en', 'US')), '¥9,007,199,254,740,991');
  });
}
