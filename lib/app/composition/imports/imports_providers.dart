import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/domain/imports/imports_repository.dart';
import 'package:fl_app/infrastructure/imports/api_imports_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'imports_providers.g.dart';

/// The imports flow's independent access boundary.
@riverpod
ImportsRepository importsRepository(Ref ref) => ApiImportsRepository(createLogisticsApiGateway(ref));

/// Supplies identities retained by the flow for explicit retries.
@riverpod
LogisticsOperationIdFactory importsOperationIdFactory(Ref ref) => ref.watch(logisticsOperationIdFactoryProvider);
