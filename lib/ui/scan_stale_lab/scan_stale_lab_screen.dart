import 'package:fl_app/domain/scan_sample/serial_scan.dart';
import 'package:fl_app/ui/scan_stale_lab/view_models/scan_stale_lab_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Reference screen for the state ownership example. It is intentionally not
/// registered as a production route.
final class ScanStaleLabScreen extends ConsumerWidget {
  const ScanStaleLabScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(scanStaleLabViewModelProvider);
    final viewModel = ref.read(scanStaleLabViewModelProvider.notifier);
    final enabled = state is! ScanStaleLabEvaluating;

    return Scaffold(
      appBar: AppBar(title: const Text('Scan/stale-data MVVM sample')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FixtureSerialScanner(
              enabled: enabled,
              onDetected: viewModel.onSerialScanned,
            ),
            const SizedBox(height: 24),
            Semantics(liveRegion: true, child: Text(_feedbackFor(state))),
            const SizedBox(height: 16),
            OutlinedButton(onPressed: enabled ? viewModel.reset : null, child: const Text('Reset')),
          ],
        ),
      ),
    );
  }
}

/// License-free stand-in for a Scandit-backed preview Widget.
///
/// A production adapter would normalize the SDK callback to [SerialNumber]
/// before invoking [onDetected], preserving this Widget/ViewModel boundary.
final class FixtureSerialScanner extends StatelessWidget {
  const FixtureSerialScanner({required this.enabled, required this.onDetected, super.key});

  final bool enabled;
  final ValueChanged<SerialNumber> onDetected;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Icon(Icons.qr_code_scanner, size: 72),
          const Text('Fixture scanner (no Scandit license required)'),
          const SizedBox(height: 12),
          FilledButton(
            key: const ValueKey('fixture-known-serial'),
            onPressed: enabled ? () => onDetected(const SerialNumber('SERIAL-001')) : null,
            child: const Text('Scan known serial'),
          ),
          FilledButton.tonal(
            key: const ValueKey('fixture-unknown-serial'),
            onPressed: enabled ? () => onDetected(const SerialNumber('SERIAL-999')) : null,
            child: const Text('Scan unknown serial'),
          ),
        ],
      ),
    ),
  );
}

String _feedbackFor(ScanStaleLabState state) => switch (state) {
  ScanStaleLabReady() => 'Ready',
  ScanStaleLabEvaluating() => 'Evaluating scan with ViewModel-owned stale data…',
  ScanStaleLabAccepted(:final reference) => 'Accepted: ${reference.displayName}',
  ScanStaleLabStaleMatch(:final reference, :final cachedAt) =>
    'Matched stale data: ${reference.displayName} (cached at $cachedAt)',
  ScanStaleLabRefreshRequired(:final cachedAt) =>
    cachedAt == null ? 'Reference data is unavailable.' : 'Refresh required; cached at $cachedAt.',
  ScanStaleLabRejected(:final serial) => 'Rejected: ${serial.value}',
};
