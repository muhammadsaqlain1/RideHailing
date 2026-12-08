import 'dart:async';

import 'package:ride_hailing_app/services/connectivity_service.dart';

/// Test double: flip [set] to simulate losing / regaining the network.
class FakeConnectivity implements ConnectivityService {
  FakeConnectivity({this.online = true});
  bool online;
  final _controller = StreamController<bool>.broadcast();

  void set(bool value) {
    online = value;
    _controller.add(value);
  }

  @override
  Future<bool> get isOnline async => online;

  @override
  Stream<bool> get onlineChanges => _controller.stream;
}
