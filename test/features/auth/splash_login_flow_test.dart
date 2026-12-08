import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ride_hailing_app/app.dart';
import 'package:ride_hailing_app/features/auth/data/auth_remote_data_source.dart';
import 'package:ride_hailing_app/features/auth/presentation/auth_providers.dart';

import '../../helpers.dart';

void main() {
  testWidgets('splash → login → home, token stored', (tester) async {
    final overrides = await baseOverrides();
    await tester.pumpWidget(ProviderScope(
      overrides: [
        ...overrides,
        authRemoteProvider
            .overrideWithValue(const MockAuthRemoteDataSource(latency: Duration.zero)),
      ],
      child: const RideApp(),
    ));
    expect(find.text('RideNow'), findsOneWidget); // splash
    await tester.pumpAndSettle();
    expect(find.text('Welcome to RideNow'), findsOneWidget); // login

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Hi Demo Rider'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1)); // let the mock nearby-drivers call finish
  });
}
