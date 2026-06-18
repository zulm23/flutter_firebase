/*
Formatting tanggal reusable.

Install dulu:

dependencies:
  intl:

Contoh penggunaan
Format tanggal
DateTime.now().dMMMy

Output:

06 Jun 2026
Full tanggal Indonesia
DateTime.now().fullDate

Output:

06 Juni 2026

*/
import 'package:intl/intl.dart';

extension DateTimeExtension on DateTime {
  /// 06/06/2026
  String get dmy {
    return DateFormat('dd/MM/yyyy').format(this);
  }

  /// 06 Jun 2026
  String get dMMMy {
    return DateFormat('dd MMM yyyy', 'id').format(this);
  }

  /// 06 Juni 2026
  String get fullDate {
    return DateFormat('dd MMMM yyyy', 'id').format(this);
  }

  /// 06 Juni 2026 10:20
  String get fullDateTime {
    return DateFormat('dd MMM yyyy HH:mm', 'id').format(this);
  }

  /// Jam
  String get hm {
    return DateFormat('HH:mm').format(this);
  }

  /// Apakah hari ini
  bool get isToday {
    final now = DateTime.now();

    return year == now.year && month == now.month && day == now.day;
  }

  /// Apakah kemarin
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));

    return year == yesterday.year &&
        month == yesterday.month &&
        day == yesterday.day;
  }

  /// Umur hari
  int get daysAgo {
    return DateTime.now().difference(this).inDays;
  }

  /// Greeting
  String get greeting {
    final hour = this.hour;

    if (hour < 12) {
      return 'Pagi';
    }

    if (hour < 15) {
      return 'Siang';
    }

    if (hour < 18) {
      return 'Sore';
    }

    return 'Malam';
  }
}
