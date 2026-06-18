Struktur:

core/extensions/
├── context_extension.dart
├── string_extension.dart
└── datetime_extension.dart

Tujuan extension:

mengurangi boilerplate
code lebih clean
reusable
konsisten di seluruh project
1. context_extension.dart

Tujuan:

Supaya tidak bolak-balik menulis:

Theme.of(context)
MediaQuery.of(context)
Navigator.of(context)

Lokasi:

lib/core/extensions/context_extension.dart

Isi:

import 'package:flutter/material.dart';

extension ContextExtension
    on BuildContext {

  /// Theme
  ThemeData get theme =>
      Theme.of(this);

  TextTheme get textTheme =>
      theme.textTheme;

  ColorScheme get colorScheme =>
      theme.colorScheme;

  /// Screen Size
  Size get screenSize =>
      MediaQuery.sizeOf(this);

  double get width =>
      screenSize.width;

  double get height =>
      screenSize.height;

  /// Responsive
  bool get isMobile =>
      width < 600;

  bool get isTablet =>
      width >= 600 &&
      width < 1024;

  bool get isDesktop =>
      width >= 1024;

  /// Padding SafeArea
  EdgeInsets get viewPadding =>
      MediaQuery.paddingOf(this);

  /// Keyboard
  bool get keyboardVisible =>
      MediaQuery.viewInsetsOf(
        this,
      ).bottom >
      0;

  /// Navigation
  void pop<T extends Object?>(
      [T? result]) {
    Navigator.of(this)
        .pop(result);
  }

  Future<T?> push<T>(
    Widget page,
  ) {
    return Navigator.push<T>(
      this,
      MaterialPageRoute(
        builder: (_) => page,
      ),
    );
  }

  /// Snackbar
  void showSnackBar(
    String message,
  ) {

    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
        ),
      );
  }

  /// Unfocus keyboard
  void unfocus() {
    FocusScope.of(
      this,
    ).unfocus();
  }
}
Contoh penggunaan
Sebelum
Theme.of(context)
    .colorScheme
    .primary
Sesudah
context.colorScheme.primary
Responsive
if (context.isTablet) {
  return TabletPage();
}
Snackbar
context.showSnackBar(
  'Login berhasil',
);
Hide keyboard
context.unfocus();
2. string_extension.dart

Tujuan:

Manipulasi string reusable.

Lokasi:

lib/core/extensions/string_extension.dart

Isi:

extension StringExtension
    on String {

  /// Capitalize
  String get capitalize {

    if (isEmpty) {
      return this;
    }

    return this[0]
            .toUpperCase() +
        substring(1);
  }

  /// Title Case
  String get titleCase {

    return split(' ')
        .map(
          (word) =>
              word.capitalize,
        )
        .join(' ');
  }

  /// Email validation
  bool get isEmail {

    return RegExp(
      r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$',
    ).hasMatch(this);
  }

  /// Phone validation Indonesia
  bool get isPhoneNumber {

    return RegExp(
      r'^(\+62|62|0)8[1-9][0-9]{6,10}$',
    ).hasMatch(this);
  }

  /// Number only
  bool get isNumeric {
    return double.tryParse(
          this,
        ) !=
        null;
  }

  /// Remove all space
  String get removeSpace {
    return replaceAll(
      ' ',
      '',
    );
  }

  /// Reverse string
  String get reversed {
    return split('')
        .reversed
        .join();
  }

  /// Hide email
  String get hideEmail {

    final parts =
        split('@');

    if (parts.length != 2) {
      return this;
    }

    final name = parts[0];

    if (name.length <= 2) {
      return this;
    }

    return
        '${name.substring(0, 2)}****@${parts[1]}';
  }

  /// Initial name
  String get initials {

    final names =
        trim().split(' ');

    if (names.isEmpty) {
      return '';
    }

    if (names.length == 1) {
      return names.first[0]
          .toUpperCase();
    }

    return names
        .take(2)
        .map(
          (e) =>
              e[0]
                  .toUpperCase(),
        )
        .join();
  }
}
Contoh penggunaan
Capitalize
'flutter'.capitalize

Output:

Flutter
Title case
'muhammad rizki'.titleCase

Output:

Muhammad Rizki
Email validation
if(email.isEmail)
Phone validation
if(phone.isPhoneNumber)
Initial avatar
user.name.initials

Output:

MR
3. datetime_extension.dart

Tujuan:

Formatting tanggal reusable.

Install dulu:

dependencies:
  intl:

Lokasi:

lib/core/extensions/datetime_extension.dart

Isi:

import 'package:intl/intl.dart';

extension DateTimeExtension
    on DateTime {

  /// 06/06/2026
  String get dmy {
    return DateFormat(
      'dd/MM/yyyy',
    ).format(this);
  }

  /// 06 Jun 2026
  String get dMMMy {
    return DateFormat(
      'dd MMM yyyy',
      'id',
    ).format(this);
  }

  /// 06 Juni 2026
  String get fullDate {
    return DateFormat(
      'dd MMMM yyyy',
      'id',
    ).format(this);
  }

  /// 06 Juni 2026 10:20
  String get fullDateTime {
    return DateFormat(
      'dd MMM yyyy HH:mm',
      'id',
    ).format(this);
  }

  /// Jam
  String get hm {
    return DateFormat(
      'HH:mm',
    ).format(this);
  }

  /// Apakah hari ini
  bool get isToday {

    final now =
        DateTime.now();

    return year ==
            now.year &&
        month ==
            now.month &&
        day == now.day;
  }

  /// Apakah kemarin
  bool get isYesterday {

    final yesterday =
        DateTime.now()
            .subtract(
      const Duration(
        days: 1,
      ),
    );

    return year ==
            yesterday.year &&
        month ==
            yesterday.month &&
        day ==
            yesterday.day;
  }

  /// Umur hari
  int get daysAgo {

    return DateTime.now()
        .difference(this)
        .inDays;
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
Contoh penggunaan
Format tanggal
DateTime.now().dMMMy

Output:

06 Jun 2026
Full tanggal Indonesia
DateTime.now().fullDate

Output:

06 Juni 2026
Greeting
DateTime.now().greeting

Output:

Pagi
Struktur final
core/
└── extensions/
    ├── context_extension.dart
    ├── string_extension.dart
    └── datetime_extension.dart

Extension seperti ini sangat terasa manfaatnya ketika aplikasi sudah besar karena mengurangi repetitive code di ratusan widget/page.