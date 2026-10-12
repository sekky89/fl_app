import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/domain/receiving/receiving_repository.dart';
import 'package:fl_app/infrastructure/receiving/api_receiving_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'receiving_providers.g.dart';

/// Composes only the data operations used by the receiving flow.
@riverpod
ReceivingRepository receivingRepository(Ref ref) => ApiReceivingRepository(createLogisticsApiGateway(ref));
