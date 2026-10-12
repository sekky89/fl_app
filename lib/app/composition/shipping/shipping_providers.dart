import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/domain/shipping/shipping_repository.dart';
import 'package:fl_app/infrastructure/shipping/api_shipping_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shipping_providers.g.dart';

/// Composes only the data operations used by the shipping flow.
@riverpod
ShippingRepository shippingRepository(Ref ref) => ApiShippingRepository(createLogisticsApiGateway(ref));
