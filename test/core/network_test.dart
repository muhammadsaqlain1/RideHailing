import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ride_hailing_app/core/config/env.dart';
import 'package:ride_hailing_app/core/errors/failures.dart';
import 'package:ride_hailing_app/core/network/dio_client.dart';
import 'package:ride_hailing_app/core/network/error_mapper.dart';
import 'package:ride_hailing_app/core/network/interceptors.dart';
import 'package:ride_hailing_app/core/storage/token_storage.dart';

typedef Handler = ResponseBody Function(RequestOptions o, int callIndex);

/// Scripted adapter: no network involved.
class ScriptedAdapter implements HttpClientAdapter {
  ScriptedAdapter(this.handler);
  final Handler handler;
  final calls = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(RequestOptions options,
      Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    calls.add(options);
    return handler(options, calls.length - 1);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody json(Object body, [int status = 200]) =>
    ResponseBody.fromString(body is String ? body : jsonEncode(body), status,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType]
        });

DioException timeout(RequestOptions o) =>
    DioException.receiveTimeout(timeout: const Duration(seconds: 1), requestOptions: o);

Dio makeDio(ScriptedAdapter a, {List<Duration>? sleeps}) => createDio(
      env: const Env(baseUrl: 'https://x.test', wsUrl: 'wss://x', useMock: false),
      tokens: InMemoryTokenStorage()..write('tok'),
      adapter: a,
      retrySleep: (d) async => sleeps?.add(d),
    );

Future<Failure> failureOf(Future<Object?> Function() call) async {
  try {
    await guardApi(call);
  } on Failure catch (f) {
    return f;
  }
  throw StateError('expected a Failure');
}

void main() {
  test('AuthInterceptor adds the bearer token', () async {
    final a = ScriptedAdapter((_, _) => json({'ok': true}));
    await makeDio(a).get<dynamic>('/api/x');
    expect(a.calls.single.headers['Authorization'], 'Bearer tok');
  });

  group('error mapping', () {
    Future<Failure> getFailing(ResponseBody Function() body) async {
      final dio = makeDio(ScriptedAdapter((_, _) => body()));
      return failureOf(() => dio.get<dynamic>('/api/rides/1'));
    }

    test('404 → NotFoundFailure', () async {
      final f = await getFailing(() => json({
            'error': {'code': 'ride_not_found', 'message': 'nope'}
          }, 404));
      expect(f, isA<NotFoundFailure>());
    });

    test('409 → ConflictFailure with server message & code', () async {
      final dio = makeDio(ScriptedAdapter((_, _) => json({
            'error': {'code': 'ride_not_cancellable', 'message': 'Already done'}
          }, 409)));
      final f = await failureOf(() => dio.post<dynamic>('/api/rides/1/cancel'));
      expect(f, isA<ConflictFailure>());
      expect(f.message, 'Already done');
      expect((f as ConflictFailure).code, 'ride_not_cancellable');
    });

    test('401 → UnauthorizedFailure and callback fires', () async {
      var called = false;
      final dio = createDio(
        env: const Env(baseUrl: 'https://x.test', wsUrl: 'w', useMock: false),
        tokens: InMemoryTokenStorage(),
        adapter: ScriptedAdapter((_, _) => json({}, 401)),
        onUnauthorized: () => called = true,
      );
      final f = await failureOf(() => dio.get<dynamic>('/api/x'));
      expect(f, isA<UnauthorizedFailure>());
      expect(called, isTrue);
    });

    test('malformed JSON body → ParsingFailure', () async {
      final f = await getFailing(() => json('{"ride": {"id": '));
      expect(f, isA<ParsingFailure>());
    });

    test('valid JSON with wrong shape → ParsingFailure', () async {
      final dio = makeDio(ScriptedAdapter((_, _) => json([1, 2, 3])));
      final f = await failureOf(() async => asJsonMap(await dio.get<dynamic>('/a')));
      expect(f, isA<ParsingFailure>());
    });

    test('connection error → NetworkFailure; timeout → TimeoutFailure', () async {
      final net = makeDio(ScriptedAdapter((o, _) =>
          throw DioException.connectionError(requestOptions: o, reason: 'x')));
      expect(await failureOf(() => net.post<dynamic>('/a')), isA<NetworkFailure>());

      final to = makeDio(ScriptedAdapter((o, _) => throw timeout(o)));
      expect(await failureOf(() => to.post<dynamic>('/a')), isA<TimeoutFailure>());
    });

    test('500 → retryable ServerFailure', () async {
      final f = await getFailing(() => json({}, 500));
      expect(f, isA<ServerFailure>());
      expect(f.isRetryable, isTrue);
    });
  });

  group('retry with exponential backoff', () {
    test('GET retries transient errors then succeeds', () async {
      final sleeps = <Duration>[];
      final a = ScriptedAdapter(
          (o, i) => i < 2 ? throw timeout(o) : json({'ok': true}));
      final res = await makeDio(a, sleeps: sleeps).get<dynamic>('/api/rides/1');
      expect(res.statusCode, 200);
      expect(a.calls, hasLength(3));
      expect(sleeps, [
        const Duration(milliseconds: 400),
        const Duration(milliseconds: 800),
      ]);
    });

    test('gives up after maxRetries and surfaces the failure', () async {
      final a = ScriptedAdapter((o, _) => throw timeout(o));
      final f = await failureOf(
          () => makeDio(a).get<dynamic>('/api/rides/1'));
      expect(f, isA<TimeoutFailure>());
      expect(a.calls, hasLength(4)); // 1 try + 3 retries
    });

    test('retries 5xx for GET', () async {
      final a = ScriptedAdapter(
          (o, i) => i == 0 ? json({}, 503) : json({'ok': 1}));
      await makeDio(a).get<dynamic>('/api/x');
      expect(a.calls, hasLength(2));
    });

    test('does NOT retry 4xx', () async {
      final a = ScriptedAdapter((o, i) => json({}, 404));
      await failureOf(() => makeDio(a).get<dynamic>('/api/x'));
      expect(a.calls, hasLength(1));
    });

    test('POST with Idempotency-Key is retried, same key on every attempt',
        () async {
      final a = ScriptedAdapter(
          (o, i) => i == 0 ? throw timeout(o) : json({'id': 'r'}, 201));
      final res = await makeDio(a).post<dynamic>('/api/rides',
          options: Options(headers: {idempotencyHeader: 'key-1'}));
      expect(res.statusCode, 201);
      expect(a.calls, hasLength(2));
      expect(a.calls.map((c) => c.headers[idempotencyHeader]), ['key-1', 'key-1']);
    });

    test('POST marked safe_to_retry (read-only estimate) is retried', () async {
      final a = ScriptedAdapter(
          (o, i) => i == 0 ? json({}, 502) : json({'ok': 1}));
      final res = await makeDio(a).post<dynamic>('/api/rides/estimate',
          options: Options(extra: {safeToRetryKey: true}));
      expect(res.statusCode, 200);
      expect(a.calls, hasLength(2));
    });

    test('POST without Idempotency-Key is never retried', () async {
      final a = ScriptedAdapter((o, _) => throw timeout(o));
      await failureOf(() => makeDio(a).post<dynamic>('/api/rides/1/cancel'));
      expect(a.calls, hasLength(1));
    });
  });
}
