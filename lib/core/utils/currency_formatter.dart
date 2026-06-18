import 'package:intl/intl.dart';

/*Contoh:

CurrencyFormatter.toIdr(
  1000000,
)

Output:

Rp 1.000.000
*/
abstract final class CurrencyFormatter {
  CurrencyFormatter._();

  static final _idrFormatter = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  static final _numberFormatter = NumberFormat.decimalPattern('id_ID');

  /// Rp 10.000
  static String toIdr(num value) {
    return _idrFormatter.format(value);
  }

  /// 10.000
  static String number(num value) {
    return _numberFormatter.format(value);
  }
}
