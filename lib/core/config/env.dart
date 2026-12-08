/// Build-time environment configuration.
///
/// Values come from `--dart-define` so nothing secret is ever committed:
/// ```
/// flutter run --dart-define=USE_MOCK=false \
///   --dart-define=BASE_URL=https://api.example.com \
///   --dart-define=WS_URL=wss://api.example.com/ws
/// ```
class Env {
  const Env({
    required this.baseUrl,
    required this.wsUrl,
    required this.useMock,
  });

  /// Reads the compile-time defines. Defaults give the dev/mock setup.
  factory Env.fromEnvironment() => const Env(
        baseUrl: String.fromEnvironment(
          'BASE_URL',
          defaultValue: 'https://api.mock.local',
        ),
        wsUrl: String.fromEnvironment(
          'WS_URL',
          defaultValue: 'wss://api.mock.local/ws',
        ),
        useMock: bool.fromEnvironment('USE_MOCK', defaultValue: true),
      );

  final String baseUrl;
  final String wsUrl;
  final bool useMock;
}
