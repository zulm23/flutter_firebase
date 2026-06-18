Struktur:

core/utils/
├── logger.dart
├── validator.dart
└── debounce.dart

Tujuan:

logger.dart → debugging & logging terpusat
validator.dart → validasi reusable untuk form
debounce.dart → optimasi search/input realtime
1. logger.dart

Tujuan:
Supaya tidak pakai print() di production.

Rekomendasi gunakan package:

dependencies:
  logger:

Lokasi:

lib/core/utils/logger.dart

Isi:

import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

abstract final class AppLogger {
  AppLogger._();

  static final Logger _logger =
      Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 5,
      lineLength: 80,
      colors: true,
      printEmojis: true,
      dateTimeFormat:
          DateTimeFormat.onlyTime,
    ),
  );

  /// Debug
  static void debug(
    dynamic message,
  ) {

    if (kDebugMode) {
      _logger.d(message);
    }
  }

  /// Info
  static void info(
    dynamic message,
  ) {

    if (kDebugMode) {
      _logger.i(message);
    }
  }

  /// Warning
  static void warning(
    dynamic message,
  ) {

    if (kDebugMode) {
      _logger.w(message);
    }
  }

  /// Error
  static void error(
    dynamic message, {
    Object? error,
    StackTrace? stackTrace,
  }) {

    _logger.e(
      message,
      error: error,
      stackTrace: stackTrace,
    );
  }

  /// API Request
  static void apiRequest({
    required String method,
    required String path,
    dynamic body,
  }) {

    debug('''
━━━━━━━━ API REQUEST ━━━━━━━━
METHOD : $method
PATH   : $path
BODY   : $body
━━━━━━━━━━━━━━━━━━━━━━━━━━
''');
  }

  /// API Response
  static void apiResponse({
    required int? statusCode,
    dynamic data,
  }) {

    debug('''
━━━━━━━━ API RESPONSE ━━━━━━━━
STATUS : $statusCode
DATA   : $data
━━━━━━━━━━━━━━━━━━━━━━━━━━━━
''');
  }
}
Contoh penggunaan
Debug
AppLogger.debug(
  'Login clicked',
);
Error
try {

} catch (e, s) {

  AppLogger.error(
    'Login error',
    error: e,
    stackTrace: s,
  );
}
Dio Interceptor
AppLogger.apiRequest(
  method: options.method,
  path: options.path,
  body: options.data,
);
2. validator.dart

Tujuan:
Semua validator terpusat.

Lokasi:

lib/core/utils/validator.dart

Isi:

abstract final class Validator {
  Validator._();

  /// Required
  static String? required(
    String? value, {
    String fieldName = 'Field',
  }) {

    if (value == null ||
        value.trim().isEmpty) {
      return '$fieldName wajib diisi';
    }

    return null;
  }

  /// Email
  static String? email(
    String? value,
  ) {

    if (value == null ||
        value.isEmpty) {
      return 'Email wajib diisi';
    }

    const pattern =
        r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$';

    final regex =
        RegExp(pattern);

    if (!regex.hasMatch(value)) {
      return 'Format email tidak valid';
    }

    return null;
  }

  /// Password
  static String? password(
    String? value,
  ) {

    if (value == null ||
        value.isEmpty) {
      return 'Password wajib diisi';
    }

    if (value.length < 8) {
      return
          'Password minimal 8 karakter';
    }

    return null;
  }

  /// Confirm Password
  static String?
      confirmPassword(
    String? value,
    String password,
  ) {

    if (value != password) {
      return
          'Password tidak cocok';
    }

    return null;
  }

  /// Phone Indonesia
  static String? phone(
    String? value,
  ) {

    if (value == null ||
        value.isEmpty) {
      return
          'Nomor HP wajib diisi';
    }

    final regex = RegExp(
      r'^(\+62|62|0)8[1-9][0-9]{6,10}$',
    );

    if (!regex.hasMatch(value)) {
      return
          'Nomor HP tidak valid';
    }

    return null;
  }

  /// Number only
  static String? number(
    String? value,
  ) {

    if (value == null ||
        value.isEmpty) {
      return
          'Field wajib diisi';
    }

    if (double.tryParse(
          value,
        ) ==
        null) {
      return
          'Harus berupa angka';
    }

    return null;
  }

  /// Min Length
  static String? minLength(
    String? value,
    int min,
  ) {

    if ((value?.length ?? 0) <
        min) {
      return
          'Minimal $min karakter';
    }

    return null;
  }

  /// Max Length
  static String? maxLength(
    String? value,
    int max,
  ) {

    if ((value?.length ?? 0) >
        max) {
      return
          'Maksimal $max karakter';
    }

    return null;
  }
}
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
3. debounce.dart

Tujuan:
Mencegah request API terlalu sering.

Sangat penting untuk:

search
autocomplete
filter realtime

Lokasi:

lib/core/utils/debounce.dart

Isi:

import 'dart:async';

class Debounce {
  Debounce({
    this.milliseconds = 500,
  });

  final int milliseconds;

  Timer? _timer;

  void run(
    void Function() action,
  ) {

    _timer?.cancel();

    _timer = Timer(
      Duration(
        milliseconds:
            milliseconds,
      ),
      action,
    );
  }

  void dispose() {
    _timer?.cancel();
  }
}
Contoh penggunaan search
final debounce =
    Debounce();

TextField(
  onChanged: (value) {

    debounce.run(() {

      ref
          .read(
        searchProvider
            .notifier,
      )
          .search(value);
    });
  },
)
Tanpa debounce

Ketik:

flutter

API terpanggil:

f
fl
flu
flut
flutt
flutte
flutter

7 request

Dengan debounce

Hanya:

flutter

1 request

Struktur final
core/
└── utils/
    ├── logger.dart
    ├── validator.dart
    └── debounce.dart

Biasanya utility berikutnya yang sering ditambahkan di project besar:

utils/
├── currency_formatter.dart
├── permission_helper.dart
├── date_formatter.dart
├── launcher_helper.dart
├── image_picker_helper.dart
└── file_helper.dart

karena sering dipakai lintas feature.
Berikut contoh implementasi lengkap untuk utility yang umum dipakai di project Flutter enterprise / clean architecture.

Struktur:

core/utils/
├── currency_formatter.dart
├── permission_helper.dart
├── date_formatter.dart
├── launcher_helper.dart
├── image_picker_helper.dart
└── file_helper.dart
1. currency_formatter.dart

Untuk format Rupiah dan mata uang.

Install:

dependencies:
  intl:

Lokasi:

lib/core/utils/currency_formatter.dart

Isi:

import 'package:intl/intl.dart';

abstract final class CurrencyFormatter {
  CurrencyFormatter._();

  static final _idrFormatter =
      NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  static final _numberFormatter =
      NumberFormat.decimalPattern(
    'id_ID',
  );

  /// Rp 10.000
  static String toIdr(
    num value,
  ) {
    return _idrFormatter.format(
      value,
    );
  }

  /// 10.000
  static String number(
    num value,
  ) {
    return _numberFormatter
        .format(value);
  }
}

Contoh:

CurrencyFormatter.toIdr(
  1000000,
)

Output:

Rp 1.000.000
2. permission_helper.dart

Untuk permission Android/iOS.

Install:

dependencies:
  permission_handler:

Lokasi:

lib/core/utils/permission_helper.dart

Isi:

import 'package:permission_handler/permission_handler.dart';

abstract final class PermissionHelper {
  PermissionHelper._();

  /// Camera
  static Future<bool>
      requestCamera() async {

    final status =
        await Permission.camera
            .request();

    return status.isGranted;
  }

  /// Storage
  static Future<bool>
      requestStorage() async {

    final status =
        await Permission.storage
            .request();

    return status.isGranted;
  }

  /// Gallery
  static Future<bool>
      requestPhotos() async {

    final status =
        await Permission.photos
            .request();

    return status.isGranted;
  }

  /// Location
  static Future<bool>
      requestLocation() async {

    final status =
        await Permission.location
            .request();

    return status.isGranted;
  }

  /// Notification
  static Future<bool>
      requestNotification()
      async {

    final status =
        await Permission
            .notification
            .request();

    return status.isGranted;
  }

  /// Open settings
  static Future<void>
      openSetting() async {
    await openAppSettings();
  }
}

Contoh:

final granted =
    await PermissionHelper
        .requestCamera();
3. date_formatter.dart

Lokasi:

lib/core/utils/date_formatter.dart

Isi:

import 'package:intl/intl.dart';

abstract final class DateFormatter {
  DateFormatter._();

  static String format(
    DateTime date,
  ) {
    return DateFormat(
      'dd MMM yyyy',
      'id',
    ).format(date);
  }

  static String fullDate(
    DateTime date,
  ) {
    return DateFormat(
      'dd MMMM yyyy',
      'id',
    ).format(date);
  }

  static String time(
    DateTime date,
  ) {
    return DateFormat(
      'HH:mm',
    ).format(date);
  }

  static String dateTime(
    DateTime date,
  ) {
    return DateFormat(
      'dd MMM yyyy HH:mm',
      'id',
    ).format(date);
  }
}

Contoh:

DateFormatter.fullDate(
  DateTime.now(),
)

Output:

06 Juni 2026
4. launcher_helper.dart

Untuk buka browser, WhatsApp, email, telepon.

Install:

dependencies:
  url_launcher:

Lokasi:

lib/core/utils/launcher_helper.dart

Isi:

import 'package:url_launcher/url_launcher.dart';

abstract final class LauncherHelper {
  LauncherHelper._();

  /// Open URL
  static Future<void> openUrl(
    String url,
  ) async {

    final uri = Uri.parse(url);

    if (await canLaunchUrl(
      uri,
    )) {
      await launchUrl(uri);
    }
  }

  /// Call phone
  static Future<void> call(
    String phone,
  ) async {

    final uri = Uri.parse(
      'tel:$phone',
    );

    await launchUrl(uri);
  }

  /// SMS
  static Future<void> sms(
    String phone,
  ) async {

    final uri = Uri.parse(
      'sms:$phone',
    );

    await launchUrl(uri);
  }

  /// Email
  static Future<void> email({
    required String to,
    String subject = '',
  }) async {

    final uri = Uri(
      scheme: 'mailto',
      path: to,
      queryParameters: {
        'subject': subject,
      },
    );

    await launchUrl(uri);
  }

  /// WhatsApp
  static Future<void>
      openWhatsapp({
    required String phone,
    String? message,
  }) async {

    final uri = Uri.parse(
      'https://wa.me/$phone?text=${Uri.encodeComponent(message ?? '')}',
    );

    await launchUrl(uri);
  }
}

Contoh:

LauncherHelper.openWhatsapp(
  phone: '628123456789',
  message: 'Halo admin',
);
5. image_picker_helper.dart

Untuk ambil gambar dari kamera/gallery.

Install:

dependencies:
  image_picker:

Lokasi:

lib/core/utils/image_picker_helper.dart

Isi:

import 'dart:io';

import 'package:image_picker/image_picker.dart';

abstract final class ImagePickerHelper {
  ImagePickerHelper._();

  static final _picker =
      ImagePicker();

  /// Camera
  static Future<File?>
      pickCamera() async {

    final image =
        await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );

    if (image == null) {
      return null;
    }

    return File(image.path);
  }

  /// Gallery
  static Future<File?>
      pickGallery() async {

    final image =
        await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image == null) {
      return null;
    }

    return File(image.path);
  }

  /// Multiple
  static Future<List<File>>
      pickMultiple() async {

    final images =
        await _picker
            .pickMultiImage();

    return images
        .map(
          (e) => File(e.path),
        )
        .toList();
  }
}

Contoh:

final image =
    await ImagePickerHelper
        .pickGallery();
6. file_helper.dart

Untuk memilih file PDF, DOCX, Excel.

Install:

dependencies:
  file_picker:

Lokasi:

lib/core/utils/file_helper.dart

Isi:

import 'dart:io';

import 'package:file_picker/file_picker.dart';

abstract final class FileHelper {
  FileHelper._();

  /// Pick any file
  static Future<File?>
      pickFile() async {

    final result =
        await FilePicker.platform
            .pickFiles();

    if (result == null) {
      return null;
    }

    return File(
      result.files.single.path!,
    );
  }

  /// PDF only
  static Future<File?>
      pickPdf() async {

    final result =
        await FilePicker.platform
            .pickFiles(
      type: FileType.custom,
      allowedExtensions: [
        'pdf',
      ],
    );

    if (result == null) {
      return null;
    }

    return File(
      result.files.single.path!,
    );
  }

  /// Image only
  static Future<File?>
      pickImage() async {

    final result =
        await FilePicker.platform
            .pickFiles(
      type: FileType.image,
    );

    if (result == null) {
      return null;
    }

    return File(
      result.files.single.path!,
    );
  }
}
Struktur final utils
core/
└── utils/
    ├── logger.dart
    ├── validator.dart
    ├── debounce.dart
    ├── currency_formatter.dart
    ├── permission_helper.dart
    ├── date_formatter.dart
    ├── launcher_helper.dart
    ├── image_picker_helper.dart
    └── file_helper.dart
Package yang dipakai
dependencies:
  intl:
  logger:
  permission_handler:
  url_launcher:
  image_picker:
  file_picker: