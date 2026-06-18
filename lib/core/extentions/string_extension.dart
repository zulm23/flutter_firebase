/*
Contoh penggunaan
Capitalize
'flutter'.capitalize

Output:

Flutter
Title case
'muhammad rizki'.titleCase

Output:

Muhammad Rizki
*/
extension StringExtension on String {
  /// Capitalize
  String get capitalize {
    if (isEmpty) {
      return this;
    }

    return this[0].toUpperCase() + substring(1);
  }

  /// Title Case
  String get titleCase {
    return split(' ').map((word) => word.capitalize).join(' ');
  }

  /// Email validation
  bool get isEmail {
    return RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(this);
  }

  /// Phone validation Indonesia
  bool get isPhoneNumber {
    return RegExp(r'^(\+62|62|0)8[1-9][0-9]{6,10}$').hasMatch(this);
  }

  /// Number only
  bool get isNumeric {
    return double.tryParse(this) != null;
  }

  /// Remove all space
  String get removeSpace {
    return replaceAll(' ', '');
  }

  /// Reverse string
  String get reversed {
    return split('').reversed.join();
  }

  /// Hide email
  String get hideEmail {
    final parts = split('@');

    if (parts.length != 2) {
      return this;
    }

    final name = parts[0];

    if (name.length <= 2) {
      return this;
    }

    return '${name.substring(0, 2)}****@${parts[1]}';
  }

  /// Initial name
  String get initials {
    final names = trim().split(' ');

    if (names.isEmpty) {
      return '';
    }

    if (names.length == 1) {
      return names.first[0].toUpperCase();
    }

    return names.take(2).map((e) => e[0].toUpperCase()).join();
  }
}
