import 'dart:async';

import 'package:stream_channel/stream_channel.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import 'mock_ride_engine.dart';

/// In-memory [WebSocketChannel] wired to [MockRideEngine]. Works on every
/// platform (including web) because it opens no real socket.
class MockWebSocketChannel with StreamChannelMixin<dynamic> implements WebSocketChannel {
  MockWebSocketChannel(this._engine, this.rideId) {
    _engine.registerSocket(this);
    final events = _engine.eventsFor(rideId);
    if (_engine.controls.offline) {
      _ready.completeError(WebSocketChannelException('offline'));
    } else if (events == null) {
      _ready.completeError(WebSocketChannelException('unknown ride'));
    } else {
      _sub = events.listen(_controller.add);
      _ready.complete();
    }
    // Avoid "unhandled error" noise if nobody awaits `ready`.
    _ready.future.catchError((_) {});
  }

  final MockRideEngine _engine;
  final String rideId;
  final _controller = StreamController<dynamic>();
  final _ready = Completer<void>();
  StreamSubscription<String>? _sub;
  int? _closeCode;
  String? _closeReason;

  @override
  Stream<dynamic> get stream => _controller.stream;

  @override
  late final WebSocketSink sink = _MockSink(this);

  @override
  Future<void> get ready => _ready.future;

  @override
  int? get closeCode => _closeCode;
  @override
  String? get closeReason => _closeReason;
  @override
  String? get protocol => null;

  /// Server-side drop → looks like an abnormal closure to the client.
  void closeFromServer() => _close(1006, 'connection lost');

  void _close(int? code, String? reason) {
    _closeCode ??= code;
    _closeReason ??= reason;
    _sub?.cancel();
    _engine.unregisterSocket(this);
    if (!_controller.isClosed) _controller.close();
  }
}

class _MockSink implements WebSocketSink {
  _MockSink(this._channel);
  final MockWebSocketChannel _channel;
  final _done = Completer<void>();

  @override
  void add(dynamic data) {} // client → server messages are not used

  @override
  void addError(Object error, [StackTrace? stackTrace]) {}

  @override
  Future<void> addStream(Stream<dynamic> stream) async {}

  @override
  Future<void> close([int? closeCode, String? closeReason]) async {
    _channel._close(closeCode, closeReason);
    if (!_done.isCompleted) _done.complete();
  }

  @override
  Future<void> get done => _done.future;
}
