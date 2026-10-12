// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';

import 'clients/lots_client.dart';
import 'clients/logistics_client.dart';
import 'clients/csv_import_settings_client.dart';
import 'clients/voucher_imports_client.dart';
import 'clients/voucher_uploads_client.dart';
import 'clients/session_client.dart';

/// Camel API `v0.2.0`.
///
/// Tenant-scoped session configuration, logistics execution, inventory, and CSV import API.
/// The application validates an immutable menu and route snapshot before displaying Menu.
/// Workflow, screen, and route identifiers select code registered in the application;.
/// executable code and arbitrary Widget definitions are never supplied by the server.
///
class ApiClient {
  ApiClient(Dio dio, {String? baseUrl}) : _dio = dio, _baseUrl = baseUrl;

  final Dio _dio;
  final String? _baseUrl;

  static String get version => '0.2.0';

  LotsClient? _lots;
  LogisticsClient? _logistics;
  CsvImportSettingsClient? _csvImportSettings;
  VoucherImportsClient? _voucherImports;
  VoucherUploadsClient? _voucherUploads;
  SessionClient? _session;

  LotsClient get lots => _lots ??= LotsClient(_dio, baseUrl: _baseUrl);

  LogisticsClient get logistics => _logistics ??= LogisticsClient(_dio, baseUrl: _baseUrl);

  CsvImportSettingsClient get csvImportSettings =>
      _csvImportSettings ??= CsvImportSettingsClient(_dio, baseUrl: _baseUrl);

  VoucherImportsClient get voucherImports => _voucherImports ??= VoucherImportsClient(_dio, baseUrl: _baseUrl);

  VoucherUploadsClient get voucherUploads => _voucherUploads ??= VoucherUploadsClient(_dio, baseUrl: _baseUrl);

  SessionClient get session => _session ??= SessionClient(_dio, baseUrl: _baseUrl);
}
