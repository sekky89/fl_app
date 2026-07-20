import 'dart:math' as math;

import 'package:fl_app/domain/outbox/outbox_sender.dart';

final class OutboxRetryPolicy {
  OutboxRetryPolicy({
    required this.id,
    required this.maxAttempts,
    required this.initialBackoff,
    this.maximumBackoff = const Duration(minutes: 5),
    this.multiplier = 2,
    Set<OutboxSendOutcome> retryableOutcomes = const {OutboxSendOutcome.transientFailure},
  }) : retryableOutcomes = Set.unmodifiable(retryableOutcomes) {
    if (id.isEmpty) throw ArgumentError.value(id, 'id', 'must not be empty');
    if (maxAttempts < 1) throw ArgumentError.value(maxAttempts, 'maxAttempts', 'must be at least one');
    if (initialBackoff.isNegative) {
      throw ArgumentError.value(initialBackoff, 'initialBackoff', 'must not be negative');
    }
    if (maximumBackoff.isNegative) {
      throw ArgumentError.value(maximumBackoff, 'maximumBackoff', 'must not be negative');
    }
    if (maximumBackoff < initialBackoff) {
      throw ArgumentError.value(maximumBackoff, 'maximumBackoff', 'must be at least initialBackoff');
    }
    if (multiplier < 1) throw ArgumentError.value(multiplier, 'multiplier', 'must be at least one');
    if (this.retryableOutcomes.any(
      (outcome) =>
          outcome == OutboxSendOutcome.success ||
          outcome == OutboxSendOutcome.dataConflict ||
          outcome == OutboxSendOutcome.permanentFailure,
    )) {
      throw ArgumentError.value(retryableOutcomes, 'retryableOutcomes', 'contains a non-retryable outcome');
    }
  }

  final String id;
  final int maxAttempts;
  final Duration initialBackoff;
  final Duration maximumBackoff;
  final double multiplier;
  final Set<OutboxSendOutcome> retryableOutcomes;

  bool permitsRetry(OutboxSendOutcome outcome, {required int completedAttempt}) =>
      completedAttempt < maxAttempts && retryableOutcomes.contains(outcome);

  Duration backoffAfter({required int completedAttempt}) {
    if (completedAttempt < 1) {
      throw ArgumentError.value(completedAttempt, 'completedAttempt', 'must be at least one');
    }
    final factor = math.pow(multiplier, completedAttempt - 1);
    final calculatedMicroseconds = initialBackoff.inMicroseconds * factor;
    if (!calculatedMicroseconds.isFinite || calculatedMicroseconds >= maximumBackoff.inMicroseconds) {
      return maximumBackoff;
    }
    return Duration(microseconds: calculatedMicroseconds.round());
  }
}

abstract interface class OutboxRetryPolicyRegistry {
  OutboxRetryPolicy? find(String id);
}

final class FixedOutboxRetryPolicyRegistry implements OutboxRetryPolicyRegistry {
  FixedOutboxRetryPolicyRegistry(Iterable<OutboxRetryPolicy> policies)
    : _policies = Map.unmodifiable({for (final policy in policies) policy.id: policy});

  final Map<String, OutboxRetryPolicy> _policies;

  @override
  OutboxRetryPolicy? find(String id) => _policies[id];
}
