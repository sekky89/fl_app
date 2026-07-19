import 'dart:convert';
import 'dart:io';

import 'package:api_client/api_client.dart';
import 'package:dio/dio.dart';
import 'package:test/test.dart';

void main() {
  late Map<String, Object?> fixture;

  setUpAll(() {
    fixture = jsonDecode(File('test/fixtures/session_configuration.json').readAsStringSync()) as Map<String, Object?>;
  });

  test('deserializes the representative session configuration', () {
    final configuration = standardSerializers.deserializeWith(SessionConfiguration.serializer, fixture);

    expect(configuration, isNotNull);
    expect(configuration!.schemaVersion, 1);
    expect(configuration.configurationVersion, 'fixture-1');
    expect(configuration.currentUser.userId, 'user-1');
    expect(configuration.workflows.single.workflowId, 'inventory');
    expect(configuration.routes, hasLength(2));
    expect(standardSerializers.serializeWith(SessionConfiguration.serializer, configuration), fixture);
  });

  test('sends required locale and bearer authentication metadata', () async {
    late RequestOptions request;
    final dio = Dio(BaseOptions(baseUrl: 'https://example.invalid'));
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          request = options;
          handler.resolve(Response<Object?>(requestOptions: options, statusCode: 200, data: fixture));
        },
      ),
    );
    final client = ApiClient(dio: dio, interceptors: const []);

    final response = await client.getSessionApi().getSessionConfiguration(
      acceptLanguage: 'ja',
      xRequestId: '01901901-9019-7019-8019-019019019019',
    );

    expect(response.data?.configurationVersion, 'fixture-1');
    expect(request.path, '/v1/session/configuration');
    expect(request.headers['Accept-Language'], 'ja');
    expect(request.headers['X-Request-Id'], '01901901-9019-7019-8019-019019019019');
    expect(request.extra['secure'], contains(containsPair('name', 'bearerAuth')));
  });
}
