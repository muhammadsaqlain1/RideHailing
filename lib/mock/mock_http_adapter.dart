import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import 'mock_ride_engine.dart';

/// Dio adapter that serves requests from [MockRideEngine] instead of the
/// network. Because it sits *below* the interceptors, auth, retry and error
/// mapping run exactly as they would against a real server.
class MockHttpClientAdapter implements HttpClientAdapter {
  MockHttpClientAdapter(this._engine);
  final MockRideEngine _engine;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final res = await _engine.handle(options);
    final body = res.body is String ? res.body! as String : jsonEncode(res.body);
    return ResponseBody.fromString(body, res.status, headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
      for (final e in res.headers.entries) e.key: [e.value],
    });
  }

  @override
  void close({bool force = false}) {}
}
