import 'dart:developer';
import 'dart:io';

import 'package:aafiya_salama/app/constants/api_endpoints.dart';
import 'package:aafiya_salama/app/constants/storage_constants.dart';
import 'package:aafiya_salama/app/router/app_router.dart';
import 'package:aafiya_salama/app/router/app_router.gr.dart';
import 'package:aafiya_salama/app/services/api_services/exceptions/dio_exceptions.dart';
import 'package:aafiya_salama/app/services/api_services/utils/api_logger.dart';
import 'package:aafiya_salama/app/services/local_storage_service.dart';
import 'package:dio/dio.dart';

class ErrorApiInterceptor extends Interceptor {
  ErrorApiInterceptor({required this.dio});

  final Dio dio;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response != null) {
      ApiLogger().logResponse(err.response!);
    } else {
      log('API Error: $err', name: 'ErrorApiInterceptor');
    }

    if (err.requestOptions.path == ApiEndpoints.refreshToken) {
      handler.next(err);
      return;
    }

    if (err.type == DioExceptionType.badResponse &&
        err.response?.statusCode == 401 &&
        err.requestOptions.headers.containsKey('Authorization')) {
      await _clearSessionAndRedirect();
      handler.reject(UnauthorizedException(requestOptions: err.requestOptions));
      return;
    }

    final mapped = switch (err.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.transformTimeout => DeadlineExceededException(
        requestOptions: err.requestOptions,
      ),
      DioExceptionType.cancel => RequestCancelledException(
        requestOptions: err.requestOptions,
      ),
      DioExceptionType.connectionError => NoInternetConnectionException(
        requestOptions: err.requestOptions,
      ),
      DioExceptionType.badResponse => _mapBadResponse(err),
      DioExceptionType.badCertificate || DioExceptionType.unknown =>
        err.error is SocketException
            ? NoInternetConnectionException(requestOptions: err.requestOptions)
            : UnknownErrorException(requestOptions: err.requestOptions),
    };

    handler.reject(mapped);
  }

  DioException _mapBadResponse(DioException err) {
    final data = err.response?.data;
    final serverMessage = data is Map<String, dynamic>
        ? data['message']?.toString()
        : null;

    return switch (err.response?.statusCode) {
      400 => BadRequestException(
        requestOptions: err.requestOptions,
        error: serverMessage,
      ),
      401 => UnauthorizedException(
        requestOptions: err.requestOptions,
        error: serverMessage,
      ),
      403 => ForbiddenException(requestOptions: err.requestOptions),
      404 => NotFoundException(requestOptions: err.requestOptions),
      409 => ConflictException(requestOptions: err.requestOptions),
      429 => TooManyRequestException(requestOptions: err.requestOptions),
      503 => ServiceUnavailableException(requestOptions: err.requestOptions),
      500 => InternalServerErrorException(requestOptions: err.requestOptions),
      _ => UnknownErrorException(
        requestOptions: err.requestOptions,
        response: err.response,
        error: serverMessage,
      ),
    };
  }

  Future<void> _clearSessionAndRedirect() async {
    await LocalStorage.remove(StorageKey.accessToken);
    await LocalStorage.remove(StorageKey.refreshToken);
    await AppRouter.instance.replaceAll([const SplashRoute()]);
  }
}
