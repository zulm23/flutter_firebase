import 'package:flutter_store/app/injection.dart';
import 'package:flutter_store/app/router/route_name.dart';
import 'package:flutter_store/core/providers/go_router/go_router_provider.dart';
import 'package:flutter_store/features/authentication/domain/entities/user_entity.dart';
import 'package:flutter_store/features/authentication/presentation/providers/auth/auth_ui_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_provider.g.dart';

@riverpod
class AuthNotifier extends _$AuthNotifier {
  late AuthUsecase _authUsecase;
  @override
  Future<void> build() async {
    _authUsecase = Injection().authUsecase;
    return;
  }

  /// LOGIN
  Future<void> signIn({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    state = AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _authUsecase.signIn(email: email, password: password);
      await ref
          .read(authUiProvider.notifier)
          .saveRememberMe(rememberMe, email, password);
      ref.read(routerProvider).go(RouteName.navigation_menu);
    });
  }

  Future<void> forgotPassword(String email) async {
    state = AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _authUsecase.forgotPassword(email);
    });
  }

  Future<void> logOut() async {
    state = AsyncLoading();
    await AsyncValue.guard(() async {
      await _authUsecase.logOut();
    });
  }

  Future<void> signUp(UserEntity user) async {
    state = AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _authUsecase.signUp(user);
    });
  }

  Future<bool> checkEmailVerificationStatus() async {
    // state = AsyncLoading();
    // late bool result;
    // state = await AsyncValue.guard(() async {
    //   result = await _authUsecase.checkEmailVerificationStatus();
    // });
    return await _authUsecase.checkEmailVerificationStatus();
  }

  Future<void> sendEmailVerification() async {
    // state = AsyncLoading();
    // state = await AsyncValue.guard(() async {
    // });
    await _authUsecase.sendEmailVerification();
  }
}
