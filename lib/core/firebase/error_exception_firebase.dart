import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';

class FirebaseErrorException implements Exception {
  final String message;
  final String? code;

  const FirebaseErrorException({required this.message, this.code});

  factory FirebaseErrorException.fromException(Object error) {
    if (error is FirebaseAuthException) {
      return FirebaseErrorException(
        message: _firebaseAuthMessage(error),
        code: error.code,
      );
    }

    if (error is FirebaseErrorException) {
      return FirebaseErrorException(message: error.message, code: error.code);
    }

    if (error is PlatformException) {
      return FirebaseErrorException(
        message: error.message ?? 'Platform error occurred',
        code: error.code,
      );
    }

    if (error is FormatException) {
      return const FirebaseErrorException(message: 'Invalid data format');
    }

    return FirebaseErrorException(message: error.toString());
  }

  static String _firebaseAuthMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'Email address is invalid';

      case 'user-disabled':
        return 'This account has been disabled';

      case 'user-not-found':
        return 'User not found';

      case 'wrong-password':
        return 'Incorrect password';

      case 'email-already-in-use':
        return 'Email is already registered';

      case 'weak-password':
        return 'Password is too weak';

      case 'network-request-failed':
        return 'No internet connection';

      case 'too-many-requests':
        return 'Too many requests. Try again later';

      default:
        return e.message ?? 'Authentication failed';
    }
  }

  @override
  String toString() => message;
}
