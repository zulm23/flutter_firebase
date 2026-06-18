Struktur ExceptionMapper yang Anda buat sudah bagus untuk clean architecture. Tinggal diperluas agar bisa menangani error dari:

Firebase Auth Exception
Dio Exception

Rekomendasi saya: jangan langsung mapping FirebaseAuthException atau DioException di UI/Repository, tapi bungkus dulu menjadi AppException, lalu ExceptionMapper mengubah ke Failure.

Arsitekturnya jadi seperti ini:

External Error
(DioException / FirebaseAuthException)
            ↓
      AppException
            ↓
     ExceptionMapper
            ↓
         Failure
1. Tambahkan Exception Baru

Tambahkan beberapa exception khusus auth dan api.

sealed class AppException implements Exception {
  final String message;

  const AppException(this.message);
}

/// API Exception
class ServerException extends AppException {
  const ServerException([super.message = 'Terjadi kesalahan server']);
}

/// Unauthorized
class UnauthorizedException extends AppException {
  const UnauthorizedException([super.message = 'Unauthorized']);
}

/// Forbidden
class ForbiddenException extends AppException {
  const ForbiddenException([super.message = 'Akses ditolak']);
}

/// Not Found
class NotFoundException extends AppException {
  const NotFoundException([super.message = 'Data tidak ditemukan']);
}

/// Validation
class ValidationException extends AppException {
  const ValidationException([super.message = 'Data tidak valid']);
}

/// Firebase Auth
class FirebaseAuthAppException extends AppException {
  const FirebaseAuthAppException(super.message);
}

/// Wrong Password
class WrongPasswordException extends AppException {
  const WrongPasswordException([
    super.message = 'Password salah',
  ]);
}

/// User Not Found
class UserNotFoundException extends AppException {
  const UserNotFoundException([
    super.message = 'User tidak ditemukan',
  ]);
}

/// Email Already In Use
class EmailAlreadyInUseException extends AppException {
  const EmailAlreadyInUseException([
    super.message = 'Email sudah digunakan',
  ]);
}

/// Weak Password
class WeakPasswordException extends AppException {
  const WeakPasswordException([
    super.message = 'Password terlalu lemah',
  ]);
}

/// Network
class NetworkException extends AppException {
  const NetworkException([
    super.message = 'Tidak ada koneksi internet',
  ]);
}

/// Timeout
class TimeoutException extends AppException {
  const TimeoutException([
    super.message = 'Request timeout',
  ]);
}

/// Parsing
class ParsingException extends AppException {
  const ParsingException([
    super.message = 'Gagal parsing data',
  ]);
}

/// Cache
class CacheException extends AppException {
  const CacheException([
    super.message = 'Cache tidak ditemukan',
  ]);
}

/// Database
class DatabaseException extends AppException {
  const DatabaseException([
    super.message = 'Database error',
  ]);
}

/// Unknown
class UnknownException extends AppException {
  const UnknownException([
    super.message = 'Terjadi kesalahan',
  ]);
}
2. Tambahkan Failure Baru

Supaya domain layer lebih spesifik.

/// Forbidden
class ForbiddenFailure extends Failure {
  const ForbiddenFailure([
    super.message = 'Akses ditolak',
  ]);
}

/// Not Found
class NotFoundFailure extends Failure {
  const NotFoundFailure([
    super.message = 'Data tidak ditemukan',
  ]);
}

/// Firebase Auth
class FirebaseAuthFailure extends Failure {
  const FirebaseAuthFailure(super.message);
}
3. Update ExceptionMapper

Tambahkan mapping baru.

abstract final class ExceptionMapper {
  ExceptionMapper._();

  static Failure map(Exception exception) {
    switch (exception) {
      case ServerException():
        return ServerFailure(exception.message);

      case ValidationException():
        return ValidationFailure(exception.message);

      case UnauthorizedException():
        return UnauthorizedFailure(exception.message);

      case ForbiddenException():
        return ForbiddenFailure(exception.message);

      case NotFoundException():
        return NotFoundFailure(exception.message);

      case FirebaseAuthAppException():
        return FirebaseAuthFailure(exception.message);

      case WrongPasswordException():
        return const FirebaseAuthFailure(
          'Password salah',
        );

      case UserNotFoundException():
        return const FirebaseAuthFailure(
          'User tidak ditemukan',
        );

      case EmailAlreadyInUseException():
        return const FirebaseAuthFailure(
          'Email sudah digunakan',
        );

      case WeakPasswordException():
        return const FirebaseAuthFailure(
          'Password terlalu lemah',
        );

      case NetworkException():
        return NetworkFailure(exception.message);

      case TimeoutException():
        return TimeoutFailure(exception.message);

      case CacheException():
        return CacheFailure(exception.message);

      case DatabaseException():
        return DatabaseFailure(exception.message);

      default:
        return UnknownFailure(exception.toString());
    }
  }
}
4. Mapper untuk Firebase Auth

Buat mapper khusus agar repository tetap bersih.

Contoh file:

core/errors/firebase_auth_exception_mapper.dart
import 'package:firebase_auth/firebase_auth.dart';

import 'app_exception.dart';

abstract final class FirebaseAuthExceptionMapper {
  FirebaseAuthExceptionMapper._();

  static AppException map(
    FirebaseAuthException e,
  ) {
    switch (e.code) {
      case 'user-not-found':
        return const UserNotFoundException();

      case 'wrong-password':
        return const WrongPasswordException();

      case 'email-already-in-use':
        return const EmailAlreadyInUseException();

      case 'weak-password':
        return const WeakPasswordException();

      case 'network-request-failed':
        return const NetworkException();

      case 'invalid-email':
        return const ValidationException(
          'Format email tidak valid',
        );

      case 'too-many-requests':
        return const FirebaseAuthAppException(
          'Terlalu banyak percobaan login',
        );

      default:
        return FirebaseAuthAppException(
          e.message ?? 'Authentication error',
        );
    }
  }
}
5. Mapper untuk Dio

Contoh file:

core/errors/dio_exception_mapper.dart
import 'package:dio/dio.dart';

import 'app_exception.dart';

abstract final class DioExceptionMapper {
  DioExceptionMapper._();

  static AppException map(
    DioException e,
  ) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const TimeoutException();

      case DioExceptionType.connectionError:
        return const NetworkException();

      case DioExceptionType.badResponse:
        return _handleStatusCode(
          e.response?.statusCode,
          e.response?.data,
        );

      case DioExceptionType.cancel:
        return const UnknownException(
          'Request dibatalkan',
        );

      default:
        return const UnknownException();
    }
  }

  static AppException _handleStatusCode(
    int? statusCode,
    dynamic data,
  ) {
    final message =
        data?['message']?.toString();

    switch (statusCode) {
      case 400:
        return ValidationException(
          message ?? 'Bad Request',
        );

      case 401:
        return UnauthorizedException(
          message ?? 'Unauthorized',
        );

      case 403:
        return ForbiddenException(
          message ?? 'Forbidden',
        );

      case 404:
        return NotFoundException(
          message ?? 'Data tidak ditemukan',
        );

      case 500:
      case 502:
      case 503:
        return ServerException(
          message ?? 'Server Error',
        );

      default:
        return UnknownException(
          message ?? 'Unknown error',
        );
    }
  }
}
6. Penggunaan di Repository
Firebase Auth Repository
Future<UserEntity> signIn(
  String email,
  String password,
) async {
  try {
    final credential =
        await _firebaseAuth
            .signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    return credential.user!.toEntity();
  } on FirebaseAuthException catch (e) {
    throw FirebaseAuthExceptionMapper.map(e);
  } catch (e) {
    throw UnknownException(e.toString());
  }
}
Dio Repository
Future<List<NewsModel>> getNews() async {
  try {
    final response =
        await _dio.get('/news');

    return (response.data as List)
        .map(NewsModel.fromJson)
        .toList();
  } on DioException catch (e) {
    throw DioExceptionMapper.map(e);
  } catch (e) {
    throw UnknownException(e.toString());
  }
}
Kenapa dipisah mapper per teknologi?

Karena clean architecture:

❌ Jangan

Repository penuh switch-case Firebase/Dio:

if (e.code == 'user-not-found')

atau

if (statusCode == 401)

Ini membuat repository terlalu tahu detail teknologi.

✅ Yang direkomendasikan
Firebase/Dio layer
        ↓
Exception Mapper
        ↓
AppException
        ↓
Failure
        ↓
UI

Keuntungan:

mudah di-test
scalable
gampang ganti backend
repository bersih
reusable untuk seluruh app besar

Untuk aplikasi besar Flutter + Riverpod + Clean Architecture, saya sarankan struktur folder seperti ini:

core/
└── errors/
    ├── app_exception.dart
    ├── failure.dart
    ├── exception_mapper.dart
    ├── dio_exception_mapper.dart
    └── firebase_auth_exception_mapper.dart

Ini sudah cukup enterprise-grade dan scalable.