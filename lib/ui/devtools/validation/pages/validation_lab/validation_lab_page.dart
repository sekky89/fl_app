import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/domain/validation/api_performance_probe.dart';
import 'package:fl_app/domain/validation/validation_scenario.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/ui/responsive_content.dart';
import 'package:fl_app/ui/devtools/validation/pages/validation_lab/api_performance_probe_controller.dart';
import 'package:fl_app/ui/devtools/validation/pages/validation_lab/feedback_probe_controller.dart';
import 'package:fl_app/ui/devtools/validation/pages/validation_lab/validation_lab_page_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ValidationLabPage extends ConsumerWidget {
  const ValidationLabPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(validationLabPageControllerProvider);
    final feedbackProbe = ref.watch(feedbackProbeControllerProvider);
    final apiProbe = ref.watch(apiPerformanceProbeControllerProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.validationLabTitle)),
      body: Semantics(
        identifier: ScreenSemanticIds.validationLab.value,
        container: true,
        child: ResponsiveContent(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.validationLabDescription, style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: ds.AppSpacing.large),
              Text(l10n.validationLabDataSource, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: ds.AppSpacing.small),
              Semantics(
                identifier: ValidationLabSemanticIds.dataSource.value,
                value: state.pendingDataSource.name,
                child: SegmentedButton<InventoryDataSource>(
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(value: InventoryDataSource.fixture, label: Text(l10n.validationLabDataSourceFixture)),
                    ButtonSegment(value: InventoryDataSource.mockApi, label: Text(l10n.validationLabDataSourceMockApi)),
                  ],
                  selected: {state.pendingDataSource},
                  onSelectionChanged: (selection) {
                    ref.read(validationLabPageControllerProvider.notifier).selectDataSource(selection.single);
                  },
                ),
              ),
              if (state.pendingDataSource == InventoryDataSource.mockApi) ...[
                const SizedBox(height: ds.AppSpacing.small),
                Semantics(
                  identifier: ValidationLabSemanticIds.workflowApiBaseUrl.value,
                  textField: true,
                  child: TextFormField(
                    initialValue: state.pendingApiBaseUrl,
                    decoration: InputDecoration(labelText: l10n.validationLabWorkflowApiBaseUrl),
                    keyboardType: TextInputType.url,
                    autocorrect: false,
                    onChanged: ref.read(validationLabPageControllerProvider.notifier).setApiBaseUrl,
                  ),
                ),
              ],
              const SizedBox(height: ds.AppSpacing.large),
              Text(l10n.validationLabDataProfile, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: ds.AppSpacing.small),
              Semantics(
                identifier: ValidationLabSemanticIds.dataProfile.value,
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
                    ref.read(validationLabPageControllerProvider.notifier).selectDataProfile(selection.single);
                  },
                ),
              ),
              const SizedBox(height: ds.AppSpacing.medium),
              _ProfileSummary(profile: state.pendingDataProfile),
              const SizedBox(height: ds.AppSpacing.large),
              Text(l10n.validationLabSendOutcome, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: ds.AppSpacing.small),
              Semantics(
                identifier: ValidationLabSemanticIds.sendOutcome.value,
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
                    DropdownMenuItem(
                      value: SendOutcomeFixture.serverValidation,
                      child: Text(l10n.validationLabSendServerValidation),
                    ),
                  ],
                  onChanged: (outcome) {
                    if (outcome != null) {
                      ref.read(validationLabPageControllerProvider.notifier).selectSendOutcome(outcome);
                    }
                  },
                ),
              ),
              if (state.hasPendingChanges) ...[
                const SizedBox(height: ds.AppSpacing.medium),
                Semantics(
                  identifier: ValidationLabSemanticIds.pending.value,
                  liveRegion: true,
                  child: Text(l10n.validationLabPendingNotice),
                ),
              ],
              const SizedBox(height: ds.AppSpacing.large),
              Text(l10n.validationLabFeedbackTitle, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: ds.AppSpacing.small),
              Text(l10n.validationLabFeedbackDescription),
              const SizedBox(height: ds.AppSpacing.small),
              Semantics(
                identifier: ValidationLabSemanticIds.feedbackFixture.value,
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
                            ref.read(validationLabPageControllerProvider.notifier).selectFeedbackProbeFixture(fixture);
                          }
                        },
                ),
              ),
              const SizedBox(height: ds.AppSpacing.medium),
              Semantics(
                key: ValueKey<String>(ValidationLabSemanticIds.feedbackRun.value),
                identifier: ValidationLabSemanticIds.feedbackRun.value,
                label: l10n.validationLabFeedbackRun,
                button: true,
                enabled: feedbackProbe.phase != FeedbackProbePhase.running,
                onTap: feedbackProbe.phase == FeedbackProbePhase.running
                    ? null
                    : () {
                        unawaited(
                          ref
                              .read(feedbackProbeControllerProvider.notifier)
                              .run(ref.read(validationLabPageControllerProvider).feedbackProbeFixture),
                        );
                      },
                excludeSemantics: true,
                child: FilledButton(
                  onPressed: feedbackProbe.phase == FeedbackProbePhase.running
                      ? null
                      : () {
                          unawaited(
                            ref
                                .read(feedbackProbeControllerProvider.notifier)
                                .run(ref.read(validationLabPageControllerProvider).feedbackProbeFixture),
                          );
                        },
                  child: Text(l10n.validationLabFeedbackRun),
                ),
              ),
              const SizedBox(height: ds.AppSpacing.small),
              Semantics(
                identifier: ValidationLabSemanticIds.feedbackStatus.value,
                value: feedbackProbe.observableValue,
                liveRegion: true,
                child: Text(_feedbackProbeLabel(l10n, feedbackProbe.phase)),
              ),
              const SizedBox(height: ds.AppSpacing.large),
              Text(l10n.validationLabApiTitle, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: ds.AppSpacing.small),
              Text(l10n.validationLabApiDescription),
              const SizedBox(height: ds.AppSpacing.small),
              Semantics(
                identifier: ValidationLabSemanticIds.apiBaseUrl.value,
                textField: true,
                child: TextFormField(
                  initialValue: apiProbe.baseUrl,
                  enabled: apiProbe.phase != ApiPerformanceProbePhase.running,
                  decoration: InputDecoration(labelText: l10n.validationLabApiBaseUrl),
                  keyboardType: TextInputType.url,
                  autocorrect: false,
                  onChanged: ref.read(apiPerformanceProbeControllerProvider.notifier).setBaseUrl,
                ),
              ),
              const SizedBox(height: ds.AppSpacing.small),
              Semantics(
                identifier: ValidationLabSemanticIds.apiPayload.value,
                value: apiProbe.payload.name,
                child: SegmentedButton<ApiProbePayload>(
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(value: ApiProbePayload.small, label: Text(l10n.validationLabProfileSmall)),
                    ButtonSegment(value: ApiProbePayload.large, label: Text(l10n.validationLabProfileLarge)),
                  ],
                  selected: {apiProbe.payload},
                  onSelectionChanged: apiProbe.phase == ApiPerformanceProbePhase.running
                      ? null
                      : (selection) {
                          ref.read(apiPerformanceProbeControllerProvider.notifier).setPayload(selection.single);
                        },
                ),
              ),
              Semantics(
                identifier: ValidationLabSemanticIds.apiGzip.value,
                toggled: apiProbe.gzip,
                child: SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.validationLabApiGzip),
                  value: apiProbe.gzip,
                  onChanged: apiProbe.phase == ApiPerformanceProbePhase.running
                      ? null
                      : ref.read(apiPerformanceProbeControllerProvider.notifier).setGzip,
                ),
              ),
              Text(l10n.validationLabApiDelay),
              const SizedBox(height: ds.AppSpacing.small),
              Semantics(
                identifier: ValidationLabSemanticIds.apiDelay.value,
                value: apiProbe.delay.inMilliseconds.toString(),
                child: SegmentedButton<int>(
                  showSelectedIcon: false,
                  segments: const [
                    ButtonSegment(value: 0, label: Text('0 ms')),
                    ButtonSegment(value: 100, label: Text('100 ms')),
                    ButtonSegment(value: 500, label: Text('500 ms')),
                  ],
                  selected: {apiProbe.delay.inMilliseconds},
                  onSelectionChanged: apiProbe.phase == ApiPerformanceProbePhase.running
                      ? null
                      : (selection) {
                          ref
                              .read(apiPerformanceProbeControllerProvider.notifier)
                              .setDelay(Duration(milliseconds: selection.single));
                        },
                ),
              ),
              const SizedBox(height: ds.AppSpacing.medium),
              Semantics(
                key: ValueKey<String>(ValidationLabSemanticIds.apiRun.value),
                identifier: ValidationLabSemanticIds.apiRun.value,
                label: l10n.validationLabApiRun,
                button: true,
                enabled: apiProbe.phase != ApiPerformanceProbePhase.running,
                onTap: apiProbe.phase == ApiPerformanceProbePhase.running
                    ? null
                    : ref.read(apiPerformanceProbeControllerProvider.notifier).run,
                excludeSemantics: true,
                child: FilledButton(
                  onPressed: apiProbe.phase == ApiPerformanceProbePhase.running
                      ? null
                      : ref.read(apiPerformanceProbeControllerProvider.notifier).run,
                  child: Text(l10n.validationLabApiRun),
                ),
              ),
              const SizedBox(height: ds.AppSpacing.small),
              Semantics(
                identifier: ValidationLabSemanticIds.apiStatus.value,
                value: apiProbe.observableValue,
                liveRegion: true,
                child: Text(_apiProbeLabel(l10n, apiProbe)),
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

String _apiProbeLabel(AppLocalizations l10n, ApiPerformanceProbeState state) {
  final result = state.result;
  if (result != null) {
    String milliseconds(Duration value) => (value.inMicroseconds / 1000).toStringAsFixed(1);
    return l10n.validationLabApiResult(
      result.itemCount,
      result.responseBodyBytes,
      milliseconds(result.total),
      milliseconds(result.asynchronousWaitApproximation),
      milliseconds(result.responseTransform),
      milliseconds(result.generatedModelConversionApproximation),
    );
  }
  return switch (state.phase) {
    ApiPerformanceProbePhase.idle => l10n.validationLabApiIdle,
    ApiPerformanceProbePhase.running => l10n.validationLabApiRunning,
    ApiPerformanceProbePhase.completed => l10n.validationLabApiCompleted,
    ApiPerformanceProbePhase.failed => l10n.validationLabApiFailed,
  };
}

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
      identifier: ValidationLabSemanticIds.dataSummary.value,
      value: '$shelves/$products',
      child: Text(l10n.validationLabProfileSummary(shelves, products)),
    );
  }
}
