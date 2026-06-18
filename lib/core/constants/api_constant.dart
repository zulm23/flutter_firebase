abstract final class ApiConstant {
  ApiConstant._();

  /// Base URL
  static const String baseUrl = 'https://api.domainanda.com/api/v1';

  /// Timeout
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

  /// Header Key
  static const String authorization = 'Authorization';
  static const String bearer = 'Bearer';

  /// Headers
  static const String contentType = 'application/json';
  static const String accept = 'application/json';

  /// Auth endpoint
  // static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh-token';

  /// User endpoint di set di route core/router
  // static const String profile = '/user/profile';
  static const String updateProfile = '/user/update';

  /// Student endpoint (contoh PPDB)
  static const String students = '/students';
  static const String studentDetail = '/students/detail';

  
}
