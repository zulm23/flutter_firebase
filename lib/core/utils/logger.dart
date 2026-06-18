import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';
/*
Tujuan:
Supaya tidak pakai print() di production.

Rekomendasi gunakan package:

dependencies:
  logger:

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
*/

abstract final class AppLogger {
  AppLogger._();

  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 5,
      lineLength: 80,
      colors: true,
      printEmojis: true,
      dateTimeFormat: DateTimeFormat.onlyTime,
    ),
  );

  /// Debug
  static void debug(dynamic message) {
    if (kDebugMode) {
      _logger.d(message);
    }
  }

  /// Info
  static void info(dynamic message) {
    if (kDebugMode) {
      _logger.i(message);
    }
  }

  /// Warning
  static void warning(dynamic message) {
    if (kDebugMode) {
      _logger.w(message);
    }
  }

  /// Error
  static void error(dynamic message, {Object? error, StackTrace? stackTrace}) {
    _logger.e(message, error: error, stackTrace: stackTrace);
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
  static void apiResponse({required int? statusCode, dynamic data}) {
    debug('''
━━━━━━━━ API RESPONSE ━━━━━━━━
STATUS : $statusCode
DATA   : $data
━━━━━━━━━━━━━━━━━━━━━━━━━━━━
''');
  }
}
