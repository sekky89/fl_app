// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';

import 'clients/session_client.dart';
import 'clients/workflows_client.dart';
import 'clients/operations_client.dart';
import 'clients/masters_client.dart';
import 'clients/business_documents_client.dart';
import 'clients/warehouse_works_client.dart';
import 'clients/inventory_client.dart';

/// Camel API `v0.2.0`.
///
/// Tenant-scoped API for warehouse master data, inventory posting, counts,.
/// and the existing concept-validation workflows.
///
/// The application loads up to eight workflow definitions during Session loading.
/// Every workflow starts with a Step 1 list. Selecting a Step 1 item opens a.
/// Step 2 list where registered actions can be executed.
///
/// Workflow, screen, route, and action identifiers select code already registered.
/// in the application. This contract never permits the server to send executable.
/// code or arbitrary Widget definitions.
///
class ApiClient {
  ApiClient(
    Dio dio, {
    String? baseUrl,
  })  : _dio = dio,
        _baseUrl = baseUrl;

  final Dio _dio;
  final String? _baseUrl;

  static String get version => '0.2.0';

  SessionClient? _session;
  WorkflowsClient? _workflows;
  OperationsClient? _operations;
  MastersClient? _masters;
  BusinessDocumentsClient? _businessDocuments;
  WarehouseWorksClient? _warehouseWorks;
  InventoryClient? _inventory;

  SessionClient get session => _session ??= SessionClient(_dio, baseUrl: _baseUrl);

  WorkflowsClient get workflows => _workflows ??= WorkflowsClient(_dio, baseUrl: _baseUrl);

  OperationsClient get operations => _operations ??= OperationsClient(_dio, baseUrl: _baseUrl);

  MastersClient get masters => _masters ??= MastersClient(_dio, baseUrl: _baseUrl);

  BusinessDocumentsClient get businessDocuments => _businessDocuments ??= BusinessDocumentsClient(_dio, baseUrl: _baseUrl);

  WarehouseWorksClient get warehouseWorks => _warehouseWorks ??= WarehouseWorksClient(_dio, baseUrl: _baseUrl);

  InventoryClient get inventory => _inventory ??= InventoryClient(_dio, baseUrl: _baseUrl);
}
