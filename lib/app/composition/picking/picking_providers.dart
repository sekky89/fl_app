import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/domain/picking/picking_repository.dart';
import 'package:fl_app/infrastructure/picking/api_picking_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'picking_providers.g.dart';

/// Composes only the data operations used by the picking flow.
@riverpod
PickingRepository pickingRepository(Ref ref) => ApiPickingRepository(createLogisticsApiGateway(ref));
