import 'package:dio/dio.dart';
import 'package:flutter_store/core/errors/exception.dart';

abstract final class DioExceptionMapper {
  DioExceptionMapper._();

  static AppException map(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const TimeoutException();

      case DioExceptionType.connectionError:
        return const NetworkException();

      case DioExceptionType.badResponse:
        return _handleStatusCode(e.response?.statusCode, e.response?.data);

      case DioExceptionType.cancel:
        return const UnknownException('Request dibatalkan');

      default:
        return const UnknownException();
    }
  }

  static AppException _handleStatusCode(int? statusCode, dynamic data) {
    final message = data?['message']?.toString();

    switch (statusCode) {
      case 400:
        return ValidationException(message ?? 'Bad Request');

      case 401:
        return UnauthorizedException(message ?? 'Unauthorized');

      case 403:
        return ForbiddenException(message ?? 'Forbidden');

      case 404:
        return NotFoundException(message ?? 'Data tidak ditemukan');

      case 500:
      case 502:
      case 503:
        return ServerException(message ?? 'Server Error');

      default:
        return UnknownException(message ?? 'Unknown error');
    }
  }
}
