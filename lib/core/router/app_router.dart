import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/auth_providers.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/booking/presentation/screens/category_screen.dart';
import '../../features/booking/presentation/screens/confirm_screen.dart';
import '../../features/booking/presentation/screens/home_screen.dart';
import '../../features/booking/presentation/screens/location_picker_screen.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

abstract final class Routes {
  static const splash = '/splash';
  static const login = '/login';
  static const home = '/home';
  static const locations = '/locations';
  static const categories = '/categories';
  static const confirm = '/confirm';
}

/// Router with auth-driven redirects. Feature routes are added per phase.
final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref.listen(authProvider, (_, _) => refresh.value++);
  ref.onDispose(refresh.dispose);

  final router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: Routes.splash,
    refreshListenable: refresh,
    redirect: (context, state) {
      final status = ref.read(authProvider).status;
      final loc = state.matchedLocation;
      switch (status) {
        case AuthStatus.unknown:
          return loc == Routes.splash ? null : Routes.splash;
        case AuthStatus.unauthenticated:
          return loc == Routes.login ? null : Routes.login;
        case AuthStatus.authenticated:
          return (loc == Routes.splash || loc == Routes.login)
              ? Routes.home
              : null;
      }
    },
    routes: [
      GoRoute(path: Routes.splash, builder: (_, _) => const SplashScreen()),
      GoRoute(path: Routes.login, builder: (_, _) => const LoginScreen()),
      GoRoute(path: Routes.home, builder: (_, _) => const HomeScreen()),
      GoRoute(
        path: '${Routes.locations}/:mode',
        builder: (_, state) => LocationPickerScreen(
            isPickup: state.pathParameters['mode'] == 'pickup'),
      ),
      GoRoute(
          path: Routes.categories, builder: (_, _) => const CategoryScreen()),
      GoRoute(path: Routes.confirm, builder: (_, _) => const ConfirmScreen()),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
