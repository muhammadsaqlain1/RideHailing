import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/presentation/auth_providers.dart';
import '../../features/ride/presentation/ride_flow_listener.dart';
import '../../features/ride/presentation/ride_providers.dart';
import '../../services/connectivity_service.dart';
import 'offline_banner.dart';

/// App-wide behaviour that is not tied to one screen:
///  * offline banner + "back online" notice,
///  * on connectivity regained → re-sync the active ride (or restore one),
///  * on app resume (foreground) → reconnect WebSocket + refresh from API,
///  * on login / cold start → restore an in-progress ride.
class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key, required this.child});
  final Widget child;

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Sockets are frequently killed while backgrounded: reconnect + refresh.
      ref.read(activeRideProvider.notifier).onForegroundOrOnline();
    }
  }

  bool get _authenticated =>
      ref.read(authProvider).status == AuthStatus.authenticated;

  @override
  Widget build(BuildContext context) {
    ref.listen(authProvider.select((s) => s.status), (prev, next) {
      if (next == AuthStatus.authenticated) {
        ref.read(activeRideProvider.notifier).restore();
      }
    });
    ref.listen(isOnlineProvider, (prev, next) {
      final wasOffline = prev?.value == false;
      if (wasOffline && next.value == true) {
        rootMessengerKey.currentState
          ?..hideCurrentSnackBar()
          ..showSnackBar(const SnackBar(
              content: Text('Back online'), duration: Duration(seconds: 2)));
        if (_authenticated) {
          final notifier = ref.read(activeRideProvider.notifier);
          if (ref.read(activeRideProvider).ride == null) {
            notifier.restore();
          } else {
            notifier.onForegroundOrOnline();
          }
        }
      }
    });

    final offline = ref.watch(isOnlineProvider).value == false;
    return Column(children: [
      if (offline) const OfflineBanner(),
      Expanded(
        child: offline
            ? MediaQuery.removePadding(
                context: context, removeTop: true, child: widget.child)
            : widget.child,
      ),
    ]);
  }
}
