import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/domain/putaway/putaway_repository.dart';
import 'package:fl_app/infrastructure/putaway/api_putaway_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'putaway_providers.g.dart';

/// Composes only the data operations used by the putaway flow.
@riverpod
PutawayRepository putawayRepository(Ref ref) => ApiPutawayRepository(createLogisticsApiGateway(ref));
