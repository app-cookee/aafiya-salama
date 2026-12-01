import 'package:aafiya_salama/app/constants/storage_constants.dart';
import 'package:aafiya_salama/app/services/api_services/environment/env_config.dart';
import 'package:aafiya_salama/app/services/api_services/utils/api_logger.dart';
import 'package:aafiya_salama/app/services/local_storage_service.dart';
import 'package:dio/dio.dart';

class ProfileApiInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final accessToken = LocalStorage.getString(StorageKey.accessToken);
    if (accessToken == null || accessToken.isEmpty) {
      handler.reject(DioException(requestOptions: options), true);
      return;
    }

    options.headers['Authorization'] = 'Bearer $accessToken';
    if (EnvConfiguration.current.validToken.isNotEmpty) {
      options.headers['Tokenvalid'] = EnvConfiguration.current.validToken;
    }
    options.headers.putIfAbsent('Accept', () => 'application/json');
    if (options.data is! FormData && options.contentType == null) {
      options.headers.putIfAbsent('Content-Type', () => 'application/json');
    }
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    super.onResponse(response, handler);
    ApiLogger().logResponse(response);
  }
}
