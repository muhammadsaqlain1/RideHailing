import 'dart:async';
import 'dart:math' as math;

import 'package:dio/dio.dart';

import '../storage/token_storage.dart';
import 'error_mapper.dart';

const idempotencyHeader = 'Idempotency-Key';
const _retryDisabledKey = 'retry_disabled';

/// Set in `Options.extra` for POSTs that are read-only (e.g. fare estimate), so
/// they may be retried even without an Idempotency-Key.
const safeToRetryKey = 'safe_to_retry';

/// Adds `Authorization: Bearer <token>` to every request.
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._tokens);
  final TokenStorage _tokens;

  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await _tokens.read();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}

/// Retries transient failures with exponential backoff.
///
/// Only *safe* requests are retried: GET, and any request that carries an
/// `Idempotency-Key` (so the server can de-duplicate it). A plain POST such as
/// cancel is never retried automatically.
class RetryInterceptor extends Interceptor {
  RetryInterceptor({
    required this.dio,
    this.maxRetries = 3,
    this.baseDelay = const Duration(milliseconds: 400),
    Future<void> Function(Duration)? sleep,
  }) : _sleep = sleep ?? ((d) => Future<void>.delayed(d));

  final Dio dio;
  final int maxRetries;
  final Duration baseDelay;
  final Future<void> Function(Duration) _sleep;

  /// Delay before retry number [attempt] (1-based): base · 2^(attempt-1).
  Duration delayFor(int attempt) => baseDelay * math.pow(2, attempt - 1).toInt();

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    final options = err.requestOptions;
    if (options.extra[_retryDisabledKey] == true ||
        !_isSafeToRetry(options) ||
        !_isTransient(err)) {
      return handler.next(err);
    }

    var last = err;
    for (var attempt = 1; attempt <= maxRetries; attempt++) {
      await _sleep(delayFor(attempt));
      try {
        final response = await dio.fetch<dynamic>(options.copyWith(
          extra: {...options.extra, _retryDisabledKey: true},
        ));
        return handler.resolve(response);
      } on DioException catch (e) {
        last = e;
        if (!_isTransient(e)) break;
      }
    }
    handler.next(last);
  }

  bool _isSafeToRetry(RequestOptions o) =>
      o.method.toUpperCase() == 'GET' ||
      o.extra[safeToRetryKey] == true ||
      o.headers.containsKey(idempotencyHeader);

  bool _isTransient(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        return true;
      case DioExceptionType.badResponse:
        return (e.response?.statusCode ?? 0) >= 500;
      default:
        return false;
    }
  }
}

/// Last in the chain: attaches a typed [Failure] to every error.
class ErrorMappingInterceptor extends Interceptor {
  ErrorMappingInterceptor({this.onUnauthorized});
  final void Function()? onUnauthorized;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final failure = failureFromDio(err);
    if (err.response?.statusCode == 401) onUnauthorized?.call();
    handler.next(err.copyWith(error: failure));
  }
}
