import 'package:api_client/api_client.dart';
import 'package:dio/dio.dart';

/// Owns one generated client and the Dio instance backing its lifecycle.
final class ApiClientConnection {
  /// Captures a generated API client and its owned Dio transport.
  const ApiClientConnection({required this.client, required this.dio});

  /// Generated client exposing the API resource groups.
  final ApiClient client;

  /// Transport instance owned by this connection.
  final Dio dio;

  /// API operations for the authenticated session snapshot.
  SessionClient get session => client.session;

  /// API operations for workflow reads and actions.
  WorkflowsClient get workflows => client.workflows;

  /// API operations for polling asynchronous action completion.
  OperationsClient get operations => client.operations;

  /// Closes the owned transport, optionally aborting active requests.
  void close({bool force = false}) => dio.close(force: force);
}
