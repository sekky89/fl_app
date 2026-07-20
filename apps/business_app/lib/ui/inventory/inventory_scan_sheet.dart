import 'dart:async';

import 'package:design_system/design_system.dart';
import 'package:fl_app/app/providers/app_clock_provider.dart';
import 'package:fl_app/app/providers/user_feedback_providers.dart';
import 'package:fl_app/core/feedback/user_feedback.dart';
import 'package:fl_app/data/inventory/image_recognition_inventory_adapter.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/inventory/view_models/inventory_recognition_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_recognition/image_recognition.dart';

/// Mobile-shaped scan surface backed by the deterministic recognition fixture.
///
/// A native camera adapter can replace the session provider without changing
/// this screen or the inventory flow. Web intentionally exposes fixture replay
/// controls instead of pretending to provide a production camera experience.
class InventoryScanSheet extends ConsumerStatefulWidget {
  const InventoryScanSheet({
    required this.flowInstanceId,
    required this.productCode,
    required this.onAccepted,
    super.key,
  });

  final String flowInstanceId;
  final String productCode;
  final VoidCallback onAccepted;

  @override
  ConsumerState<InventoryScanSheet> createState() => _InventoryScanSheetState();
}

class _InventoryScanSheetState extends ConsumerState<InventoryScanSheet> {
  static const _eventId = 'fixture-scan-event';

  int _fixtureStep = 0;
  bool _closing = false;
  String? _acceptedEventId;
  late final InventoryRecognitionController _controller;
  late final ImageRecognitionSession _session;

  @override
  void initState() {
    super.initState();
    _controller = ref.read(inventoryRecognitionControllerProvider(widget.flowInstanceId).notifier);
    _session = ref.read(inventoryRecognitionSessionProvider(widget.flowInstanceId));
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(_controller.start());
    });
  }

  @override
  void dispose() {
    unawaited(_controller.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = inventoryRecognitionControllerProvider(widget.flowInstanceId);
    final recognition = ref.watch(provider);
    ref.listen(provider, (_, next) {
      if (next case InventoryRecognitionAcceptedState(:final scanResult) when scanResult.eventId != _acceptedEventId) {
        _acceptedEventId = scanResult.eventId;
        _performFeedback(audio: AudioFeedbackCue.scanAccepted, haptic: HapticFeedbackCue.scanAccepted);
        widget.onAccepted();
      } else if (next case InventoryRecognitionRejectedState(
        :final adapterReason,
      ) when adapterReason != InventoryRecognitionRejection.duplicateEventId) {
        _performFeedback(audio: AudioFeedbackCue.warning, haptic: HapticFeedbackCue.warning);
      } else if (next is InventoryRecognitionFailureState) {
        _performFeedback(audio: AudioFeedbackCue.error, haptic: HapticFeedbackCue.error);
      }
    });

    return Semantics(
      identifier: ScreenAutomationIds.inventoryScan.value,
      container: true,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.medium),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(l10n.inventoryScanTitle, style: Theme.of(context).textTheme.headlineSmall)),
                    IconButton(
                      tooltip: l10n.cancel,
                      onPressed: _closing ? null : _close,
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.small),
                Text(l10n.inventoryScanFixtureDescription),
                const SizedBox(height: AppSpacing.medium),
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 280),
                    child: Semantics(
                      identifier: InventoryAutomationIds.scanViewport.value,
                      label: l10n.inventoryScanViewport,
                      container: true,
                      child: AspectRatio(
                        aspectRatio: 4 / 3,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(AppRadii.large),
                          ),
                          child: const Center(child: Icon(Icons.qr_code_scanner_rounded, size: 80)),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.medium),
                _RecognitionStatus(state: recognition),
                const SizedBox(height: AppSpacing.medium),
                AppButton(
                  automationId: InventoryAutomationIds.scanConfirm.value,
                  label: l10n.inventoryScanReplayFixture,
                  onPressed: _closing ? null : _replayNextFixtureEvent,
                ),
                const SizedBox(height: AppSpacing.small),
                AppButton(
                  automationId: InventoryAutomationIds.scanCancel.value,
                  label: l10n.inventoryScanClose,
                  variant: AppButtonVariant.secondary,
                  onPressed: _closing ? null : _close,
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
    final session = _session;
    if (session is! FixtureImageRecognitionSession) {
      return;
    }
    final token = session.activeRunToken;
    if (token == null) return;

    switch (_fixtureStep) {
      case 0:
      case 1:
        session.emitResult(
          RecognitionResult(
            id: _eventId,
            capturedAt: ref.read(appClockProvider).now().toUtc(),
            values: [RecognitionValue(kind: RecognitionValueKind.machineReadableCode, text: widget.productCode)],
          ),
          runToken: token,
        );
      default:
        session.emitFailure(
          const RecognitionFailure(
            kind: RecognitionFailureKind.interrupted,
            message: 'fixture camera interrupted',
            isRetryable: true,
          ),
          runToken: token,
        );
    }
    setState(() => _fixtureStep++);
  }

  Future<void> _close() async {
    if (_closing) return;
    setState(() => _closing = true);
    // Release the platform camera before waiting for route/provider teardown.
    // Controller disposal remains the owner of subscriptions and final cleanup.
    await _session.stop();
    unawaited(_controller.dispose());
    if (mounted) Navigator.of(context).pop();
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
        identifier: InventoryAutomationIds.scanLoading.value,
        liveRegion: true,
        child: Text(l10n.inventoryScanReady),
      ),
      InventoryRecognitionAcceptedState() => Semantics(
        identifier: InventoryAutomationIds.scanResult.value,
        liveRegion: true,
        value: 'accepted',
        child: Text(l10n.inventoryScanAccepted),
      ),
      InventoryRecognitionRejectedState(:final adapterReason, :final inventoryResult) => Semantics(
        identifier: InventoryAutomationIds.scanResult.value,
        liveRegion: true,
        value: 'rejected',
        child: Text(
          adapterReason == InventoryRecognitionRejection.duplicateEventId
              ? l10n.inventoryScanDuplicate
              : inventoryResult == null
              ? l10n.inventoryScanInvalid
              : l10n.inventoryScanUnknown,
        ),
      ),
      InventoryRecognitionFailureState() => Semantics(
        identifier: InventoryAutomationIds.scanError.value,
        liveRegion: true,
        value: 'failure',
        child: Text(l10n.inventoryScanFailure),
      ),
    };
  }
}
