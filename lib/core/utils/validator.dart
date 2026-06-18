/*
Contoh penggunaan di TextFormField
TextFormField(
  validator:
      Validator.email,
)

Password:

TextFormField(
  validator:
      Validator.password,
)

Custom:

TextFormField(
  validator: (value) =>
      Validator.required(
    value,
    fieldName: 'Nama',
  ),
)
*/
abstract final class Validator {
  Validator._();

  /// Required
  static String? required(String? value, {String fieldName = 'Field'}) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName wajib diisi';
    }

    return null;
  }

  /// Email
  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email wajib diisi';
    }

    const pattern = r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$';

    final regex = RegExp(pattern);

    if (!regex.hasMatch(value)) {
      return 'Format email tidak valid';
    }

    return null;
  }

  /// Password
  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password wajib diisi';
    }

    if (value.length < 8) {
      return 'Password minimal 8 karakter';
    }
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain at least one uppercase letter';
    }
    if (!value.contains(RegExp(r'[a-z]'))) {
      return 'Password must contain at least one lowercase letter';
    }
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Password must contain at least one digit';
    }
    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'Password must contain at least one special character';
    }

    return null;
  }

  /// Confirm Password
  static String? confirmPassword(String? value, String password) {
    if (value != password) {
      return 'Password tidak cocok';
    }

    return null;
  }

  /// Phone Indonesia
  static String? phone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Nomor HP wajib diisi';
    }

    final regex = RegExp(r'^(\+62|62|0)8[1-9][0-9]{6,10}$');

    if (!regex.hasMatch(value)) {
      return 'Nomor HP tidak valid';
    }

    return null;
  }

  /// Number only
  static String? number(String? value) {
    if (value == null || value.isEmpty) {
      return 'Field wajib diisi';
    }

    if (double.tryParse(value) == null) {
      return 'Harus berupa angka';
    }

    return null;
  }

  /// Min Length
  static String? minLength(String? value, int min) {
    if ((value?.length ?? 0) < min) {
      return 'Minimal $min karakter';
    }

    return null;
  }

  /// Max Length
  static String? maxLength(String? value, int max) {
    if ((value?.length ?? 0) > max) {
      return 'Maksimal $max karakter';
    }

    return null;
  }
}
