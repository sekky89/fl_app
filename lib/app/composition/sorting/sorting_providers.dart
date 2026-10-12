import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/domain/sorting/sorting_repository.dart';
import 'package:fl_app/infrastructure/sorting/api_sorting_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sorting_providers.g.dart';

/// Composes only the data operations used by the sorting flow.
@riverpod
SortingRepository sortingRepository(Ref ref) => ApiSortingRepository(createLogisticsApiGateway(ref));
