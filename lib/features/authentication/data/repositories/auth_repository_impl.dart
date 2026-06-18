import 'package:flutter_store/core/errors/exception_mapper.dart';
import 'package:flutter_store/features/authentication/data/datasource/auth_datasource.dart';
import 'package:flutter_store/features/authentication/domain/entities/remember_me_entity.dart';
import 'package:flutter_store/features/authentication/domain/entities/user_entity.dart';
import 'package:flutter_store/features/authentication/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({required this.remote, required this.local});

  final AuthRemoteDatasource remote;
  final AuthLocalDatasource local;

  @override
  Future<bool> checkEmailVerificationStatus() async {
    try {
      final result = await remote.checkEmailVerificationStatus();
      if (result) {
        await local.saveVerifyEmail(false);
      }
      return result;
    } on Exception catch (e) {
      throw ExceptionMapper.map(e);
    }
  }

  @override
  Future<void> sendEmailVerification() async {
    try {
      await remote.sendEmailVerification();
    } on Exception catch (e) {
      throw ExceptionMapper.map(e);
    }
  }

  @override
  Future<void> signIn({required String email, required String password}) async {
    try {
      await remote.signIn(email: email, password: password);

      await local.saveUserLogin(true);
    } on Exception catch (e) {
      throw ExceptionMapper.map(e);
    }
  }

  @override
  Future<void> forgotPassword(String email) async {
    try {
      await remote.forgotPassword(email);
    } on Exception catch (e) {
      throw ExceptionMapper.map(e);
    }
  }

  @override
  Future<void> logOut() async {
    try {
      await remote.logOut();
      await local.saveUserLogin(false);
    } on Exception catch (e) {
      throw ExceptionMapper.map(e);
    }
  }

  @override
  Future<RememberMeEntity> rememberMe(RememberMeEntity? data) async {
    try {
      if (data != null) {
        /// save to local storage
        await local.saveRememberMe(data.remember);
        await local.saveEmailLogin(data.email);
        await local.savePasswordLogin(data.password);

        return RememberMeEntity(
          remember: data.remember,
          email: data.email,
          password: data.password,
        );
      } else {
        /// Get data in local storage
        final remember = await local.getRememberMe();
        final email = await local.getEmailLogin();
        final password = await local.getPasswordLogin();

        return RememberMeEntity(
          remember: remember,
          email: email,
          password: password,
        );
      }
    } on Exception catch (e) {
      throw ExceptionMapper.map(e);
    }
  }

  @override
  Future<void> signUp(UserEntity request) async {
    try {
      await remote.signUp(request);
      await local.saveVerifyEmail(true);
    } on Exception catch (e) {
      throw ExceptionMapper.map(e);
    }
  }
}
