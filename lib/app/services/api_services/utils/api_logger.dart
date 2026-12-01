import 'dart:developer';

import 'package:dio/dio.dart';

class ApiLogger {
  void logResponse(Response<dynamic> response) {
    log(
      '[${response.statusCode}] ${response.requestOptions.method} ${response.requestOptions.uri}',
      name: 'API',
    );
  }
}
