import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/receiving/receiving_repository.dart';
import 'package:fl_app/infrastructure/api/api_client_factory.dart';
import 'package:fl_app/infrastructure/api/api_runtime.dart';
import 'package:fl_app/infrastructure/logistics/api_logistics_service.dart';
import 'package:fl_app/infrastructure/logistics/logistics_api_gateway.dart';
import 'package:fl_app/infrastructure/receiving/api_receiving_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/receiving_repository_contract.dart';

void main() {
  receivingRepositoryContract('production adapter', (scenario) {
    final client = const ApiClientFactory().create('https://example.invalid');
    final cancellation = ApiRequestCancellationScope();
    addTearDown(cancellation.dispose);
    addTearDown(() => client.dio.close(force: true));
    client.dio.httpClientAdapter = _ReceivingAdapter(scenario);
    return ApiReceivingRepository(
      LogisticsApiGateway(ApiLogisticsService(client, () => 'ja', cancellation.cancellation)),
    );
  });
  receivingRepositoryContract('controllable Fake', _FakeReceivingRepository.new);
}

class _ReceivingAdapter implements HttpClientAdapter {
  _ReceivingAdapter(this.scenario);
  final ReceivingContractScenario scenario;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (options.path != '/v1/logistics/candidates' || options.uri.queryParameters['kind'] != 'receiving') {
      return _json({'code': 'unexpected_scope'}, 400);
    }
    if (scenario == ReceivingContractScenario.failure) {
      return _json({'code': 'request.version_conflict'}, 409);
    }
    final partner = int.parse(options.uri.queryParameters['partnerOrgId']!);
    if (partner == 999) return _json({'items': <Object>[], 'nextAfterId': null}, 200);
    final nullable = scenario == ReceivingContractScenario.nullableFields;
    final second = options.queryParameters['afterId'] != null;
    return _json({
      'items': [_candidateDto(partner, second: second, nullableFields: nullable)],
      'nextAfterId': !nullable && partner == 7 && !second ? partner * 10 : null,
    }, 200);
  }

  @override
  void close({bool force = false}) {}
}

Map<String, Object?> _candidateDto(int partner, {required bool second, required bool nullableFields}) => {
  'voucherDetailId': partner * 10 + (second ? 1 : 0),
  'voucherId': partner * 100,
  'transactionId': 1,
  'voucherNumber': 'V-$partner',
  'voucherType': 'receipt',
  'itemVariantId': partner,
  'itemCode': 'ITEM',
  'origin': nullableFields ? null : 'Origin',
  'specification': nullableFields ? null : 'Spec',
  'packageQuantity': 2,
  'looseQuantity': 3,
  'unitsPerPackage': 10,
  'quantity': 23,
  'logisticsStockTypeCode': 'DC',
  'deliveryFromOfficeId': nullableFields ? null : 10,
  'deliveryToOfficeId': nullableFields ? null : 20,
  'finalDeliveryToOfficeId': null,
  'workOrderId': nullableFields ? null : partner * 1000,
};

ResponseBody _json(Map<String, Object?> body, int status) => ResponseBody.fromString(
  jsonEncode(body),
  status,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  },
);

class _FakeReceivingRepository implements ReceivingRepository {
  _FakeReceivingRepository(this.scenario);
  final ReceivingContractScenario scenario;

  @override
  Future<List<LogisticsCandidate>> arrivals(int partnerId) async {
    if (scenario == ReceivingContractScenario.failure) {
      throw const LogisticsFailure(
        'request.version_conflict',
        retryable: true,
        outcome: LogisticsFailureOutcome.notApplied,
      );
    }
    if (partnerId == 999) return const [];
    final nullable = scenario == ReceivingContractScenario.nullableFields;
    return List.unmodifiable([
      candidateForScope(partnerId, nullableFields: nullable),
      if (!nullable && partnerId == 7) candidateForScope(partnerId, second: true),
    ]);
  }

  @override
  Never noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('Unexpected test dependency call: ${invocation.memberName}');
}
