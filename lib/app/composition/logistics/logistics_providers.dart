import 'package:fl_app/app/composition/api/api_client_factory_provider.dart';
import 'package:fl_app/app/locale/app_locale_provider.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/infrastructure/api/api_client_connection.dart';
import 'package:fl_app/infrastructure/api/api_runtime.dart';
import 'package:fl_app/infrastructure/logistics/api_logistics_service.dart';
import 'package:fl_app/infrastructure/logistics/logistics_api_gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'logistics_providers.g.dart';

/// Creates a stateless gateway with feature-owned waits and session-owned transport.
LogisticsApiGateway createLogisticsApiGateway(Ref ref) {
  final connection = ref.watch(logisticsApiConnectionProvider);
  if (connection == null) throw StateError('Logistics requires an active login session');
  final cancellation = ApiRequestCancellationScope();
  ref.onDispose(() {
    cancellation
      ..cancel()
      ..dispose();
  });
  return LogisticsApiGateway(
    ApiLogisticsService(
      connection,
      () => ref.read(appLocaleControllerProvider).acceptLanguage,
      cancellation.cancellation,
    ),
  );
}

/// Session-owned transport shared across independently disposed feature adapters.
@Riverpod(keepAlive: true)
ApiClientConnection? logisticsApiConnection(Ref ref) {
  ref.watch(bootstrapStoreProvider);
  final session = ref.watch(sessionViewProvider);
  if (session is! SessionReady) return null;
  final configuration = session.appConfig;
  final connection = ref.watch(apiClientFactoryProvider(configuration)).create(configuration.apiBaseUrl.toString());
  ref.onDispose(() => connection.close(force: true));
  return connection;
}

/// UUIDv7 identity for one logical update, retained by the flow for retries.
typedef LogisticsOperationIdFactory = String Function();

/// Logistics operation id factory.
@riverpod
LogisticsOperationIdFactory logisticsOperationIdFactory(Ref ref) =>
    () => const Uuid().v7();
