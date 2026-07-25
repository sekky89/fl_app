import 'package:fl_app/domain/money/money.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

/// Formats domain money values using the active UI locale.
///
/// Formatting stays outside the domain so a locale change can rebuild text
/// without changing or reloading the underlying amount.
final class MoneyFormatter {
  const MoneyFormatter();

  String format(Money money, Locale locale) => NumberFormat.simpleCurrency(
    locale: locale.toLanguageTag(),
    name: money.currency.code,
    decimalDigits: money.currency.minorUnitDigits,
  ).format(money.minorUnits);
}
