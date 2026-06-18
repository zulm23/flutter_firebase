Berikut contoh implementasi datasource layer untuk:

features/auth/data/datasource/
├── auth_remote_datasource.dart
└── auth_remote_datasource_impl.dart

Kita buat skenario login API menggunakan:

Dio
Riverpod Generator
Freezed
Clean Architecture

Misalnya response API:

{
  "success": true,
  "message": "Login berhasil",
  "data": {
    "id": "1",
    "name": "Bang Cakep",
    "email": "admin@mail.com",
    "access_token": "xxx",
    "refresh_token": "yyy"
  }
}

Struktur auth:

features/
└── auth/
    ├── data/
    │   ├── datasource/
    │   │   ├── auth_remote_datasource.dart
    │   │   └── auth_remote_datasource_impl.dart
    │   │
    │   ├── dto/
    │   │   ├── login_request_dto.dart
    │   │   └── user_dto.dart
    │   │
    │   └── repository/
    │
    ├── domain/
    └── presentation/
1. auth_remote_datasource.dart

Tujuan:

Sebagai contract/interface datasource.

Lokasi:

lib/features/auth/data/datasource/auth_remote_datasource.dart

Isi:

import '../../../../feature/auth/data/dto/login_request_dto.dart';
import '../../../../feature/auth/data/dto/user_dto.dart';

abstract interface class
    AuthRemoteDatasource {

  /// Login
  Future<UserDto> login(
    LoginRequestDto request,
  );

  /// Logout
  Future<void> logout();

  /// Get Profile
  Future<UserDto> getProfile();
}

Kenapa pakai interface?

Agar repository tidak tahu implementasi.

Nanti bisa ganti:

REST API
GraphQL
Firebase
Mock API

tanpa ubah repository.

2. auth_remote_datasource_impl.dart

Lokasi:

lib/features/auth/data/datasource/auth_remote_datasource_impl.dart

Isi:

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/api_constant.dart';
import '../../../../core/errors/exception.dart';
import '../../../../core/network/network_exception.dart';
import '../../../../core/providers/dio_provider.dart';
import '../../../../core/utils/logger.dart';

import '../../../../feature/auth/data/dto/login_request_dto.dart';
import '../../../../feature/auth/data/dto/user_dto.dart';
import 'auth_remote_datasource.dart';

part '../../../../feature/auth/data/datasource/auth_remote_datasource_impl.g.dart';

class AuthRemoteDatasourceImpl
    implements AuthRemoteDatasource {

  AuthRemoteDatasourceImpl(
    this._dio,
  );

  final Dio _dio;

  @override
  Future<UserDto> login(
    LoginRequestDto request,
  ) async {

    try {

      final response =
          await _dio.post(
        ApiConstant.login,

        data: request.toJson(),
      );

      AppLogger.info(
        response.data,
      );

      final data =
          response.data['data'];

      return UserDto
          .fromJson(data);

    } on DioException catch (e) {

      throw NetworkException
          .fromDioException(e);

    } catch (e) {

      AppLogger.error(
        'Login Error',
        error: e,
      );

      throw const UnknownException(
        'Gagal login',
      );
    }
  }

  @override
  Future<void> logout()
      async {

    try {

      await _dio.post(
        ApiConstant.logout,
      );

    } on DioException catch (e) {

      throw NetworkException
          .fromDioException(e);
    }
  }

  @override
  Future<UserDto>
      getProfile() async {

    try {

      final response =
          await _dio.get(
        ApiConstant.profile,
      );

      return UserDto
          .fromJson(
        response.data['data'],
      );

    } on DioException catch (e) {

      throw NetworkException
          .fromDioException(e);

    } catch (_) {

      throw const ServerException(
        'Gagal mengambil profile',
      );
    }
  }
}
Provider datasource

Karena pakai Riverpod Generator.

Tambahkan di bawah file:

@riverpod
AuthRemoteDatasource
authRemoteDatasource(
  Ref ref,
) {

  return AuthRemoteDatasourceImpl(
    ref.watch(
      dioClientProvider,
    ),
  );
}

Full file akhir:

auth_remote_datasource_impl.dart

berisi:

implementation
provider riverpod
Contoh DTO
login_request_dto.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part '../../../../feature/auth/data/datasource/login_request_dto.freezed.dart';
part '../../../../feature/auth/data/datasource/login_request_dto.g.dart';

@freezed
class LoginRequestDto
    with _$LoginRequestDto {

  const factory
      LoginRequestDto({
    required String email,
    required String password,
  }) = _LoginRequestDto;

  factory LoginRequestDto
      .fromJson(
    Map<String, dynamic> json,
  ) =>
          _$LoginRequestDtoFromJson(
            json,
          );
}
user_dto.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part '../../../../feature/auth/data/datasource/user_dto.freezed.dart';
part '../../../../feature/auth/data/datasource/user_dto.g.dart';

@freezed
class UserDto with _$UserDto {
  const UserDto._();

  const factory UserDto({
    String? id,
    String? name,
    String? email,

    @JsonKey(
      name: 'access_token',
    )
    String? accessToken,

    @JsonKey(
      name: 'refresh_token',
    )
    String? refreshToken,
  }) = _UserDto;

  factory UserDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$UserDtoFromJson(json);
}
Repository memakai datasource

Contoh:

class AuthRepositoryImpl
    implements AuthRepository {

  final AuthRemoteDatasource
      _remote;

  AuthRepositoryImpl(
    this._remote,
  );

  @override
  Future<Either<
      Failure,
      UserEntity>> login(
    String email,
    String password,
  ) async {

    try {

      final result =
          await _remote.login(
        LoginRequestDto(
          email: email,
          password:
              password,
        ),
      );

      return Right(
        result.toEntity(),
      );

    } on AppException catch (e) {

      return Left(
        ServerFailure(
          e.message,
        ),
      );
    }
  }
}
Alur clean architecture
UI
↓
Notifier
↓
Repository
↓
Datasource
↓
Dio API

Repository tidak tahu Dio.

UI tidak tahu API.

Semua dipisah.

Best Practice

Biasanya datasource dipisah:

datasource/
├── auth_remote_datasource.dart
├── auth_remote_datasource_impl.dart
└── auth_local_datasource.dart
remote

API server

local

cache/local DB/shared pref

Contoh:

login cache
remember me
offline profile

Ini pola yang umum dipakai pada aplikasi besar seperti ERP, PPDB, POS, LMS, e-commerce.