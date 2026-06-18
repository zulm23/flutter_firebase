Dalam arsitektur Clean Architecture Flutter, folder:

shared/
└── model/

biasanya digunakan untuk model yang dipakai bersama lintas feature (cross-feature reusable model).

Artinya model ini tidak milik satu feature tertentu, tapi dipakai di banyak module.

Contoh struktur:

lib/
├── shared/
│   └── model/
│       ├── pagination_model.dart
│       ├── meta_model.dart
│       ├── api_response_model.dart
│       ├── dropdown_item_model.dart
│       ├── user_session_model.dart
│       └── permission_model.dart
│
└── features/
    ├── auth/
    ├── student/
    ├── teacher/
    └── profile/
Kapan model masuk shared/model?

Masuk ke shared/model jika:

1. Dipakai banyak feature

Contoh:

Student Feature
Teacher Feature
Payment Feature

semuanya pakai pagination response.

Maka:

✅

shared/model/pagination_model.dart

bukan:

❌

features/student/data/model/
pagination_model.dart
2. Generic model reusable

Contoh:

DropdownItem
Pagination
ApiResponse
FilterOption

Karena generic.

3. Tidak mengandung business logic spesifik feature

Misalnya:

StudentModel

punya:

nisn
kelas
orang_tua

Ini spesifik student.

Maka:

✅ masuk feature

features/student/data/model/
student_model.dart
Contoh model yang cocok di shared/model
1. pagination_model.dart

Sangat sering dipakai.

Contoh response API:

{
  "data": [],
  "meta": {
    "page": 1,
    "limit": 10,
    "total": 100,
    "lastPage": 10
  }
}

File:

shared/model/pagination_model.dart

Contoh isi:

import 'package:freezed_annotation/freezed_annotation.dart';

part 'pagination_model.freezed.dart';
part 'pagination_model.g.dart';

@freezed
class PaginationModel
    with _$PaginationModel {

  const factory PaginationModel({
    @Default(1)
    int page,

    @Default(10)
    int limit,

    @Default(0)
    int total,

    @JsonKey(
      name: 'last_page',
    )
    @Default(1)
    int lastPage,
  }) = _PaginationModel;

  factory PaginationModel
      .fromJson(
    Map<String, dynamic> json,
  ) =>
          _$PaginationModelFromJson(
            json,
          );
}
2. api_response_model.dart

Generic API wrapper.

File:

shared/model/api_response_model.dart

Isi:

import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_response_model.freezed.dart';
part 'api_response_model.g.dart';

@freezed
class ApiResponseModel<T>
    with _$ApiResponseModel<T> {

  const factory ApiResponseModel({
    bool? success,

    String? message,

    T? data,
  }) = _ApiResponseModel<T>;

  factory ApiResponseModel
      .fromJson(
    Map<String, dynamic> json,
    T Function(Object?)
        fromJsonT,
  ) =>
          _$ApiResponseModelFromJson(
            json,
            fromJsonT,
          );
}

Dipakai di semua feature:

Auth
Student
Teacher
Payment
3. dropdown_item_model.dart

Sangat sering dipakai untuk dropdown.

File:

shared/model/dropdown_item_model.dart

Isi:

import 'package:freezed_annotation/freezed_annotation.dart';

part 'dropdown_item_model.freezed.dart';

@freezed
class DropdownItemModel
    with _$DropdownItemModel {

  const factory DropdownItemModel({
    required String label,
    required String value,
  }) = _DropdownItemModel;
}

Contoh:

[
  DropdownItemModel(
    label: 'Laki-Laki',
    value: 'L',
  ),
]

Dipakai banyak screen.

4. user_session_model.dart

Untuk simpan session login.

File:

shared/model/user_session_model.dart

Isi:

import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_session_model.freezed.dart';
part 'user_session_model.g.dart';

@freezed
class UserSessionModel
    with _$UserSessionModel {

  const factory UserSessionModel({
    String? id,
    String? name,
    String? email,
    String? accessToken,
    String? refreshToken,
  }) = _UserSessionModel;

  factory UserSessionModel
      .fromJson(
    Map<String, dynamic> json,
  ) =>
          _$UserSessionModelFromJson(
            json,
          );
}

Dipakai:

Auth
Profile
Dashboard
5. meta_model.dart

Metadata API.

File:

shared/model/meta_model.dart

Isi:

import 'package:freezed_annotation/freezed_annotation.dart';

part 'meta_model.freezed.dart';
part 'meta_model.g.dart';

@freezed
class MetaModel
    with _$MetaModel {

  const factory MetaModel({
    bool? success,
    String? message,
    int? code,
  }) = _MetaModel;

  factory MetaModel.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$MetaModelFromJson(
        json,
      );
}
Bedanya dengan feature model?
Feature-specific model
features/student/
└── data/model/
    └── student_model.dart

Hanya milik student.

Shared model
shared/model/

Reusable semua feature.

Rule penting

Masuk shared/model jika:

reusable ≥ 2 feature

Kalau cuma dipakai satu feature:

❌ jangan dipindah ke shared

Karena nanti jadi God Folder.

Contoh PPDB (Penerimaan Siswa Baru)

Yang cocok masuk shared:

shared/model/
├── api_response_model.dart
├── pagination_model.dart
├── dropdown_item_model.dart
├── province_model.dart
├── city_model.dart
└── user_session_model.dart

Karena dipakai:

auth
student
payment
setting
profile

Yang tetap di feature:

features/student/
└── data/model/
    ├── student_model.dart
    ├── parent_model.dart
    └── registration_model.dart

karena spesifik domain student/ppdb.

Rule sederhana

Reusable → shared/
Business-specific → features/