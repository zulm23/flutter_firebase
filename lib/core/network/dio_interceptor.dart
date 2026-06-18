import 'dart:developer';

import 'package:dio/dio.dart';

import '../constants/api_constant.dart';
import '../constants/storage_key.dart';
import '../storage/secure_storage_service.dart';

class DioInterceptor extends Interceptor {
  final SecureStorageService secureStorage;

  DioInterceptor(this.secureStorage);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await secureStorage.read(StorageKey.accessToken);

    if (token != null && token.isNotEmpty) {
      options.headers[ApiConstant.authorization] =
          '${ApiConstant.bearer} $token';
    }

    log('''
[REQUEST]
PATH: ${options.path}
METHOD: ${options.method}
BODY: ${options.data}
''');

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    log('''
[RESPONSE]
STATUS: ${response.statusCode}
DATA: ${response.data}
''');

    handler.next(response);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    log('''
[ERROR]
STATUS: ${err.response?.statusCode}
MESSAGE: ${err.message}
''');

    /// auto logout jika token expired
    if (err.response?.statusCode == 401) {
      await secureStorage.delete(StorageKey.accessToken);
    }

    handler.next(err);
  }
}
