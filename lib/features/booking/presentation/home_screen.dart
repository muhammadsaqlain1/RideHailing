import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_theme.dart';
import '../../auth/presentation/auth_providers.dart';

/// Placeholder; replaced by the map home in Phase 3.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(authProvider).session?.name ?? '';
    return Scaffold(
      appBar: AppBar(title: const Text('Home'), actions: [
        IconButton(
          tooltip: 'Log out',
          icon: const Icon(Icons.logout),
          onPressed: () => ref.read(authProvider.notifier).logout(),
        ),
      ]),
      body: Center(
          child: Text('Hello, $name', style: AppTypography.headline)),
    );
  }
}
