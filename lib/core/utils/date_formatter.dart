import 'package:intl/intl.dart';
/*
Contoh:

DateFormatter.fullDate(
  DateTime.now(),
)

Output:

06 Juni 2026
*/
abstract final class DateFormatter {
  DateFormatter._();

  static String format(DateTime date) {
    return DateFormat('dd MMM yyyy', 'id').format(date);
  }

  static String fullDate(DateTime date) {
    return DateFormat('dd MMMM yyyy', 'id').format(date);
  }

  static String time(DateTime date) {
    return DateFormat('HH:mm').format(date);
  }

  static String dateTime(DateTime date) {
    return DateFormat('dd MMM yyyy HH:mm', 'id').format(date);
  }
}
