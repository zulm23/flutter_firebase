import 'package:flutter_store/core/errors/failure.dart';
import 'package:flutter_store/features/authentication/domain/entities/remember_me_entity.dart';
import 'package:flutter_store/features/authentication/domain/repositories/auth_repository.dart';

class LoadRememberMeUsecase {
  final AuthRepository authRepository;

  LoadRememberMeUsecase(this.authRepository);

  Future<RememberMeEntity> call(RememberMeEntity? data) async {
    try {
    return await authRepository.rememberMe(data);
    } on Failure catch (e) {
      throw e.message;
    }
  }
}
