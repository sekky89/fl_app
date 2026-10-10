import 'package:fl_app/app/config/app_config.dart';
import 'package:fl_app/domain/session/session_repository.dart';
import 'package:fl_app/infrastructure/session/fake_session_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'session_providers.g.dart';

/// Supplies a repository for the authenticated configuration.
@Riverpod(keepAlive: true)
SessionRepository sessionRepository(Ref ref, AppConfig configuration) => const FakeSessionRepository();
