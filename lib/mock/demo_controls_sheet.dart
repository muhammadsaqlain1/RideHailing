import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/network/network_providers.dart';
import '../core/theme/app_theme.dart';
import '../core/widgets/bottom_panel.dart';

Future<void> showDemoControls(BuildContext context) =>
    showAppBottomSheet<void>(context, const DemoControlsPanel());

/// Developer panel to trigger every edge case on demand (mock mode only).
class DemoControlsPanel extends ConsumerWidget {
  const DemoControlsPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = ref.watch(mockControlsProvider);
    final engine = ref.watch(mockEngineProvider);
    return ListenableBuilder(
      listenable: c,
      builder: (context, _) => ConstrainedBox(
        constraints:
            BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.7),
        child: ListView(shrinkWrap: true, children: [
          const Text('Demo controls (mock backend)', style: AppTypography.title),
          const SizedBox(height: AppSpacing.sm),
          _switch('Offline (no internet)', c.offline, (v) => c.offline = v),
          _switch('Drop response of next booking (idempotency demo)',
              c.dropNextCreateResponse, (v) => c.dropNextCreateResponse = v),
          _switch('Driver cancels on next ride', c.driverCancelsNext,
              (v) => c.driverCancelsNext = v),
          _switch('Stop driver location updates', c.suppressLocation,
              (v) => c.suppressLocation = v),
          _count('Next requests → HTTP 500', c.fail500Next, (v) => c.fail500Next = v,
              hint: '1 = retry recovers, 4 = retries exhausted'),
          _count('Next requests → timeout', c.timeoutNext, (v) => c.timeoutNext = v),
          _count('Next responses → bad JSON', c.badJsonNext, (v) => c.badJsonNext = v),
          ListTile(
            dense: true,
            title: Text('Latency: ${c.latency.inMilliseconds} ms'),
            subtitle: Slider(
              value: c.latency.inMilliseconds.toDouble(),
              min: 0,
              max: 4000,
              divisions: 16,
              onChanged: (v) => c.latency = Duration(milliseconds: v.round()),
            ),
          ),
          Wrap(spacing: AppSpacing.sm, children: [
            OutlinedButton(
                onPressed: engine.dropConnections,
                child: const Text('Drop WebSocket now')),
            OutlinedButton(onPressed: c.reset, child: const Text('Reset all')),
          ]),
        ]),
      ),
    );
  }

  Widget _switch(String label, bool value, ValueChanged<bool> onChanged) =>
      SwitchListTile(
        dense: true,
        contentPadding: EdgeInsets.zero,
        title: Text(label, style: AppTypography.body),
        value: value,
        onChanged: onChanged,
      );

  Widget _count(String label, int value, ValueChanged<int> onChanged,
          {String? hint}) =>
      ListTile(
        dense: true,
        contentPadding: EdgeInsets.zero,
        title: Text(label, style: AppTypography.body),
        subtitle: hint == null ? null : Text(hint, style: AppTypography.caption),
        trailing: SegmentedButton<int>(
          showSelectedIcon: false,
          segments: const [
            ButtonSegment(value: 0, label: Text('Off')),
            ButtonSegment(value: 1, label: Text('1')),
            ButtonSegment(value: 4, label: Text('4')),
          ],
          selected: {value > 1 ? 4 : value},
          onSelectionChanged: (s) => onChanged(s.first),
        ),
      );
}
