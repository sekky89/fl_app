// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';

import 'clients/voucher_imports_client.dart';
import 'clients/session_client.dart';
import 'clients/operations_client.dart';

/// Camel API `v0.2.0`.
///
/// Tenant-scoped session and operation infrastructure API.
/// Business API replacements are pending; initial business models are retained.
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
  ApiClient(Dio dio, {String? baseUrl}) : _dio = dio, _baseUrl = baseUrl;

  final Dio _dio;
  final String? _baseUrl;

  static String get version => '0.2.0';

  VoucherImportsClient? _voucherImports;
  SessionClient? _session;
  OperationsClient? _operations;

  VoucherImportsClient get voucherImports => _voucherImports ??= VoucherImportsClient(_dio, baseUrl: _baseUrl);

  SessionClient get session => _session ??= SessionClient(_dio, baseUrl: _baseUrl);

  OperationsClient get operations => _operations ??= OperationsClient(_dio, baseUrl: _baseUrl);
}
