import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/receiving/receiving_repository.dart';
import 'package:flutter_test/flutter_test.dart';

enum ReceivingContractScenario { normal, nullableFields, failure }

typedef ReceivingContractFactory = ReceivingRepository Function(ReceivingContractScenario scenario);

void receivingRepositoryContract(String name, ReceivingContractFactory create) {
  group('$name ReceivingRepository arrivals contract', () {
    test('scope selects eligible rows and preserves their model values', () async {
      final repository = create(ReceivingContractScenario.normal);
      expect(await repository.arrivals(7), [candidateForScope(7), candidateForScope(7, second: true)]);
      expect(await repository.arrivals(8), [candidateForScope(8)]);
    });

    test('scope without candidates returns an empty result', () async {
      final repository = create(ReceivingContractScenario.normal);
      expect(await repository.arrivals(999), isEmpty);
    });

    test('nullable descriptive values have a usable display model', () async {
      final repository = create(ReceivingContractScenario.nullableFields);
      final candidate = (await repository.arrivals(7)).single;
      expect(candidate, candidateForScope(7, nullableFields: true));
      expect(candidate.itemLabel, 'ITEM · 2 / 3');
      expect(candidate.workOrderId, isNull);
      expect(candidate.deliveryFromOfficeId, isNull);
      expect(candidate.deliveryToOfficeId, isNull);
    });

    test('business rejection preserves its typed code and retry classification', () async {
      final repository = create(ReceivingContractScenario.failure);
      await expectLater(
        repository.arrivals(7),
        throwsA(
          isA<LogisticsFailure>()
              .having((failure) => failure.code, 'code', 'request.version_conflict')
              .having((failure) => failure.retryable, 'retryable', isTrue)
              .having((failure) => failure.outcome, 'outcome', LogisticsFailureOutcome.notApplied),
        ),
      );
    });
  });
}

LogisticsCandidate candidateForScope(int partnerId, {bool second = false, bool nullableFields = false}) =>
    LogisticsCandidate(
      id: partnerId * 10 + (second ? 1 : 0),
      voucherId: partnerId * 100,
      voucherNumber: 'V-$partnerId',
      itemVariantId: partnerId,
      itemLabel: nullableFields ? 'ITEM · 2 / 3' : 'ITEM · Origin · Spec · 2 / 3',
      quantity: 23,
      voucherType: 'receipt',
      stockType: 'DC',
      workOrderId: nullableFields ? null : partnerId * 1000,
      deliveryFromOfficeId: nullableFields ? null : 10,
      deliveryToOfficeId: nullableFields ? null : 20,
    );
