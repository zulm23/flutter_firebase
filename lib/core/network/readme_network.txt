Dengan fitur:

✅ Auto token header
✅ Refresh token ready
✅ Logging request/response
✅ Centralized error handling
✅ Generic API response
✅ Timeout handling

1. api_response.dart

Tujuan:
Membuat response API generic agar konsisten.

Lokasi:

lib/core/network/api_response.dart

Contoh response backend:

{
  "success": true,
  "message": "Login berhasil",
  "data": {
    "token": "xxxx"
  }
}

Implementasi Freezed:

import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_response.freezed.dart';
part 'api_response.g.dart';

@Freezed(genericArgumentFactories: true)
class ApiResponse<T>
    with _$ApiResponse<T> {

  const factory ApiResponse({
    required bool success,
    required String message,
    T? data,
  }) = _ApiResponse<T>;

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) =>
      _$ApiResponseFromJson(
        json,
        fromJsonT,
      );
}

Generate:

dart run build_runner build -d

2. network_exception.dart

Tujuan:
Supaya semua error Dio menjadi readable.

Lokasi:

lib/core/network/network_exception.dart

Isi:

import 'package:dio/dio.dart';

sealed class NetworkException
    implements Exception {

  const NetworkException();

  factory NetworkException.fromDio(
    DioException e,
  ) {

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return const ConnectionTimeout();

      case DioExceptionType.sendTimeout:
        return const SendTimeout();

      case DioExceptionType.receiveTimeout:
        return const ReceiveTimeout();

      case DioExceptionType.badResponse:
        return _handleStatusCode(
          e.response?.statusCode,
          e.response?.data,
        );

      case DioExceptionType.cancel:
        return const RequestCancelled();

      case DioExceptionType.connectionError:
        return const NoInternetConnection();

      case DioExceptionType.unknown:
        return const UnexpectedError();

      default:
        return const UnexpectedError();
    }
  }

  static NetworkException
      _handleStatusCode(
    int? statusCode,
    dynamic data,
  ) {

    final message =
        data?['message'] ??
        'Terjadi kesalahan';

    switch (statusCode) {
      case 400:
        return BadRequest(message);

      case 401:
        return Unauthorized(message);

      case 403:
        return Forbidden(message);

      case 404:
        return NotFound(message);

      case 422:
        return ValidationError(message);

      case 500:
        return ServerError(message);

      default:
        return UnexpectedError(message);
    }
  }

  String get message {
    return switch (this) {
      ConnectionTimeout() =>
        'Koneksi timeout',
      SendTimeout() =>
        'Pengiriman timeout',
      ReceiveTimeout() =>
        'Penerimaan timeout',
      RequestCancelled() =>
        'Request dibatalkan',
      NoInternetConnection() =>
        'Tidak ada koneksi internet',
      Unauthorized(:final message) =>
        message,
      Forbidden(:final message) =>
        message,
      NotFound(:final message) =>
        message,
      BadRequest(:final message) =>
        message,
      ValidationError(:final message) =>
        message,
      ServerError(:final message) =>
        message,
      UnexpectedError(:final message) =>
        message ?? 'Terjadi kesalahan'
    };
  }
}

class ConnectionTimeout
    extends NetworkException {
  const ConnectionTimeout();
}

class SendTimeout
    extends NetworkException {
  const SendTimeout();
}

class ReceiveTimeout
    extends NetworkException {
  const ReceiveTimeout();
}

class RequestCancelled
    extends NetworkException {
  const RequestCancelled();
}

class NoInternetConnection
    extends NetworkException {
  const NoInternetConnection();
}

class Unauthorized
    extends NetworkException {
  final String message;

  const Unauthorized(this.message);
}

class Forbidden
    extends NetworkException {
  final String message;

  const Forbidden(this.message);
}

class NotFound
    extends NetworkException {
  final String message;

  const NotFound(this.message);
}

class BadRequest
    extends NetworkException {
  final String message;

  const BadRequest(this.message);
}

class ValidationError
    extends NetworkException {
  final String message;

  const ValidationError(this.message);
}

class ServerError
    extends NetworkException {
  final String message;

  const ServerError(this.message);
}

class UnexpectedError
    extends NetworkException {
  final String? message;

  const UnexpectedError([
    this.message,
  ]);
}

Pemakaian:

try {
  await repository.login();
} on DioException catch (e) {
  throw NetworkException.fromDio(e);
}

UI:

catch (e) {
  final error =
      e as NetworkException;

  state = state.copyWith(
    error: error.message,
  );
}


3. dio_interceptor.dart

Tujuan:

auto token
logging
refresh token ready

Lokasi:

lib/core/network/dio_interceptor.dart

Isi:

import 'dart:developer';

import 'package:dio/dio.dart';

import '../constants/api_constant.dart';
import '../constants/storage_key.dart';
import '../storage/secure_storage_service.dart';

class DioInterceptor
    extends Interceptor {

  final SecureStorageService
      secureStorage;

  DioInterceptor(
    this.secureStorage,
  );

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {

    final token =
        await secureStorage.read(
      StorageKey.accessToken,
    );

    if (token != null &&
        token.isNotEmpty) {
      options.headers[
          ApiConstant.authorization] =
          '${ApiConstant.bearer} $token';
    }

    log(
      '''
[REQUEST]
PATH: ${options.path}
METHOD: ${options.method}
BODY: ${options.data}
''',
    );

    handler.next(options);
  }

  @override
  void onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) {

    log(
      '''
[RESPONSE]
STATUS: ${response.statusCode}
DATA: ${response.data}
''',
    );

    handler.next(response);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {

    log(
      '''
[ERROR]
STATUS: ${err.response?.statusCode}
MESSAGE: ${err.message}
''',
    );

    /// auto logout jika token expired
    if (err.response?.statusCode ==
        401) {

      await secureStorage.delete(
        StorageKey.accessToken,
      );
    }

    handler.next(err);
  }
}


4. dio_client.dart

Tujuan:
Konfigurasi Dio global.

Lokasi:

lib/core/network/dio_client.dart

Isi:

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../constants/api_constant.dart';
import '../storage/secure_storage_service.dart';
import 'dio_interceptor.dart';

part 'dio_client.g.dart';

@riverpod
Dio dio(
  Ref ref,
) {

  final secureStorage =
      SecureStorageService();

  final dio = Dio(
    BaseOptions(
      baseUrl:
          ApiConstant.baseUrl,

      connectTimeout:
          ApiConstant.connectTimeout,

      receiveTimeout:
          ApiConstant.receiveTimeout,

      sendTimeout:
          ApiConstant.sendTimeout,

      headers: {
        Headers.contentTypeHeader:
            ApiConstant.contentType,
        Headers.acceptHeader:
            ApiConstant.accept,
      },
    ),
  );

  dio.interceptors.add(
    DioInterceptor(
      secureStorage,
    ),
  );

  return dio;
}

Generate:

dart run build_runner build -d

Pemakaian:

@riverpod
AuthRemoteDatasource
authDatasource(
  Ref ref,
) {
  return AuthRemoteDatasourceImpl(
    ref.watch(dioProvider),
  );
}
Contoh implementasi datasource
class AuthRemoteDatasourceImpl
    implements
        AuthRemoteDatasource {

  final Dio dio;

  AuthRemoteDatasourceImpl(
    this.dio,
  );

  @override
  Future<UserDto> login(
    LoginRequest request,
  ) async {

    try {

      final response =
          await dio.post(
        ApiConstant.login,
        data: request.toJson(),
      );

      return UserDto.fromJson(
        response.data['data'],
      );

    } on DioException catch (e) {

      throw NetworkException
          .fromDio(e);
    }
  }
}

Final structure
core/
└── network/
    ├── api_response.dart
    ├── dio_client.dart
    ├── dio_interceptor.dart
    └── network_exception.dart

Alur clean architecture nanti:

Datasource
     ↓
Dio Client
     ↓
Interceptor
     ↓
API
     ↓
ApiResponse<T>
     ↓
DTO
     ↓
Mapper
     ↓
Entity
     ↓
Repository
     ↓
Usecase
     ↓
Riverpod Notifier
     ↓
UI

Dengan struktur ini, project Flutter besar (50–100+ screen) masih tetap rapi dan mudah di-maintain.