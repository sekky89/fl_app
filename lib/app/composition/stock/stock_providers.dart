import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/domain/stock/stock_repository.dart';
import 'package:fl_app/infrastructure/stock/api_stock_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'stock_providers.g.dart';

/// The stock flow's independent access boundary.
@riverpod
StockRepository stockRepository(Ref ref) => ApiStockRepository(createLogisticsApiGateway(ref));

/// Supplies identities retained by the flow for explicit retries.
@riverpod
LogisticsOperationIdFactory stockOperationIdFactory(Ref ref) => ref.watch(logisticsOperationIdFactoryProvider);
