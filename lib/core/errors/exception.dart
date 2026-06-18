/*Contoh penggunaan di datasource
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
*/


sealed class AppException implements Exception {
  final String message;

  const AppException(this.message);
}

/// =========================
/// API Exception
class ServerException extends AppException {
  const ServerException([super.message = 'Terjadi kesalahan server']);
  
}

/// Unauthorized
class UnauthorizedException extends AppException {
  const UnauthorizedException([super.message = 'Unauthorized']);
}

/// Validation
class ValidationException extends AppException {
  const ValidationException([super.message = 'Data tidak valid']);
}

/// Cache
class CacheException extends AppException {
  const CacheException([super.message = 'Cache tidak ditemukan']);
}

/// Local Database
class DatabaseException extends AppException {
  const DatabaseException([super.message = 'Database error']);
}

/// Network
class NetworkException extends AppException {
  const NetworkException([super.message = 'Tidak ada koneksi internet']);
}

/// Timeout
class TimeoutException extends AppException {
  const TimeoutException([super.message = 'Request timeout']);
}

/// Parsing
class ParsingException extends AppException {
  const ParsingException([super.message = 'Gagal parsing data']);
}

/// Unknown
class UnknownException extends AppException {
  const UnknownException([super.message = 'Terjadi kesalahan']);
}

/// Forbidden
class ForbiddenException extends AppException {
  const ForbiddenException([super.message = 'Akses ditolak']);
}

/// Not Found
class NotFoundException extends AppException {
  const NotFoundException([super.message = 'Data tidak ditemukan']);
}

/// =============
/// Firebase Auth
class FirebaseAuthAppException extends AppException {
  const FirebaseAuthAppException(super.message);
}

/// Wrong Password
class WrongPasswordException extends AppException {
  const WrongPasswordException([super.message = 'Password salah']);
}

/// User Not Found
class UserNotFoundException extends AppException {
  const UserNotFoundException([super.message = 'User tidak ditemukan']);
}

/// Email Already In Use
class EmailAlreadyInUseException extends AppException {
  const EmailAlreadyInUseException([super.message = 'Email sudah digunakan']);
}

/// Weak Password
class WeakPasswordException extends AppException {
  const WeakPasswordException([super.message = 'Password terlalu lemah']);
}
