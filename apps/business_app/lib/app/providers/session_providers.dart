import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/data/session/session_repository.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/domain/session/session_configuration_validator.dart';
import 'package:fl_app/app/providers/validation_lab_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

final sessionRepositoryProvider = Provider<SessionRepository>((ref) => const FakeSessionRepository());
final uuidProvider = Provider<Uuid>((ref) => const Uuid());
final splashDelayProvider = Provider<Duration>((ref) => const Duration(milliseconds: 450));

enum SessionStatus { splash, unauthenticated, loading, ready, configurationError }

final class SessionState {
  const SessionState._({required this.status, this.configuration, this.issues = const []});
  const SessionState.splash() : this._(status: SessionStatus.splash);
  const SessionState.unauthenticated() : this._(status: SessionStatus.unauthenticated);
  const SessionState.loading() : this._(status: SessionStatus.loading);
  const SessionState.ready(SessionConfiguration configuration)
    : this._(status: SessionStatus.ready, configuration: configuration);
  const SessionState.configurationError(List<ConfigurationIssue> issues)
    : this._(status: SessionStatus.configurationError, issues: issues);

  final SessionStatus status;
  final SessionConfiguration? configuration;
  final List<ConfigurationIssue> issues;
}

final sessionControllerProvider = NotifierProvider<SessionController, SessionState>(SessionController.new);

final class SessionController extends Notifier<SessionState> {
  int _generation = 0;

  @override
  SessionState build() => const SessionState.splash();

  Future<void> bootstrap() async {
    if (state.status != SessionStatus.splash) return;
    await Future<void>.delayed(ref.read(splashDelayProvider));
    if (state.status == SessionStatus.splash) state = const SessionState.unauthenticated();
  }

  Future<void> login() async {
    if (state.status == SessionStatus.loading) return;
    final generation = ++_generation;
    state = const SessionState.loading();
    try {
      ref.read(validationLabControllerProvider.notifier).activatePending();
      final configuration = (await ref.read(sessionRepositoryProvider).loadConfiguration()).immutableCopy();
      if (generation != _generation) return;
      final issues = SessionConfigurationValidator.validate(configuration);
      state = issues.isEmpty ? SessionState.ready(configuration) : SessionState.configurationError(issues);
    } on Object {
      if (generation != _generation) return;
      state = const SessionState.configurationError([]);
    }
  }

  void logout() {
    _endSession();
  }

  /// Ends the login session immediately without allowing page-level dirty
  /// guards to delay authentication teardown.
  void authenticationExpired() {
    _endSession();
  }

  void _endSession() {
    _generation++;
    ref.invalidate(step1ItemsProvider);
    ref.invalidate(step2ItemsProvider);
    state = const SessionState.unauthenticated();
  }
}

typedef Step2Query = ({String workflowId, String step1ItemId});

final step1ItemsProvider = FutureProvider.autoDispose.family<List<Step1Item>, String>(
  (ref, workflowId) => ref.watch(sessionRepositoryProvider).loadStep1Items(workflowId),
);

final step2ItemsProvider = FutureProvider.autoDispose.family<List<Step2Item>, Step2Query>(
  (ref, query) => ref.watch(sessionRepositoryProvider).loadStep2Items(query.workflowId, query.step1ItemId),
);
