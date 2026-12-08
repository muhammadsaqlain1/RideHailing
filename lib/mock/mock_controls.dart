import 'package:flutter/foundation.dart';

/// Knobs for demos and tests: lets you simulate latency, 500s, timeouts, bad
/// JSON, a dropped connection, a lost response and more.
class MockControls extends ChangeNotifier {
  Duration _latency = const Duration(milliseconds: 500);
  int _fail500Next = 0;
  int _timeoutNext = 0;
  int _badJsonNext = 0;
  bool _offline = false;
  bool _dropNextCreateResponse = false;
  bool _driverCancelsNext = false;
  bool _suppressLocation = false;

  Duration get latency => _latency;
  set latency(Duration v) => _set(() => _latency = v);

  /// The next N API requests fail with HTTP 500.
  int get fail500Next => _fail500Next;
  set fail500Next(int v) => _set(() => _fail500Next = v);

  /// The next N API requests time out.
  int get timeoutNext => _timeoutNext;
  set timeoutNext(int v) => _set(() => _timeoutNext = v);

  /// The next N API responses contain malformed JSON.
  int get badJsonNext => _badJsonNext;
  set badJsonNext(int v) => _set(() => _badJsonNext = v);

  /// Simulates no internet: API calls and WebSocket connects fail.
  bool get offline => _offline;
  set offline(bool v) => _set(() => _offline = v);

  /// The server creates the next ride but the response never arrives. Proves
  /// the idempotency key prevents a duplicate on retry.
  bool get dropNextCreateResponse => _dropNextCreateResponse;
  set dropNextCreateResponse(bool v) => _set(() => _dropNextCreateResponse = v);

  /// The next ride's driver cancels shortly after accepting.
  bool get driverCancelsNext => _driverCancelsNext;
  set driverCancelsNext(bool v) => _set(() => _driverCancelsNext = v);

  /// Stops WebSocket driver location events (REST still has the position).
  bool get suppressLocation => _suppressLocation;
  set suppressLocation(bool v) => _set(() => _suppressLocation = v);

  /// Consumes one unit of a counter; returns true if it was > 0.
  bool consume500() => _consume(() => _fail500Next, (v) => _fail500Next = v);
  bool consumeTimeout() => _consume(() => _timeoutNext, (v) => _timeoutNext = v);
  bool consumeBadJson() => _consume(() => _badJsonNext, (v) => _badJsonNext = v);

  bool _consume(int Function() get, void Function(int) set) {
    if (get() <= 0) return false;
    set(get() - 1);
    notifyListeners();
    return true;
  }

  void _set(void Function() change) {
    change();
    notifyListeners();
  }

  void reset() {
    _latency = const Duration(milliseconds: 500);
    _fail500Next = 0;
    _timeoutNext = 0;
    _badJsonNext = 0;
    _offline = false;
    _dropNextCreateResponse = false;
    _driverCancelsNext = false;
    _suppressLocation = false;
    notifyListeners();
  }
}
