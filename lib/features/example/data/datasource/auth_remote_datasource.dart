// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter_store/core/errors/exception.dart';
// import 'package:flutter_store/core/utils/logger.dart';
// import 'package:flutter_store/features/auth/data/dto/login_request/login_request_dto.dart';
// import 'package:flutter_store/features/auth/data/model/user/user_dto.dart';

// abstract interface class AuthRemoteDatasource {
//   /// Login
//   Future<UserModel> login(LoginRequestDto request);

//   /// Logout
//   Future<void> logout();

//   /// Get Profile
//   Future<UserModel> getProfile();
// }

// class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
//   AuthRemoteDatasourceImpl(this._firebaseAuth);

//   final FirebaseAuth _firebaseAuth;

//   @override
//   Future<UserModel> login(LoginRequestDto request) async {
//     try {
//       final response = await _firebaseAuth.signInWithEmailAndPassword(
//         email: request.email,
//         password: request.password,
//       );

//       AppLogger.info(response.user);

//       // final data = response.data['data'];

//       return UserModel(
//         id: response.user!.uid,
//         email: response.user!.email!,
//         // name: response.user!.displayName!,
//         username: '',
//         firstName: '',
//         lastName: '',
//         password: '',
//         phoneNumber: '',
//         profilePicture: '',
//       );
//       // } on DioException catch (e) {
//       // throw NetworkException.fromDio(e);
//     } catch (e) {
//       AppLogger.error('Login Error', error: e);

//       throw const UnknownException('Gagal login');
//     }
//   }

//   @override
//   Future<void> logout() async {
//     await _firebaseAuth.signOut();
//     // try {
//     // } on DioException catch (_) {
//     //   // throw NetworkException.fromDio(e);
//     // }
//   }

//   @override
//   Future<UserModel> getProfile() async {
//     try {
//       final response = await _firebaseAuth.currentUser;

//       return UserModel(
//         id: response!.uid,
//         email: response.email!,
//         // name: response.user!.displayName!,
//         username: '',
//         firstName: '',
//         lastName: '',
//         password: '',
//         phoneNumber: '',
//         profilePicture: '',
//       );
//       // } on DioException catch (_) {
//       // throw NetworkException.fromDio(e);
//     } catch (_) {
//       throw const UnknownException('Gagal mengambil profile ');
//     }
//   }
// }
