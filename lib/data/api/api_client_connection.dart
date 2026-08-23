import 'package:api_client_swagger_poc/api_client_swagger_poc.dart';
import 'package:dio/dio.dart';

/// Owns one generated client and the Dio instance backing its lifecycle.
final class ApiClientConnection {
  const ApiClientConnection({required this.client, required this.dio});

  final ApiClient client;
  final Dio dio;

  SessionClient get session => client.session;
  WorkflowsClient get workflows => client.workflows;
  OperationsClient get operations => client.operations;

  void close({bool force = false}) => dio.close(force: force);
}
