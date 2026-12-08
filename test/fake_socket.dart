import 'dart:async';
import 'dart:convert';

import 'package:ride_hailing_app/services/websocket_service.dart';
import 'package:stream_channel/stream_channel.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

/// Controllable WebSocket channel for tests (no network).
class FakeChannel with StreamChannelMixin<dynamic> implements WebSocketChannel {
  FakeChannel({bool failConnect = false}) {
    if (failConnect) {
      _ready.completeError(WebSocketChannelException('refused'));
      _ready.future.catchError((_) {});
    } else {
      _ready.complete();
    }
  }

  final _controller = StreamController<dynamic>();
  final _ready = Completer<void>();
  bool closedByClient = false;

  void push(String frame) => _controller.add(frame);

  /// Simulates the connection dropping.
  void drop() => _controller.close();

  @override
  Stream<dynamic> get stream => _controller.stream;
  @override
  late final WebSocketSink sink = _Sink(this);
  @override
  Future<void> get ready => _ready.future;
  @override
  int? get closeCode => null;
  @override
  String? get closeReason => null;
  @override
  String? get protocol => null;
}

class _Sink implements WebSocketSink {
  _Sink(this._c);
  final FakeChannel _c;
  @override
  void add(dynamic data) {}
  @override
  void addError(Object error, [StackTrace? stackTrace]) {}
  @override
  Future<void> addStream(Stream<dynamic> stream) async {}
  @override
  Future<void> close([int? closeCode, String? closeReason]) async {
    _c.closedByClient = true;
    if (!_c._controller.isClosed) await _c._controller.close();
  }

  @override
  Future<void> get done async {}
}

/// Hands out [FakeChannel]s and remembers them.
class FakeChannels {
  final created = <FakeChannel>[];
  bool failConnect = false;

  FakeChannel get last => created.last;

  ChannelFactory get factory => (rideId) {
        final c = FakeChannel(failConnect: failConnect);
        created.add(c);
        return c;
      };
}

String ev(String type, int seq,
        [Map<String, dynamic> data = const {}, String rideId = 'ride_1']) =>
    jsonEncode({
      'type': type,
      'ride_id': rideId,
      'seq': seq,
      'ts': DateTime.now().toUtc().toIso8601String(),
      'data': data,
    });

String statusEv(String status, int seq) =>
    ev('ride_status_update', seq, {'status': status});

String locEv(int seq, double lat, double lng, {int eta = 30}) =>
    ev('driver_location_update', seq,
        {'lat': lat, 'lng': lng, 'eta_seconds': eta});

String assignedEv(int seq) => ev('driver_assigned', seq, {
      'driver': {
        'id': 'd1',
        'name': 'Ahmed K.',
        'rating': 4.8,
        'vehicle_model': 'Camry',
        'plate': 'DXB 1'
      },
      'lat': 25.185,
      'lng': 55.265,
      'eta_seconds': 60,
    });
