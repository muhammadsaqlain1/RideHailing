import 'package:flutter_test/flutter_test.dart';
import 'package:ride_hailing_app/features/ride/domain/ride_event.dart';
import 'package:ride_hailing_app/services/websocket_service.dart';

import '../fake_socket.dart';

Future<void> settle([int ms = 15]) =>
    Future<void>.delayed(Duration(milliseconds: ms));

void main() {
  test('default backoff doubles and is capped', () {
    expect(defaultBackoff(1), const Duration(seconds: 1));
    expect(defaultBackoff(2), const Duration(seconds: 2));
    expect(defaultBackoff(3), const Duration(seconds: 4));
    expect(defaultBackoff(10), const Duration(seconds: 15));
  });

  test('parses events and survives malformed frames', () async {
    final channels = FakeChannels();
    final service = RideSocketService(channelFactory: channels.factory);
    addTearDown(service.dispose);
    final events = <RideEvent>[];
    service.events.listen(events.add);

    await service.connect('ride_1');
    channels.last.push('{broken');
    channels.last.push(ev('mystery_event', 1));
    channels.last.push(ev('ride_status_update', 1, {'status': 'nonsense'}));
    channels.last.push(statusEv('searching', 1));
    await settle();

    expect(events, hasLength(1));
    expect(events.single, isA<RideStatusUpdate>());
    expect(service.current, SocketStatus.connected);
  });

  test('retries with increasing backoff attempts until connected', () async {
    final channels = FakeChannels()..failConnect = true;
    final attempts = <int>[];
    final service = RideSocketService(
      channelFactory: channels.factory,
      backoff: (a) {
        attempts.add(a);
        return const Duration(milliseconds: 5);
      },
    );
    addTearDown(service.dispose);

    await service.connect('ride_1');
    await settle(60);
    expect(attempts.take(3), [1, 2, 3]);
    expect(service.current, SocketStatus.reconnecting);

    channels.failConnect = false;
    await settle(40);
    expect(service.current, SocketStatus.connected);
  });

  test('disconnect() stops reconnecting', () async {
    final channels = FakeChannels();
    final service = RideSocketService(
        channelFactory: channels.factory,
        backoff: (_) => const Duration(milliseconds: 5));
    addTearDown(service.dispose);
    await service.connect('ride_1');
    await service.disconnect();
    final count = channels.created.length;
    await settle(40);
    expect(channels.created.length, count);
    expect(service.current, SocketStatus.disconnected);
  });
}
