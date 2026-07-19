import 'dart:async';

import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/data/session/session_repository.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('logout invalidates an in-flight login completion', () async {
    final repository = _CompletingSessionRepository();
    final container = ProviderContainer(overrides: [sessionRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);

    final controller = container.read(sessionControllerProvider.notifier);
    final login = controller.login();
    expect(container.read(sessionControllerProvider).status, SessionStatus.loading);

    controller.logout();
    repository.configuration.complete(fixtureSessionConfiguration);
    await login;

    expect(container.read(sessionControllerProvider).status, SessionStatus.unauthenticated);
  });
}

final class _CompletingSessionRepository implements SessionRepository {
  final configuration = Completer<SessionConfiguration>();

  @override
  Future<SessionConfiguration> loadConfiguration() => configuration.future;

  @override
  Future<List<Step1Item>> loadStep1Items(String workflowId) async => const [];

  @override
  Future<List<Step2Item>> loadStep2Items(String workflowId, String step1ItemId) async => const [];
}
