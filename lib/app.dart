import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/app_shell.dart';
import 'features/ride/presentation/ride_flow_listener.dart';

class RideApp extends ConsumerWidget {
  const RideApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'RideNow',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      scaffoldMessengerKey: rootMessengerKey,
      routerConfig: ref.watch(routerProvider),
      builder: (context, child) => AppShell(
        child: RideFlowListener(child: child ?? const SizedBox.shrink()),
      ),
    );
  }
}
