import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/infrastructure/api/api_client_factory.dart';
import 'package:fl_app/infrastructure/logging/development_dio_diagnostics.dart';
import 'package:fl_app/infrastructure/session/api_session_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('maps the session snapshot and sends the resolved language', () async {
    final adapter = _JsonAdapter(_configuration());
    final repository = _repository(adapter);

    final configuration = await repository.loadConfiguration();

    expect(adapter.requests.single.path, '/v1/session/configuration');
    expect(adapter.requests.single.headers['Accept-Language'], 'en');
    expect(configuration.currentUser.userId, 'user-1');
    final workflow = configuration.workflows.single;
    expect(workflow.workflowId, 'receiving');
    expect(workflow.rootRouteId, 'receiving.root');
    expect(workflow.steps.single.stepId, 'scan');
    expect(workflow.steps.single.screenId, 'receiving.scan');
    expect(workflow.steps.single.routeId, 'receiving.root');
    final route = configuration.routes.single;
    expect(route.routeId, 'receiving.root');
    expect(route.screenId, 'receiving.scan');
    expect(route.parentRouteId, isNull);
    expect(route.presentation, RoutePresentation.fullscreenDialog);
    expect(route.scope, RouteScope.businessFlow);
  });

  test('rejects an unknown route presentation', () async {
    final repository = _repository(_JsonAdapter(_configuration(presentation: 'sheet')));

    await expectLater(repository.loadConfiguration(), throwsFormatException);
  });

  test('rejects an unknown route scope', () async {
    final repository = _repository(_JsonAdapter(_configuration(scope: 'app')));

    await expectLater(repository.loadConfiguration(), throwsFormatException);
  });
}

ApiSessionRepository _repository(_JsonAdapter adapter) => ApiSessionRepository(
  clientFactory: ApiClientFactory(diagnostics: _AdapterInstaller(adapter)),
  baseUrl: 'https://example.invalid',
  acceptLanguage: () => 'en',
);

Map<String, Object?> _configuration({String presentation = 'fullscreen_dialog', String scope = 'business_flow'}) => {
  'schemaVersion': 2,
  'configurationVersion': 'v1',
  'generatedAt': '2026-01-01T00:00:00Z',
  'currentUser': {'userId': 'user-1', 'displayName': 'User'},
  'workflows': [
    {
      'workflowId': 'receiving',
      'menuOrder': 0,
      'menuLabel': {'ja': '入荷', 'en': 'Receiving'},
      'iconKey': 'inbox',
      'rootRouteId': 'receiving.root',
      'steps': [
        {
          'stepId': 'scan',
          'screenId': 'receiving.scan',
          'routeId': 'receiving.root',
          'title': {'ja': 'スキャン', 'en': 'Scan'},
        },
      ],
    },
  ],
  'routes': [
    {
      'routeId': 'receiving.root',
      'screenId': 'receiving.scan',
      'path': '/receiving',
      'parentRouteId': null,
      'presentation': presentation,
      'scope': scope,
    },
  ],
};

/// Routes the factory-owned Dio transport to an in-memory response.
final class _AdapterInstaller implements DevelopmentDioDiagnostics {
  _AdapterInstaller(this._adapter);

  final HttpClientAdapter _adapter;

  @override
  void attachTo(Dio dio) => dio.httpClientAdapter = _adapter;
}

final class _JsonAdapter implements HttpClientAdapter {
  _JsonAdapter(this._body);

  final Map<String, Object?> _body;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return ResponseBody.fromString(
      jsonEncode(_body),
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
