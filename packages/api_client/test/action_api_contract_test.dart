import 'dart:convert';
import 'dart:io';

import 'package:api_client/api_client.dart';
import 'package:dio/dio.dart';
import 'package:test/test.dart';

void main() {
  group('inventory action contracts', () {
    test('round-trips the action request used by online execution and outbox replay', () {
      final fixture = _readFixture('inventory_action_request.json');

      final request = standardSerializers.deserializeWith(ActionExecutionRequest.serializer, fixture);

      expect(request, isNotNull);
      expect(request!.clientOperationId, '01901901-9019-7019-8019-019019019019');
      expect(request.step1ItemId, 'arrival-20260720-001');
      expect(request.targets.single.itemId, 'line-001');
      expect(request.targets.single.expectedVersion, 'v5');
      expect(request.targets.single.inputs.single.fieldId, 'quantity');
      expect(request.targets.single.inputs.single.value.oneOf.value, 3);
      expect(standardSerializers.serializeWith(ActionExecutionRequest.serializer, request), fixture);
    });

    test('represents an atomic action request containing more than 500 targets', () {
      final fixture = <String, Object?>{
        'clientOperationId': '01901901-9019-7019-8019-019019019019',
        'step1ItemId': 'arrival-20260720-001',
        'targets': [
          for (var index = 0; index < 501; index++)
            {
              'itemId': 'line-${index + 1}',
              'expectedVersion': 'v1',
              'inputs': [
                {'fieldId': 'quantity', 'value': index + 1},
              ],
            },
        ],
      };

      final request = standardSerializers.deserializeWith(ActionExecutionRequest.serializer, fixture);

      expect(request, isNotNull);
      expect(request!.targets, hasLength(501));
      expect(request.targets.last.itemId, 'line-501');
    });

    test('round-trips a target-specific validation error', () {
      final fixture = <String, Object?>{
        'targetItemId': 'line-501',
        'fieldId': 'quantity',
        'code': 'quantity.out_of_range',
        'parameters': [
          {'name': 'maximum', 'value': '999'},
        ],
      };

      final fieldError = standardSerializers.deserializeWith(FieldError.serializer, fixture);

      expect(fieldError, isNotNull);
      expect(fieldError!.targetItemId, 'line-501');
      expect(standardSerializers.serializeWith(FieldError.serializer, fieldError), fixture);
    });

    test('round-trips an immediate action result', () {
      final fixture = _readFixture('inventory_action_result.json');

      final result = standardSerializers.deserializeWith(ActionExecutionResult.serializer, fixture);

      expect(result, isNotNull);
      expect(result!.state, ActionExecutionResultStateEnum.completed);
      expect(result.itemResults.single.state, ActionItemResultStateEnum.completed);
      expect(result.itemResults.single.newVersion, 'v6');
      expect(standardSerializers.serializeWith(ActionExecutionResult.serializer, result), fixture);
    });

    test('round-trips the asynchronous acceptance model', () {
      final fixture = _readFixture('inventory_action_accepted.json');

      final accepted = standardSerializers.deserializeWith(ActionAccepted.serializer, fixture);

      expect(accepted, isNotNull);
      expect(accepted!.state, ActionAcceptedStateEnum.accepted);
      expect(accepted.operationId, 'operation-002');
      expect(standardSerializers.serializeWith(ActionAccepted.serializer, accepted), fixture);
    });

    test('sends the stable idempotency key and serialized action request', () async {
      final requestFixture = _readFixture('inventory_action_request.json');
      final responseFixture = _readFixture('inventory_action_result.json');
      final actionRequest = standardSerializers.deserializeWith(ActionExecutionRequest.serializer, requestFixture)!;
      late RequestOptions request;
      final dio = Dio(BaseOptions(baseUrl: 'https://example.invalid'));
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            request = options;
            handler.resolve(Response<Object?>(requestOptions: options, statusCode: 200, data: responseFixture));
          },
        ),
      );
      final client = ApiClient(dio: dio, interceptors: const []);

      final response = await client.getWorkflowsApi().executeWorkflowAction(
        workflowId: 'inventory',
        actionId: 'confirm',
        acceptLanguage: 'ja',
        idempotencyKey: '01901901-9019-7019-8019-019019019019',
        actionExecutionRequest: actionRequest,
      );

      expect(response.data?.state, ActionExecutionResultStateEnum.completed);
      expect(request.path, '/v1/workflows/inventory/actions/confirm');
      expect(request.method, 'POST');
      expect(request.headers['Accept-Language'], 'ja');
      expect(request.headers['Idempotency-Key'], actionRequest.clientOperationId);
      expect(request.data, requestFixture);
    });
  });
}

Map<String, Object?> _readFixture(String name) {
  return jsonDecode(File('test/fixtures/$name').readAsStringSync()) as Map<String, Object?>;
}
