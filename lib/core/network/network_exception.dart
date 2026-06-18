/// === set di error handle error/exception.dart
///
// import 'package:dio/dio.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// sealed class NetworkException implements Exception {
//   const NetworkException();

//   /// DIO exception
//   factory NetworkException.fromDio(DioException e) {
//     switch (e.type) {
//       case DioExceptionType.connectionTimeout:
//         return const ConnectionTimeout();

//       case DioExceptionType.sendTimeout:
//         return const SendTimeout();

//       case DioExceptionType.receiveTimeout:
//         return const ReceiveTimeout();

//       case DioExceptionType.badResponse:
//         return _handleStatusCode(e.response?.statusCode, e.response?.data);

//       case DioExceptionType.cancel:
//         return const RequestCancelled();

//       case DioExceptionType.connectionError:
//         return const NoInternetConnection();

//       case DioExceptionType.unknown:
//         return const UnexpectedError();

//       default:
//         return const UnexpectedError();
//     }
//   }

//   /// firebase auth exception
//   factory NetworkException.fromFirebaseAuth(FirebaseAuthException e) {
//     switch (e.code) {
//       case 'user-not-found':
//         return const UserNotFound();

//       case 'wrong-password':
//         return const WrongPassword();

//       case 'email-already-in-use':
//         return const EmailAlreadyInUse();

//       case 'invalid-email':
//         return const InvalidEmail();

//       case 'weak-password':
//         return const WeakPassword();

//       case 'invalid-credential':
//         return const InvalidCredential();

//       case 'too-many-requests':
//         return const TooManyRequests();

//       case 'network-request-failed':
//         return const NoInternetConnection();

//       default:
//         return UnexpectedError(e.message!);
//     }
//   }

//   static NetworkException _handleStatusCode(int? statusCode, dynamic data) {
//     final message = data?['message'] ?? 'Terjadi kesalahan';

//     switch (statusCode) {
//       case 400:
//         return BadRequest(message);

//       case 401:
//         return Unauthorized(message);

//       case 403:
//         return Forbidden(message);

//       case 404:
//         return NotFound(message);

//       case 422:
//         return ValidationError(message);

//       case 500:
//         return ServerError(message);

//       default:
//         return UnexpectedError(message);
//     }
//   }

//   String get message {
//     return switch (this) {
//       ConnectionTimeout() => 'Koneksi timeout',
//       SendTimeout() => 'Pengiriman timeout',
//       ReceiveTimeout() => 'Penerimaan timeout',
//       RequestCancelled() => 'Request dibatalkan',
//       NoInternetConnection() => 'Tidak ada koneksi internet',
//       Unauthorized(:final message) => message,
//       Forbidden(:final message) => message,
//       NotFound(:final message) => message,
//       BadRequest(:final message) => message,
//       ValidationError(:final message) => message,
//       ServerError(:final message) => message,
//       UnexpectedError(:final message) => message,

//       UserNotFound() => 'User tidak ditemukan',
//       WrongPassword() => 'Password salah',
//       EmailAlreadyInUse() => 'Email sudah digunakan',
//       InvalidEmail() => 'Format email tidak valid',
//       WeakPassword() => 'Password terlalu lemah',
//       InvalidCredential() => 'Credential tidak valid',
//       TooManyRequests() => 'Terlalu banyak percobaan login',
//     };
//   }
// }

// class ConnectionTimeout extends NetworkException {
//   const ConnectionTimeout();
// }

// class SendTimeout extends NetworkException {
//   const SendTimeout();
// }

// class ReceiveTimeout extends NetworkException {
//   const ReceiveTimeout();
// }

// class RequestCancelled extends NetworkException {
//   const RequestCancelled();
// }

// class NoInternetConnection extends NetworkException {
//   const NoInternetConnection();
// }

// class Unauthorized extends NetworkException {
//   final String message;

//   const Unauthorized(this.message);
// }

// class Forbidden extends NetworkException {
//   final String message;

//   const Forbidden(this.message);
// }

// class NotFound extends NetworkException {
//   final String message;

//   const NotFound(this.message);
// }

// class BadRequest extends NetworkException {
//   final String message;

//   const BadRequest(this.message);
// }

// class ValidationError extends NetworkException {
//   final String message;

//   const ValidationError(this.message);
// }

// class ServerError extends NetworkException {
//   final String message;

//   const ServerError(this.message);
// }

// class UnexpectedError extends NetworkException {
//   final String message;

//   const UnexpectedError([this.message = 'Terjadi kesalahan']);
// }

// class UserNotFound extends NetworkException {
//   const UserNotFound();
// }

// class WrongPassword extends NetworkException {
//   const WrongPassword();
// }

// class EmailAlreadyInUse extends NetworkException {
//   const EmailAlreadyInUse();
// }

// class InvalidEmail extends NetworkException {
//   const InvalidEmail();
// }

// class WeakPassword extends NetworkException {
//   const WeakPassword();
// }

// class InvalidCredential extends NetworkException {
//   const InvalidCredential();
// }

// class TooManyRequests extends NetworkException {
//   const TooManyRequests();
// }
