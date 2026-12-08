import 'package:dio/dio.dart';

import '../config/env.dart';
import '../storage/token_storage.dart';
import 'interceptors.dart';

/// Builds the app's Dio: base URL, timeouts and the interceptor chain
/// (auth → retry → error mapping).
Dio createDio({
  required Env env,
  required TokenStorage tokens,
  HttpClientAdapter? adapter,
  void Function()? onUnauthorized,
  int maxRetries = 3,
  Duration retryBaseDelay = const Duration(milliseconds: 400),
  Future<void> Function(Duration)? retrySleep,
}) {
  final dio = Dio(BaseOptions(
    baseUrl: env.baseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    sendTimeout: const Duration(seconds: 10),
    contentType: Headers.jsonContentType,
    responseType: ResponseType.json,
  ));
  if (adapter != null) dio.httpClientAdapter = adapter;
  dio.interceptors.addAll([
    AuthInterceptor(tokens),
    RetryInterceptor(
      dio: dio,
      maxRetries: maxRetries,
      baseDelay: retryBaseDelay,
      sleep: retrySleep,
    ),
    ErrorMappingInterceptor(onUnauthorized: onUnauthorized),
  ]);
  return dio;
}
