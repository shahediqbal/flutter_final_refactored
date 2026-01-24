import 'package:dio/dio.dart';
import '../../logger/app_logger.dart';

/// Logging interceptor for Dio
class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    AppLogger.info(
      'API Request: ${options.method} ${options.path}',
      extra: {
        'url': options.baseUrl + options.path,
        'method': options.method,
        'headers': options.headers,
        'body': options.data,
      },
    );
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    AppLogger.info(
      'API Response: ${response.statusCode} ${response.requestOptions.path}',
      extra: {
        'status_code': response.statusCode,
        'data': response.data,
      },
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    AppLogger.error(
      'API Error: ${err.message}',
      error: err,
      extra: {
        'type': err.type.toString(),
        'status_code': err.response?.statusCode,
        'path': err.requestOptions.path,
      },
    );
    handler.next(err);
  }
}
