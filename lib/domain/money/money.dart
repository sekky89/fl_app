/// ISO 4217 currency metadata owned by the domain boundary.
///
/// Only JPY is part of the initial product contract. Additional currencies
/// must define their minor-unit precision before they can be constructed.
final class Currency {
  const Currency._({required this.code, required this.minorUnitDigits});

  static const jpy = Currency._(code: 'JPY', minorUnitDigits: 0);

  final String code;
  final int minorUnitDigits;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Currency && code == other.code && minorUnitDigits == other.minorUnitDigits;

  @override
  int get hashCode => Object.hash(code, minorUnitDigits);
}

/// A monetary amount stored as an integer count of the currency's minor unit.
///
/// This type deliberately contains no implicit rounding or tax behavior.
/// Those rules remain undefined until a business contract specifies them.
final class Money {
  const Money._({required this.minorUnits, required this.currency});

  const Money.jpy(int yen) : this._(minorUnits: yen, currency: Currency.jpy);

  final int minorUnits;
  final Currency currency;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Money && minorUnits == other.minorUnits && currency == other.currency;

  @override
  int get hashCode => Object.hash(minorUnits, currency);

  @override
  String toString() => 'Money(minorUnits: $minorUnits, currency: ${currency.code})';
}
