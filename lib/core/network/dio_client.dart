import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../constants/api_constant.dart';
import '../storage/secure_storage_service.dart';
import 'dio_interceptor.dart';

part 'dio_client.g.dart';

@riverpod
Dio dio(Ref ref) {
  final secureStorage = SecureStorageService();

  final dio = Dio(
    BaseOptions(
      baseUrl: ApiConstant.baseUrl,

      connectTimeout: ApiConstant.connectTimeout,

      receiveTimeout: ApiConstant.receiveTimeout,

      sendTimeout: ApiConstant.sendTimeout,

      headers: {
        Headers.contentTypeHeader: ApiConstant.contentType,
        Headers.acceptHeader: ApiConstant.accept,
      },
    ),
  );

  dio.interceptors.add(DioInterceptor(secureStorage));

  return dio;
}
