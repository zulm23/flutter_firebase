import 'package:flutter_store/features/authentication/data/dto/signup/signup_dto.dart';
import 'package:flutter_store/features/authentication/domain/entities/user_entity.dart';

/// digunakan Repository Implementation
extension UserModelMapper on SignUpDTO {
  UserEntity toEntity() {
    return UserEntity(
      username: username,
      firstName: firstName,
      lastName: lastName,
      password: password,
      email: email,
      phoneNumber: phoneNumber,
      id: id,
      profilePicture: profilePicture,
    );
  }
}

// extension LoginResponseMapper on LoginResponseDto {
//   AuthEntity toEntity() {
//     return AuthEntity(
//       accessToken: data.accessToken,
//       refreshToken: data.refreshToken,
//       user: data.toEntity(),
//     );
//   }
// }
