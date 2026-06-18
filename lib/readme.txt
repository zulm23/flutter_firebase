Struktur ini mengikuti prinsip:

Presentation → UI, state management
Domain → business logic murni
Data → API, repository implementation
Core → reusable/global code
Feature-first architecture → modular per fitur
lib/
│── main.dart
│── app.dart
│
├── core/
│   ├── constants/
│   │   ├── api_constant.dart
│   │   ├── app_constant.dart
│   │   └── storage_key.dart
│   │
│   ├── network/
│   │   ├── dio_client.dart
│   │   ├── dio_interceptor.dart
│   │   ├── network_exception.dart
│   │   └── api_response.dart
│   │
│   ├── router/
│   │   ├── app_router.dart
│   │   ├── route_name.dart
│   │   └── route_guard.dart
│   │
│   ├── storage/
│   │   ├── shared_pref_service.dart
│   │   └── secure_storage_service.dart
│   │
│   ├── extensions/
│   │   ├── context_extension.dart
│   │   ├── string_extension.dart
│   │   └── datetime_extension.dart
│   │
│   ├── theme/
│   │   ├── app_color.dart
│   │   ├── app_theme.dart
│   │   └── text_style.dart
│   │
│   ├── utils/
│   │   ├── logger.dart
│   │   ├── validator.dart
│   │   └── debounce.dart
│   │
│   ├── errors/
│   │   ├── failure.dart
│   │   └── exception.dart
│   │
│   └── providers/
│       ├── dio_provider.dart
│       └── router_provider.dart
│
├── shared/
│   ├── widgets/
│   │   ├── app_button.dart
│   │   ├── app_textfield.dart
│   │   ├── app_loading.dart
│   │   └── app_dialog.dart
│   │
│   ├── models/
│   └── services/
│
├── features/
│   │
│   ├── auth/
│   │   ├── data/
│   │   │   ├── datasource/
│   │   │   │   ├── auth_remote_datasource.dart
│   │   │   │   └── auth_remote_datasource_impl.dart
│   │   │   │
│   │   │   ├── dto/
│   │   │   │   ├── login_request.dart
│   │   │   │   └── login_response.dart
│   │   │   │
│   │   │   ├── mapper/
│   │   │   │   └── auth_mapper.dart
│   │   │   │
│   │   │   └── repositories/
│   │   │       └── auth_repository_impl.dart
│   │   │
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── user_entity.dart
│   │   │   │
│   │   │   ├── repositories/
│   │   │   │   └── auth_repository.dart
│   │   │   │
│   │   │   └── usecases/
│   │   │       ├── login_usecase.dart
│   │   │       └── logout_usecase.dart
│   │   │
│   │   └── presentation/
│   │       ├── pages/
│   │       │   ├── login_page.dart
│   │       │   └── register_page.dart
│   │       │
│   │       ├── providers/
│   │       │   ├── auth_provider.dart
│   │       │   └── auth_notifier.dart
│   │       │
│   │       ├── state/
│   │       │   └── auth_state.dart
│   │       │
│   │       └── widgets/
│   │           └── login_form.dart
│   │
│   └── dashboard/
│       ├── data/
│       ├── domain/
│       └── presentation/
│
└── gen/
    └── assets.gen.dart
Penjelasan per layer
1. core/

Global reusable.

Contoh:

dio_client.dart → konfigurasi Dio
app_router.dart → konfigurasi GoRouter
failure.dart → error abstraction
theme/ → global theme
2. shared/

Komponen reusable lintas fitur.

Misalnya:

AppButton
AppTextField
reusable dialog
reusable model

Kalau dipakai lebih dari 1 feature → taruh di sini.

3. features/

Ini inti clean architecture.

Setiap fitur punya 3 layer:

feature/
├── data/
├── domain/
└── presentation/
Layer Detail
A. data/

Implementasi nyata.

Contoh:

data/
├── datasource/
├── dto/
├── mapper/
└── repositories/
datasource

Komunikasi API/local db.

abstract class AuthRemoteDatasource {
  Future<LoginResponse> login(
    LoginRequest request,
  );
}

Implementation:

class AuthRemoteDatasourceImpl
    implements AuthRemoteDatasource {

  final Dio dio;

  AuthRemoteDatasourceImpl(this.dio);

  @override
  Future<LoginResponse> login(
    LoginRequest request,
  ) async {
    final response = await dio.post(
      '/login',
      data: request.toJson(),
    );

    return LoginResponse.fromJson(
      response.data,
    );
  }
}
dto

Model API pakai Freezed

Contoh:

@freezed
class LoginResponse with _$LoginResponse {
  const factory LoginResponse({
    required String token,
    required String name,
  }) = _LoginResponse;

  factory LoginResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$LoginResponseFromJson(json);
}
mapper

Konversi DTO → Entity

extension AuthMapper
    on LoginResponse {

  UserEntity toEntity() {
    return UserEntity(
      name: name,
      token: token,
    );
  }
}
B. domain/

Pure business logic.

Tidak boleh import Flutter/Dio.

entity

Model bisnis.

class UserEntity {
  final String token;
  final String name;

  const UserEntity({
    required this.token,
    required this.name,
  });
}
repository abstraction
abstract class AuthRepository {
  Future<UserEntity> login(
    String email,
    String password,
  );
}
usecase
class LoginUsecase {
  final AuthRepository repository;

  LoginUsecase(this.repository);

  Future<UserEntity> call(
    String email,
    String password,
  ) {
    return repository.login(
      email,
      password,
    );
  }
}
C. presentation/

UI + Riverpod.

presentation/
├── pages/
├── providers/
├── state/
└── widgets/
state pakai Freezed
@freezed
class AuthState with _$AuthState {
  const factory AuthState({
    @Default(false) bool isLoading,
    String? error,
    UserEntity? user,
  }) = _AuthState;
}
Riverpod Generator
@riverpod
class AuthNotifier
    extends _$AuthNotifier {

  @override
  AuthState build() {
    return const AuthState();
  }

  Future<void> login(
    String email,
    String password,
  ) async {

    state = state.copyWith(
      isLoading: true,
    );

    try {
      final user =
          await ref
          .read(loginUsecaseProvider)
          .call(email, password);

      state = state.copyWith(
        user: user,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        error: e.toString(),
        isLoading: false,
      );
    }
  }
}
Struktur Provider Injection

Supaya dependency injection rapi:

features/
└── auth/
    └── di/
        └── auth_injection.dart

Contoh:

@riverpod
AuthRemoteDatasource
authDatasource(
  Ref ref,
) {
  return AuthRemoteDatasourceImpl(
    ref.watch(dioProvider),
  );
}

@riverpod
AuthRepository authRepository(
  Ref ref,
) {
  return AuthRepositoryImpl(
    ref.watch(authDatasourceProvider),
  );
}

@riverpod
LoginUsecase loginUsecase(
  Ref ref,
) {
  return LoginUsecase(
    ref.watch(authRepositoryProvider),
  );
}

Ini jauh lebih clean dibanding semua provider dicampur.

GoRouter Structure

core/router/app_router.dart

final router = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (_, __) =>
          const LoginPage(),
    ),
    GoRoute(
      path: '/dashboard',
      builder: (_, __) =>
          const DashboardPage(),
    ),
  ],
);

Pisahkan route per feature:

router/
├── app_router.dart
├── auth_route.dart
└── dashboard_route.dart

Lebih scalable.

Recommended Packages

Di pubspec.yaml

dependencies:
  flutter:
    sdk: flutter

  flutter_riverpod:
  riverpod_annotation:
  go_router:
  dio:
  freezed_annotation:
  json_annotation:

dev_dependencies:
  build_runner:
  riverpod_generator:
  freezed:
  json_serializable:

Command generator:

dart run build_runner watch -d

atau

flutter pub run build_runner build --delete-conflicting-outputs