import 'package:fl_app/app/composition/api/api_client_factory_provider.dart';
import 'package:fl_app/app/config/app_config.dart';
import 'package:fl_app/app/locale/app_locale_provider.dart';
import 'package:fl_app/domain/session/session_repository.dart';
import 'package:fl_app/infrastructure/session/api_session_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'session_providers.g.dart';

/// Supplies a repository for the authenticated configuration.
@Riverpod(keepAlive: true)
SessionRepository sessionRepository(Ref ref, AppConfig configuration) => ApiSessionRepository(
  clientFactory: ref.watch(apiClientFactoryProvider(configuration)),
  baseUrl: configuration.apiBaseUrl.toString(),
  acceptLanguage: () => ref.read(appLocaleControllerProvider).acceptLanguage,
);
