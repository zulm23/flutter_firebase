import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:flutter_store/core/errors/exception.dart';
import 'package:flutter_store/core/firebase/error_exception_firebase.dart';

class Firebase {
  final FirebaseAuth auth;
  final FirebaseFirestore firestore;

  Firebase({required this.auth, required this.firestore});

  throwException(Object e) {
    if (e is FirebaseAuthException) {
      return ServerException(firebaseAuthMessage(e));
    } else if (e is FirebaseErrorException) {
      return ServerException(e.code ?? e.message);
    } else if (e is PlatformException) {
      return ServerException(e.message ?? 'Platform error occurred');
    } else if (e is FormatException) {
      return ServerException(e.message);
    } else if (e is NetworkException) {
      return ServerException(e.message);
    }
    return ServerException(e.toString());
  }

  String firebaseAuthMessage(FirebaseAuthException e) {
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
}
