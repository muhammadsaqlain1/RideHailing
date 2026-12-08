import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/responsive_body.dart';
import '../../../../core/widgets/status_banner.dart';
import '../auth_providers.dart';

/// Mock login: any name works, a fake token is stored securely.
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _name = TextEditingController(text: 'Demo Rider');

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);
    return Scaffold(
      body: SafeArea(
        child: ResponsiveBody(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.local_taxi,
                    size: 56, color: AppColors.primary),
                const SizedBox(height: AppSpacing.md),
                const Text('Welcome to RideNow', style: AppTypography.headline),
                const SizedBox(height: AppSpacing.sm),
                const Text('Demo login — no real account needed.',
                    style: AppTypography.caption),
                const SizedBox(height: AppSpacing.lg),
                TextField(
                  key: const Key('name_field'),
                  controller: _name,
                  decoration: const InputDecoration(labelText: 'Your name'),
                ),
                const SizedBox(height: AppSpacing.md),
                if (auth.failure != null) ...[
                  StatusBanner(
                      message: auth.failure!.message, type: BannerType.error),
                  const SizedBox(height: AppSpacing.md),
                ],
                AppButton(
                  label: 'Continue',
                  isLoading: auth.isLoading,
                  onPressed: () =>
                      ref.read(authProvider.notifier).login(_name.text),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
