import 'package:flutter_store/core/errors/failure.dart';
import 'package:flutter_store/features/authentication/domain/repositories/auth_repository.dart';

class LogOutUsecase {
  LogOutUsecase(this._authRepository);
  final AuthRepository _authRepository;

  Future<void> call() async {
    try {
      return await _authRepository.logOut();
    } on Failure catch (e) {
      throw e.message;
    }
  }
}
