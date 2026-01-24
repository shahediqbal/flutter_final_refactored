import 'package:dio/dio.dart';

/// Auth interceptor for adding token to requests
class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Token will be added by storage service when available
    // For now, just pass through
    handler.next(options);
  }
}
