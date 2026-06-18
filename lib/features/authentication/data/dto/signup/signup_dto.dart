import 'package:freezed_annotation/freezed_annotation.dart';

part 'signup_dto.freezed.dart';
part 'signup_dto.g.dart';

@freezed
abstract class SignUpDTO with _$SignUpDTO {
  const factory SignUpDTO({
    required String username,
    required String firstName,
    required String lastName,
    required String password,
    required String email,
    required String phoneNumber,
    required String id,
    required String profilePicture,
  }) = _SignUpDTO;

  factory SignUpDTO.fromJson(Map<String, dynamic> json) =>
      _$SignUpDTOFromJson(json);
}
