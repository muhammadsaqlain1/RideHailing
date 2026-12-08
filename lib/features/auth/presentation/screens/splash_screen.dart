import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';

/// Shown while the stored session is restored. Router redirects away once
/// the auth state is known.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.local_taxi, size: 72, color: Colors.white),
          SizedBox(height: AppSpacing.md),
          Text('RideNow',
              style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  color: Colors.white)),
          SizedBox(height: AppSpacing.lg),
          CircularProgressIndicator(color: Colors.white),
        ]),
      ),
    );
  }
}
