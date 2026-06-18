import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_store/core/firebase/firebase.dart';
import 'package:flutter_store/core/storage/local_storage.dart';
import 'package:flutter_store/features/authentication/data/datasource/auth_local_datasource.dart';
import 'package:flutter_store/features/authentication/data/datasource/auth_remote_datasource.dart';
import 'package:flutter_store/features/authentication/data/repositories/auth_repository_impl.dart';
import 'package:flutter_store/features/authentication/domain/repositories/auth_repository.dart';
import 'package:flutter_store/features/authentication/domain/usecase/checkEmailVerificationStatus._usecase.dart';
import 'package:flutter_store/features/authentication/domain/usecase/forgot_pass_usecase.dart';
import 'package:flutter_store/features/authentication/domain/usecase/loadRememberMe_usecase.dart';
import 'package:flutter_store/features/authentication/domain/usecase/login_usecase.dart';
import 'package:flutter_store/features/authentication/domain/usecase/logout_usecase.dart';
import 'package:flutter_store/features/authentication/domain/usecase/sendEmailVerification_usecase.dart';
import 'package:flutter_store/features/authentication/domain/usecase/signUp_usecase.dart';

class Injection {
  /// FIREBASE
  final _firebase = Firebase(
    auth: FirebaseAuth.instance,
    firestore: FirebaseFirestore.instance,
  );

  /// STORAGE
  final _localStorage = LocalStorage();

  /// DATASOURCE
  AuthRemoteDatasourceImpl get _remoteDatasource =>
      AuthRemoteDatasourceImpl(_firebase);
  AuthLocalDatasourceImp get _localDatasource =>
      AuthLocalDatasourceImp(_localStorage);

  /// REPOSITORY
  AuthRepositoryImpl get _authRepository =>
      AuthRepositoryImpl(remote: _remoteDatasource, local: _localDatasource);

  /// USECASE
  AuthUsecase get authUsecase => AuthUsecase(_authRepository);
}

/// AUTH USECASE
class AuthUsecase {
  AuthUsecase(this._authRepository);

  final AuthRepository _authRepository;

  SignUpUsecase get signUp => SignUpUsecase(_authRepository);
  SignInUsecase get signIn => SignInUsecase(_authRepository);
  LogOutUsecase get logOut => LogOutUsecase(_authRepository);

  SendEmailVerificationUsecase get sendEmailVerification =>
      SendEmailVerificationUsecase(_authRepository);

  CheckEmailVerificationStatusUsecase get checkEmailVerificationStatus =>
      CheckEmailVerificationStatusUsecase(_authRepository);

  LoadRememberMeUsecase get rememberMe =>
      LoadRememberMeUsecase(_authRepository);

  ForgotPassWordUsecase get forgotPassword =>
      ForgotPassWordUsecase(_authRepository);
}
