import 'dart:async';

import 'package:design_system/design_system.dart';
import 'package:fl_app/app/providers/validation_lab_providers.dart';
import 'package:fl_app/data/inventory/fixture_inventory_dataset.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/responsive_content.dart';
import 'package:fl_app/ui/validation_lab/view_models/feedback_probe_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ValidationLabScreen extends ConsumerWidget {
  const ValidationLabScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(validationLabControllerProvider);
    final feedbackProbe = ref.watch(feedbackProbeControllerProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.validationLabTitle)),
      body: Semantics(
        identifier: ScreenAutomationIds.validationLab.value,
        container: true,
        child: ResponsiveContent(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.validationLabDescription, style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: AppSpacing.large),
              Text(l10n.validationLabDataProfile, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: AppSpacing.small),
              Semantics(
                identifier: ValidationLabAutomationIds.dataProfile.value,
                value: state.pendingDataProfile.name,
                child: SegmentedButton<InventoryDataProfile>(
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(value: InventoryDataProfile.small, label: Text(l10n.validationLabProfileSmall)),
                    ButtonSegment(value: InventoryDataProfile.medium, label: Text(l10n.validationLabProfileMedium)),
                    ButtonSegment(value: InventoryDataProfile.large, label: Text(l10n.validationLabProfileLarge)),
                  ],
                  selected: {state.pendingDataProfile},
                  onSelectionChanged: (selection) {
                    ref.read(validationLabControllerProvider.notifier).selectDataProfile(selection.single);
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.medium),
              _ProfileSummary(profile: state.pendingDataProfile),
              const SizedBox(height: AppSpacing.large),
              Text(l10n.validationLabSendOutcome, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: AppSpacing.small),
              Semantics(
                identifier: ValidationLabAutomationIds.sendOutcome.value,
                value: state.pendingSendOutcome.name,
                child: DropdownButtonFormField<SendOutcomeFixture>(
                  initialValue: state.pendingSendOutcome,
                  decoration: InputDecoration(labelText: l10n.validationLabSendOutcome),
                  items: [
                    DropdownMenuItem(
                      value: SendOutcomeFixture.onlineSuccess,
                      child: Text(l10n.validationLabSendOnlineSuccess),
                    ),
                    DropdownMenuItem(value: SendOutcomeFixture.offline, child: Text(l10n.validationLabSendOffline)),
                    DropdownMenuItem(
                      value: SendOutcomeFixture.transientFailure,
                      child: Text(l10n.validationLabSendTransientFailure),
                    ),
                    DropdownMenuItem(
                      value: SendOutcomeFixture.pessimisticLockConflict,
                      child: Text(l10n.validationLabSendPessimisticLockConflict),
                    ),
                    DropdownMenuItem(
                      value: SendOutcomeFixture.dataConflict,
                      child: Text(l10n.validationLabSendDataConflict),
                    ),
                  ],
                  onChanged: (outcome) {
                    if (outcome != null) {
                      ref.read(validationLabControllerProvider.notifier).selectSendOutcome(outcome);
                    }
                  },
                ),
              ),
              if (state.hasPendingChanges) ...[
                const SizedBox(height: AppSpacing.medium),
                Semantics(
                  identifier: ValidationLabAutomationIds.pending.value,
                  liveRegion: true,
                  child: Text(l10n.validationLabPendingNotice),
                ),
              ],
              const SizedBox(height: AppSpacing.large),
              Text(l10n.validationLabFeedbackTitle, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: AppSpacing.small),
              Text(l10n.validationLabFeedbackDescription),
              const SizedBox(height: AppSpacing.small),
              Semantics(
                identifier: ValidationLabAutomationIds.feedbackFixture.value,
                value: state.feedbackProbeFixture.name,
                child: DropdownButtonFormField<FeedbackProbeFixture>(
                  initialValue: state.feedbackProbeFixture,
                  decoration: InputDecoration(labelText: l10n.validationLabFeedbackTitle),
                  items: [
                    DropdownMenuItem(value: FeedbackProbeFixture.none, child: Text(l10n.validationLabFeedbackNone)),
                    DropdownMenuItem(
                      value: FeedbackProbeFixture.audioOnly,
                      child: Text(l10n.validationLabFeedbackAudioOnly),
                    ),
                    DropdownMenuItem(
                      value: FeedbackProbeFixture.hapticOnly,
                      child: Text(l10n.validationLabFeedbackHapticOnly),
                    ),
                    DropdownMenuItem(
                      value: FeedbackProbeFixture.audioAndHaptic,
                      child: Text(l10n.validationLabFeedbackAudioAndHaptic),
                    ),
                  ],
                  onChanged: feedbackProbe.phase == FeedbackProbePhase.running
                      ? null
                      : (fixture) {
                          if (fixture != null) {
                            ref.read(validationLabControllerProvider.notifier).selectFeedbackProbeFixture(fixture);
                          }
                        },
                ),
              ),
              const SizedBox(height: AppSpacing.medium),
              Semantics(
                identifier: ValidationLabAutomationIds.feedbackRun.value,
                button: true,
                child: FilledButton(
                  onPressed: feedbackProbe.phase == FeedbackProbePhase.running
                      ? null
                      : () {
                          unawaited(
                            ref
                                .read(feedbackProbeControllerProvider.notifier)
                                .run(ref.read(validationLabControllerProvider).feedbackProbeFixture),
                          );
                        },
                  child: Text(l10n.validationLabFeedbackRun),
                ),
              ),
              const SizedBox(height: AppSpacing.small),
              Semantics(
                identifier: ValidationLabAutomationIds.feedbackStatus.value,
                value: feedbackProbe.observableValue,
                liveRegion: true,
                child: Text(_feedbackProbeLabel(l10n, feedbackProbe.phase)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _feedbackProbeLabel(AppLocalizations l10n, FeedbackProbePhase phase) => switch (phase) {
  FeedbackProbePhase.idle => l10n.validationLabFeedbackIdle,
  FeedbackProbePhase.running => l10n.validationLabFeedbackRunning,
  FeedbackProbePhase.completed => l10n.validationLabFeedbackCompleted,
  FeedbackProbePhase.failed => l10n.validationLabFeedbackFailed,
};

class _ProfileSummary extends StatelessWidget {
  const _ProfileSummary({required this.profile});

  final InventoryDataProfile profile;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final (:shelves, :products) = switch (profile) {
      InventoryDataProfile.small => (shelves: 2, products: 4),
      InventoryDataProfile.medium => (shelves: 50, products: 5000),
      InventoryDataProfile.large => (shelves: 100, products: 5960),
    };
    return Semantics(
      identifier: ValidationLabAutomationIds.dataSummary.value,
      value: '$shelves/$products',
      child: Text(l10n.validationLabProfileSummary(shelves, products)),
    );
  }
}
