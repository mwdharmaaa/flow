part of 'currency_formatter.dart';

class CurrencyOption {
  final String code;
  final String symbol;
  final String name;
  final String locale;
  final int decimalDigits;
  final String thousandSeparator;

  const CurrencyOption({
    required this.code,
    required this.symbol,
    required this.name,
    required this.locale,
    this.decimalDigits = 2,
    this.thousandSeparator = ',',
  });
}
