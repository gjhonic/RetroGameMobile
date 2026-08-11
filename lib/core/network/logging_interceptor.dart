import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Логирует запросы/ответы Dio в консоль. Активен только в debug-режиме.
class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      final buffer = StringBuffer()
        ..writeln('➡️  ${options.method} ${options.uri}');
      if (options.queryParameters.isNotEmpty) {
        buffer.writeln('    query: ${options.queryParameters}');
      }
      if (options.data != null) {
        buffer.writeln('    body: ${options.data}');
      }
      debugPrint(buffer.toString().trimRight());
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      final request = response.requestOptions;
      debugPrint(
        '✅ ${response.statusCode} ${request.method} ${request.uri}\n'
        '    response: ${response.data}',
      );
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      final request = err.requestOptions;
      debugPrint(
        '❌ ${err.response?.statusCode} ${request.method} ${request.uri}\n'
        '    error: ${err.message}\n'
        '    response: ${err.response?.data}',
      );
    }
    handler.next(err);
  }
}
