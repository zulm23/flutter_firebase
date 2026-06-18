import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_store/core/errors/exception.dart';

abstract final class FirebaseAuthExceptionMapper {
  FirebaseAuthExceptionMapper._();

  static AppException map(FirebaseAuthException e) {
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
        return const ValidationException('Format email tidak valid');

      case 'too-many-requests':
        return const FirebaseAuthAppException('Terlalu banyak percobaan login');

      default:
        return FirebaseAuthAppException(e.message ?? 'Authentication error');
    }
  }
}
