import 'package:flutter_store/core/firebase/firebase.dart';
import 'package:flutter_store/core/network_info/network_info_service.dart';
import 'package:flutter_store/features/authentication/data/datasource/auth_datasource.dart';
import 'package:flutter_store/features/authentication/domain/entities/user_entity.dart';

class AuthRemoteDatasourceImpl
    with ConnectionInfo
    implements AuthRemoteDatasource {
  AuthRemoteDatasourceImpl(this._firebase);

  final Firebase _firebase;

  @override
  Future<void> signIn({required String email, required String password}) async {
    try {
      /// CHECK INTERNET CONNDECTION
      await isConnected();

      await _firebase.auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      throw _firebase.throwException(e);
    }
  }

  @override
  Future<void> forgotPassword(String email) async {
    try {
      /// CHECK INTERNET CONNDECTION
      await isConnected();

    return  await _firebase.auth.sendPasswordResetEmail(email: email);
    } catch (e) {
      throw _firebase.throwException(e);
    }
  }

  @override
  Future<void> logOut() async {
    try {
      /// CHECK INTERNET CONNDECTION
      await isConnected();

      await _firebase.auth.signOut();
    } catch (e) {
      throw _firebase.throwException(e);
    }
  }

  @override
  Future<bool> checkEmailVerificationStatus() async {
    try {
      /// CHECK INTERNET CONNDECTION
      await isConnected();

      await _firebase.auth.currentUser!.reload();
      final user = await _firebase.auth.currentUser;

      return user?.emailVerified ?? false;
    } catch (e) {
      throw _firebase.throwException(e);
    }
  }

  @override
  Future<void> sendEmailVerification() async {
    try {
      /// CHECK INTERNET CONNDECTION
      // await isConnected();

      await _firebase.auth.currentUser!.reload();
      await _firebase.auth.currentUser?.sendEmailVerification();
    } catch (e) {
      throw _firebase.throwException(e);
    }
  }

  @override
  Future<void> signUp(UserEntity request) async {
    try {
      /// CHECK INTERNET CONNDECTION
      // await isConnected();

      /// CREATE USER SIGn UP IN FIREBASE
      final userCredential = await _firebase.auth
          .createUserWithEmailAndPassword(
            email: request.email,
            password: request.password,
          );

      /// SEND EMAIL VERIVICATION
      await _firebase.auth.currentUser?.sendEmailVerification();

      /// SAVE IN FIRESTORE
      await _firebase.firestore
          .collection("User")
          .doc(userCredential.user!.uid)
          .set({
            'username': request.username,
            'firstName': request.firstName,
            'lastName': request.lastName,
            'password': request.password,
            'email': request.email,
            'phoneNumber': request.phoneNumber,
            'id': userCredential.user!.uid,
            'profilePicture': request.profilePicture,
          });
    } catch (e) {
      throw _firebase.throwException(e);
    }
  }
}
