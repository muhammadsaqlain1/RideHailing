import 'package:flutter_test/flutter_test.dart';
import 'package:ride_hailing_app/core/config/env.dart';

void main() {
  test('defaults to mock mode with local URLs when no defines are given', () {
    final env = Env.fromEnvironment();
    expect(env.useMock, isTrue);
    expect(env.baseUrl, isNotEmpty);
    expect(env.wsUrl, startsWith('ws'));
  });
}
