import 'package:dio/dio.dart';

/// Error interceptor for handling API errors
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Pass error through - will be handled at repository level
    handler.next(err);
  }
}
