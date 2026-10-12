import 'package:fl_app/app/composition/api/api_client_factory_provider.dart';
import 'package:fl_app/app/locale/app_locale_provider.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/infrastructure/api/api_runtime.dart';
import 'package:fl_app/infrastructure/logistics/api_logistics_service.dart';
import 'package:fl_app/infrastructure/logistics/logistics_api_gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'logistics_providers.g.dart';

/// Creates a stateless gateway whose transport belongs to the calling feature provider.
/// Each flow cancels its own requests when its repository is disposed.
LogisticsApiGateway createLogisticsApiGateway(Ref ref) {
  final session = ref.watch(sessionViewProvider);
  if (session is! SessionReady) throw StateError('Logistics requires an active login session');
  final configuration = session.appConfig;
  final connection = ref.watch(apiClientFactoryProvider(configuration)).create(configuration.apiBaseUrl.toString());
  final cancellation = ApiRequestCancellationScope();
  ref.onDispose(() {
    cancellation
      ..cancel()
      ..dispose();
    connection.close(force: true);
  });
  return LogisticsApiGateway(
    ApiLogisticsService(
      connection,
      () => ref.read(appLocaleControllerProvider).acceptLanguage,
      cancellation.cancellation,
    ),
  );
}

/// UUIDv7 identity for one logical update, retained by the flow for retries.
typedef LogisticsOperationIdFactory = String Function();

/// Logistics operation id factory.
@riverpod
LogisticsOperationIdFactory logisticsOperationIdFactory(Ref ref) =>
    () => const Uuid().v7();
