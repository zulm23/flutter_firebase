import 'package:flutter_store/core/utils/logger.dart';

sealed class Failure {
  final String message;

  const Failure(this.message);
}

/// APP Error Handler
/// Server
class ServerFailure extends Failure {
  ServerFailure([super.message = 'Terjadi kesalahan server']) {
    AppLogger.error(message);
  }
}

/// Validation
class ValidationFailure extends Failure {
  const ValidationFailure([super.message = 'Data tidak valid']);
}

/// Unauthorized
class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([super.message = 'Unauthorized']);
}

/// Network
class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Tidak ada koneksi internet']);
}

/// Timeout
class TimeoutFailure extends Failure {
  const TimeoutFailure([super.message = 'Request timeout']);
}

/// Cache
class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Cache tidak ditemukan']);
}

/// Database
class DatabaseFailure extends Failure {
  const DatabaseFailure([super.message = 'Database error']);
}

/// Unknown
class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'Terjadi kesalahan']);
}

/// Firebase AUTH Error Handler
/// Forbidden
class ForbiddenFailure extends Failure {
  const ForbiddenFailure([super.message = 'Akses ditolak']);
}

/// Not Found
class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = 'Data tidak ditemukan']);
}

/// Firebase Auth
class FirebaseAuthFailure extends Failure {
  const FirebaseAuthFailure(super.message);
}
