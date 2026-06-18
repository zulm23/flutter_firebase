import 'exception.dart';
import 'failure.dart';

/*
Contoh Repository Implementation

Misalnya:

auth_repository_impl.dart
class AuthRepositoryImpl implements AuthRepository {

  final AuthRemoteDatasource remoteDatasource;

  AuthRepositoryImpl( this.remoteDatasource );

  @override
  Future<Either<Failure,
      UserEntity>> login(
    String email,
    String password,
  ) async {

    try {

      final result =
          await remoteDatasource
              .login(
        email,
        password,
      );

      return Right(
        result.toEntity(),
      );

    } on Exception catch (e) {

      return Left(
        ExceptionMapper.map(e),
      );
    }
  }
}

Riverpod Notifier
Future<void> login() async {

  final result =
      await repository.login(
    email,
    password,
  );

  result.fold(
    (failure) {

      state = state.copyWith(
        error:
            failure.message,
      );
    },
    (user) {

      state = state.copyWith(
        user: user,
      );
    },
  );
}

UI
ref.listen(
  authNotifierProvider,
  (_, next) {

    if (next.error != null) {

      context.showSnackBar(
        next.error!,
      );
    }
  },
);
*/

abstract final class ExceptionMapper {
  ExceptionMapper._();

  static Failure map(Exception exception) {
    return switch (exception) {
      ServerException(:final message) => ServerFailure(message),
      ValidationException(:final message) => ValidationFailure(message),
      UnauthorizedException(:final message) => UnauthorizedFailure(message),
      NetworkException(:final message) => NetworkFailure(message),
      TimeoutException(:final message) => TimeoutFailure(message),
      CacheException(:final message) => CacheFailure(message),
      DatabaseException(:final message) => DatabaseFailure(message),
      //firebase auth
      
      _ => UnknownFailure(exception.toString()),
    };
  }
}
