import 'package:fl_app/domain/money/money.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('JPY keeps positive, negative, and large amounts as integer yen', () {
    const positive = Money.jpy(1234);
    const negative = Money.jpy(-50);
    const large = Money.jpy(9007199254740991);

    expect(positive.minorUnits, 1234);
    expect(negative.minorUnits, -50);
    expect(large.minorUnits, 9007199254740991);
    expect(positive.currency, Currency.jpy);
    expect(positive.currency.code, 'JPY');
    expect(positive.currency.minorUnitDigits, 0);
  });

  test('money equality includes both amount and currency metadata', () {
    expect(const Money.jpy(1000), const Money.jpy(1000));
    expect(const Money.jpy(1000), isNot(const Money.jpy(1001)));
    expect(const Money.jpy(1000).hashCode, const Money.jpy(1000).hashCode);
  });
}
