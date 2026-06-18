Struktur:

core/errors/
├── failure.dart
└── exception.dart

Tujuan pemisahan:

exception.dart

Error dari source luar (API, database, storage).

Contoh:

Dio error
parsing JSON error
cache error
failure.dart

Error yang dibawa ke domain/presentation layer.

Biasanya repository akan mengubah:

Exception
↓
Failure

Ini membuat domain layer tidak tergantung Dio/Firebase/SQLite.

Clean Architecture Flow
Datasource
   ↓ throw Exception
Repository
   ↓ map to Failure
Usecase
   ↓
Notifier
   ↓
UI

Contoh:

DioException
↓
NetworkException
↓
ServerFailure
↓
"Email atau password salah"
1. exception.dart

Lokasi:

lib/core/errors/exception.dart

Isi:

sealed class AppException implements Exception {
  final String message;

  const AppException(this.message);
}

/// API Exception
class ServerException extends AppException {
  const ServerException([
    super.message =
        'Terjadi kesalahan server',
  ]);
}

/// Unauthorized
class UnauthorizedException extends AppException {
  const UnauthorizedException([
    super.message =
        'Unauthorized',
  ]);
}

/// Validation
class ValidationException extends AppException {
  const ValidationException([
    super.message =
        'Data tidak valid',
  ]);
}

/// Cache
class CacheException extends AppException {
  const CacheException([
    super.message =
        'Cache tidak ditemukan',
  ]);
}

/// Local Database
class DatabaseException extends AppException {
  const DatabaseException([
    super.message =
        'Database error',
  ]);
}

/// Network
class NetworkException extends AppException {
  const NetworkException([
    super.message =
        'Tidak ada koneksi internet',
  ]);
}

/// Timeout
class TimeoutException extends AppException {
  const TimeoutException([
    super.message =
        'Request timeout',
  ]);
}

/// Parsing
class ParsingException extends AppException {
  const ParsingException([
    super.message =
        'Gagal parsing data',
  ]);
}

/// Unknown
class UnknownException extends AppException {
  const UnknownException([
    super.message =
        'Terjadi kesalahan',
  ]);
}

Contoh penggunaan di datasource
try {

  final response =
      await dio.get('/profile');

  return UserDto.fromJson(
    response.data,
  );

} catch (e) {

  throw const ServerException(
    'Gagal mengambil profile',
  );
}


2. failure.dart

Lokasi:

lib/core/errors/failure.dart

Isi:

sealed class Failure {
  final String message;

  const Failure(
    this.message,
  );
}

/// Server
class ServerFailure
    extends Failure {
  const ServerFailure([
    super.message =
        'Terjadi kesalahan server',
  ]);
}

/// Validation
class ValidationFailure
    extends Failure {
  const ValidationFailure([
    super.message =
        'Data tidak valid',
  ]);
}

/// Unauthorized
class UnauthorizedFailure
    extends Failure {
  const UnauthorizedFailure([
    super.message =
        'Unauthorized',
  ]);
}

/// Network
class NetworkFailure
    extends Failure {
  const NetworkFailure([
    super.message =
        'Tidak ada koneksi internet',
  ]);
}

/// Timeout
class TimeoutFailure
    extends Failure {
  const TimeoutFailure([
    super.message =
        'Request timeout',
  ]);
}

/// Cache
class CacheFailure
    extends Failure {
  const CacheFailure([
    super.message =
        'Cache tidak ditemukan',
  ]);
}

/// Database
class DatabaseFailure
    extends Failure {
  const DatabaseFailure([
    super.message =
        'Database error',
  ]);
}

/// Unknown
class UnknownFailure
    extends Failure {
  const UnknownFailure([
    super.message =
        'Terjadi kesalahan',
  ]);
}
Mapping Exception → Failure

Biasanya dibuat extension/helper.

Contoh:

core/errors/
├── failure.dart
├── exception.dart
└── exception_mapper.dart

Isi:

import 'exception.dart';
import 'failure.dart';

abstract final class ExceptionMapper {
  ExceptionMapper._();

  static Failure map(
    Exception exception,
  ) {

    switch (exception) {

      case ServerException():
        return ServerFailure(
          exception.message,
        );

      case ValidationException():
        return ValidationFailure(
          exception.message,
        );

      case UnauthorizedException():
        return UnauthorizedFailure(
          exception.message,
        );

      case NetworkException():
        return NetworkFailure(
          exception.message,
        );

      case TimeoutException():
        return TimeoutFailure(
          exception.message,
        );

      case CacheException():
        return CacheFailure(
          exception.message,
        );

      case DatabaseException():
        return DatabaseFailure(
          exception.message,
        );

      default:
        return UnknownFailure(
          exception.toString(),
        );
    }
  }
}
Contoh Repository Implementation

Misalnya:

auth_repository_impl.dart
class AuthRepositoryImpl
    implements AuthRepository {

  final AuthRemoteDatasource
      remoteDatasource;

  AuthRepositoryImpl(
    this.remoteDatasource,
  );

  @override
  Future<Either<Failure,
      UserEntity>> login(
    String email,
    String password,
  ) async {

    try {

      final result =
          await remoteDatasource
              .login(
        email,
        password,
      );

      return Right(
        result.toEntity(),
      );

    } on Exception catch (e) {

      return Left(
        ExceptionMapper.map(e),
      );
    }
  }
}
Riverpod Notifier
Future<void> login() async {

  final result =
      await repository.login(
    email,
    password,
  );

  result.fold(
    (failure) {

      state = state.copyWith(
        error:
            failure.message,
      );
    },
    (user) {

      state = state.copyWith(
        user: user,
      );
    },
  );
}
UI
ref.listen(
  authNotifierProvider,
  (_, next) {

    if (next.error != null) {

      context.showSnackBar(
        next.error!,
      );
    }
  },
);
Kenapa dipisah?

Kalau tidak dipisah:

UI
↓
langsung tahu DioException

Ini melanggar clean architecture.

Dengan pola ini:

UI
↓
Failure
↓
Repository
↓
Exception
↓
Datasource

UI tidak tahu apakah backend memakai:

Dio
Firebase
GraphQL
SQLite
Supabase

Karena semuanya dibungkus Failure.

Struktur final
core/
└── errors/
    ├── exception.dart
    ├── failure.dart
    └── exception_mapper.dart

Untuk project besar, pola ini sangat membantu menjaga codebase tetap clean dan testable.