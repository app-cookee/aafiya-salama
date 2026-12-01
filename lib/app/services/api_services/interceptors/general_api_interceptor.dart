import 'package:aafiya_salama/app/services/api_services/utils/api_logger.dart';
import 'package:dio/dio.dart';

class GeneralApiInterceptor extends Interceptor {
  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    super.onResponse(response, handler);
    ApiLogger().logResponse(response);
  }
}
