import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/network/network_providers.dart';
import '../core/providers.dart';
import '../mock/mock_controls.dart';

/// Online/offline detection, abstracted so tests (and the demo panel) can
/// drive it.
abstract interface class ConnectivityService {
  Future<bool> get isOnline;

  /// Emits whenever connectivity flips (distinct values only).
  Stream<bool> get onlineChanges;
}

/// Real implementation on top of `connectivity_plus`.
class ConnectivityPlusService implements ConnectivityService {
  ConnectivityPlusService([Connectivity? connectivity])
      : _connectivity = connectivity ?? Connectivity();
  final Connectivity _connectivity;

  static bool _online(List<ConnectivityResult> r) =>
      r.any((e) => e != ConnectivityResult.none);

  @override
  Future<bool> get isOnline async => _online(await _connectivity.checkConnectivity());

  @override
  Stream<bool> get onlineChanges =>
      _connectivity.onConnectivityChanged.map(_online).distinct();
}

/// In mock mode the demo panel's "Offline" switch also forces the app offline,
/// on top of whatever the real device reports.
class MockAwareConnectivityService implements ConnectivityService {
  MockAwareConnectivityService(this._inner, this._controls);
  final ConnectivityService _inner;
  final MockControls _controls;

  @override
  Future<bool> get isOnline async => !_controls.offline && await _inner.isOnline;

  @override
  Stream<bool> get onlineChanges {
    late StreamController<bool> out;
    StreamSubscription<bool>? innerSub;
    var innerOnline = true;
    bool? last;

    void emit() {
      final v = innerOnline && !_controls.offline;
      if (v != last) {
        last = v;
        out.add(v);
      }
    }

    out = StreamController<bool>(
      onListen: () async {
        innerOnline = await _inner.isOnline;
        innerSub = _inner.onlineChanges.listen((v) {
          innerOnline = v;
          emit();
        });
        _controls.addListener(emit);
      },
      onCancel: () {
        _controls.removeListener(emit);
        return innerSub?.cancel();
      },
    );
    return out.stream;
  }
}

final connectivityServiceProvider = Provider<ConnectivityService>((ref) {
  final real = ConnectivityPlusService();
  if (ref.watch(envProvider).useMock) {
    return MockAwareConnectivityService(real, ref.watch(mockControlsProvider));
  }
  return real;
});

/// Current online state (initial check, then live changes).
final isOnlineProvider = StreamProvider<bool>(retry: (_, _) => null, (ref) async* {
  final svc = ref.watch(connectivityServiceProvider);
  var last = await svc.isOnline;
  yield last;
  await for (final v in svc.onlineChanges) {
    if (v != last) {
      last = v;
      yield v;
    }
  }
});
