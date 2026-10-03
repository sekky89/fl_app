import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/composition/core/app_clock_provider.dart';
import 'package:fl_app/app/composition/feedback/user_feedback_providers.dart';
import 'package:fl_app/app/composition/inventory/inventory_recognition_providers.dart';
import 'package:fl_app/domain/feedback/user_feedback.dart';
import 'package:fl_app/domain/inventory/inventory_recognition.dart';
import 'package:fl_app/domain/inventory/inventory_recognition_fixture_control.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/inventory/flow/inventory_recognition_controller.dart';
import 'package:fl_app/ui/inventory/model/inventory_screen_types.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Mobile-shaped scan surface backed by the deterministic recognition fixture.
///
/// A native camera adapter can replace the session provider without changing
/// this screen or the inventory flow. Web intentionally exposes fixture replay
/// controls instead of pretending to provide a production camera experience.
class InventoryScanSheet extends ConsumerStatefulWidget {
  /// Creates a scan surface with an optional View-owned accepted-result callback.
  const InventoryScanSheet({required this.productCode, this.onAccepted, super.key});

  /// Product code used by the deterministic scan replay controls.
  final String productCode;

  /// View-owned callback invoked when a scan is accepted by the flow.
  final VoidCallback? onAccepted;

  @override
  ConsumerState<InventoryScanSheet> createState() => _InventoryScanSheetState();
}

class _InventoryScanSheetState extends ConsumerState<InventoryScanSheet> with WidgetsBindingObserver {
  static const _eventId = 'fixture-scan-event';

  int _fixtureStep = 0;
  bool _closing = false;
  String? _acceptedEventId;
  late final InventoryRecognitionController _controller;
  InventoryRecognitionFixtureControl? _fixtureControl;

  @override
  void initState() {
    super.initState();
    _controller = ref.read(inventoryRecognitionControllerProvider.notifier);
    _fixtureControl = ref.read(inventoryRecognitionFixtureControlProvider);
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(_controller.start());
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_controller.dispose());
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        unawaited(_controller.resume());
      case AppLifecycleState.inactive ||
          AppLifecycleState.hidden ||
          AppLifecycleState.paused ||
          AppLifecycleState.detached:
        unawaited(_controller.pause());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = inventoryRecognitionControllerProvider;
    final recognition = ref.watch(provider);
    ref.listen(provider, (_, next) {
      if (next case InventoryRecognitionAcceptedState(:final scanResult) when scanResult.eventId != _acceptedEventId) {
        _acceptedEventId = scanResult.eventId;
        _performFeedback(audio: AudioFeedbackCue.scanAccepted, haptic: HapticFeedbackCue.scanAccepted);
        widget.onAccepted?.call();
      } else if (next case InventoryRecognitionRejectedState(
        :final adapterReason,
      ) when adapterReason != InventoryRecognitionRejection.duplicateEventId) {
        _performFeedback(audio: AudioFeedbackCue.warning, haptic: HapticFeedbackCue.warning);
      } else if (next is InventoryRecognitionFailureState) {
        _performFeedback(audio: AudioFeedbackCue.error, haptic: HapticFeedbackCue.error);
      }
    });

    return Semantics(
      identifier: ScreenSemanticIds.inventoryScan.value,
      container: true,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(ds.AppSpacing.medium),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(l10n.inventoryScanTitle, style: Theme.of(context).textTheme.headlineSmall)),
                    ds.IconButton(
                      semanticId: InventorySemanticIds.scanDismiss,
                      tooltip: l10n.cancel,
                      onPressed: _closing ? null : _close,
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                const SizedBox(height: ds.AppSpacing.small),
                Text(l10n.inventoryScanFixtureDescription),
                const SizedBox(height: ds.AppSpacing.medium),
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 280),
                    child: Semantics(
                      identifier: InventorySemanticIds.scanViewport.value,
                      label: l10n.inventoryScanViewport,
                      container: true,
                      child: AspectRatio(
                        aspectRatio: 4 / 3,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(ds.AppRadii.large),
                          ),
                          child: const Center(child: Icon(Icons.qr_code_scanner_rounded, size: 80)),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: ds.AppSpacing.medium),
                _RecognitionStatus(state: recognition),
                const SizedBox(height: ds.AppSpacing.medium),
                Semantics(
                  key: ValueKey<String>(InventorySemanticIds.scanConfirm.value),
                  identifier: InventorySemanticIds.scanConfirm.value,
                  label: l10n.inventoryScanReplayFixture,
                  button: true,
                  enabled: !_closing,
                  onTap: _closing ? null : _replayNextFixtureEvent,
                  excludeSemantics: true,
                  child: FilledButton(
                    onPressed: _closing ? null : _replayNextFixtureEvent,
                    child: Text(l10n.inventoryScanReplayFixture),
                  ),
                ),
                const SizedBox(height: ds.AppSpacing.small),
                Semantics(
                  key: ValueKey<String>(InventorySemanticIds.scanCancel.value),
                  identifier: InventorySemanticIds.scanCancel.value,
                  label: l10n.inventoryScanClose,
                  button: true,
                  enabled: !_closing,
                  onTap: _closing ? null : _close,
                  excludeSemantics: true,
                  child: OutlinedButton(onPressed: _closing ? null : _close, child: Text(l10n.inventoryScanClose)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _performFeedback({required AudioFeedbackCue audio, required HapticFeedbackCue haptic}) {
    unawaited(ref.read(audioFeedbackServiceProvider).play(audio));
    unawaited(ref.read(hapticFeedbackServiceProvider).perform(haptic));
  }

  void _replayNextFixtureEvent() {
    switch (_fixtureStep) {
      case 0:
      case 1:
        _fixtureControl?.replayProduct(
          eventId: _eventId,
          productCode: widget.productCode,
          capturedAt: ref.read(appClockProvider).now().toUtc(),
        );
      default:
        _fixtureControl?.replayInterruption();
    }
    setState(() => _fixtureStep++);
  }

  void _close() {
    if (_closing) return;
    setState(() => _closing = true);
    // Remove the modal immediately so a slow native camera stop cannot make
    // the close action appear frozen. Provider disposal marks the controller
    // inactive synchronously and serializes stop/dispose behind in-flight work.
    unawaited(_controller.dispose());
    Navigator.of(context).pop();
  }
}

class _RecognitionStatus extends StatelessWidget {
  const _RecognitionStatus({required this.state});

  final InventoryRecognitionState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return switch (state) {
      InventoryRecognitionRunning() => Semantics(
        identifier: InventorySemanticIds.scanLoading.value,
        liveRegion: true,
        child: Text(l10n.inventoryScanReady),
      ),
      InventoryRecognitionCheckingPermission() => Semantics(
        identifier: InventorySemanticIds.scanLoading.value,
        liveRegion: true,
        child: Text(l10n.inventoryScanPermissionChecking),
      ),
      InventoryRecognitionPermissionDeniedState(:final settingsIntent) => Semantics(
        identifier: InventorySemanticIds.scanError.value,
        liveRegion: true,
        value: settingsIntent == InventoryRecognitionSettingsIntent.openApplicationSettings
            ? l10n.inventoryScanPermissionSettings
            : l10n.inventoryScanPermissionDenied,
        child: Text(
          settingsIntent == InventoryRecognitionSettingsIntent.openApplicationSettings
              ? l10n.inventoryScanPermissionSettings
              : l10n.inventoryScanPermissionDenied,
        ),
      ),
      InventoryRecognitionAcceptedState() => Semantics(
        identifier: InventorySemanticIds.scanResult.value,
        liveRegion: true,
        value: l10n.inventoryScanAccepted,
        child: Text(l10n.inventoryScanAccepted),
      ),
      InventoryRecognitionRejectedState(:final adapterReason, :final inventoryResult) => Semantics(
        identifier: InventorySemanticIds.scanResult.value,
        liveRegion: true,
        value: _rejectionMessage(l10n, adapterReason, inventoryResult),
        child: Text(_rejectionMessage(l10n, adapterReason, inventoryResult)),
      ),
      InventoryRecognitionFailureState() => Semantics(
        identifier: InventorySemanticIds.scanError.value,
        liveRegion: true,
        value: l10n.inventoryScanFailure,
        child: Text(l10n.inventoryScanFailure),
      ),
    };
  }
}

String _rejectionMessage(
  AppLocalizations l10n,
  InventoryRecognitionRejection? adapterReason,
  InventoryActionResult? inventoryResult,
) => switch ((adapterReason, inventoryResult)) {
  (InventoryRecognitionRejection.duplicateEventId, _) ||
  (_, InventoryActionResult.duplicateScan) => l10n.inventoryScanDuplicate,
  (_, InventoryActionResult.unknownProduct) => l10n.inventoryScanUnknown,
  _ => l10n.inventoryScanInvalid,
};
