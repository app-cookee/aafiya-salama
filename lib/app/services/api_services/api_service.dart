import 'package:aafiya_salama/app/services/api_services/environment/env_config.dart';
import 'package:aafiya_salama/app/services/api_services/interceptors/error_api_interceptor.dart';
import 'package:aafiya_salama/app/services/api_services/interceptors/general_api_interceptor.dart';
import 'package:aafiya_salama/app/services/api_services/interceptors/profile_api_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class Api {
  Api() : profile = _createProfileDio(), general = _createGeneralDio();

  final Dio profile;
  final Dio general;

  static Dio _createProfileDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: EnvConfiguration.current.baseUrl,
        receiveTimeout: const Duration(seconds: 30),
        connectTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
      ),
    );
    dio.interceptors.addAll([
      ProfileApiInterceptor(),
      ErrorApiInterceptor(dio: dio),
    ]);
    return dio;
  }

  static Dio _createGeneralDio() {
    final dio = Dio(
      BaseOptions(
        headers: {
          if (EnvConfiguration.current.validToken.isNotEmpty)
            'Tokenvalid': EnvConfiguration.current.validToken,
        },
        baseUrl: EnvConfiguration.current.baseUrl,
        receiveTimeout: const Duration(seconds: 30),
        connectTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
      ),
    );
    dio.interceptors.addAll([
      GeneralApiInterceptor(),
      ErrorApiInterceptor(dio: dio),
    ]);
    return dio;
  }
}
