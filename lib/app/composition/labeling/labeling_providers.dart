import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/domain/labeling/labeling_repository.dart';
import 'package:fl_app/infrastructure/labeling/api_labeling_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'labeling_providers.g.dart';

/// Composes only the data operations used by the labeling flow.
@riverpod
LabelingRepository labelingRepository(Ref ref) => ApiLabelingRepository(createLogisticsApiGateway(ref));
