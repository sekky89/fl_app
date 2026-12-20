import 'dart:async';
import 'dart:typed_data';

import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/composition/imports/imports_providers.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/composition/stock/stock_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/domain/core/operation_cancellation.dart';
import 'package:fl_app/domain/imports/imports_repository.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/session/business_screen_id.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/domain/stock/stock_repository.dart';
import 'package:fl_app/routing/app_router.dart';
import 'package:fl_app/ui/imports/screens/scope/imports_scope_view_model.dart';
import 'package:fl_app/ui/imports/screens/upload/imports_upload_view_model.dart';
import 'package:fl_app/ui/stock/screens/counts/stock_counts_view_model.dart';
import 'package:fl_app/ui/stock/screens/overview/stock_overview_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/fixture_session_repository.dart';

void main() {
  for (final workflow in ['stock', 'imports']) {
    for (final exit in ['menu', 'logout', 'expiry']) {
      testWidgets('$workflow preserves parent input on pop and cancels child work on $exit', (tester) async {
        final stock = _StockRepository();
        final imports = _ImportsRepository();
        final configuration = _configuration(workflow);
        final container = ProviderContainer(
          overrides: [
            sessionRepositoryProvider.overrideWith(
              (ref, config) => FixtureSessionRepository(configuration: configuration),
            ),
            startupAuthenticationServiceProvider.overrideWith((ref, config) => _Authentication()),
            stockRepositoryProvider.overrideWithValue(stock),
            importsRepositoryProvider.overrideWithValue(imports),
          ],
        );
        addTearDown(container.dispose);
        await tester.pumpWidget(UncontrolledProviderScope(container: container, child: const App()));
        await tester.pumpAndSettle();
        final router = container.read(routerProvider)..go('/$workflow');
        await tester.pumpAndSettle();
        if (workflow == 'stock') {
          container.read(stockOverviewViewModelProvider.notifier).setOwner(1);
        } else {
          container.read(importsScopeViewModelProvider.notifier).setPartner(1);
        }
        await tester.pumpAndSettle();
        final screen = workflow == 'stock' ? BusinessScreenIds.stockCounts : BusinessScreenIds.importsUpload;
        final path = configuration.routes.singleWhere((route) => route.screenId == screen).path;
        final destination = workflow == 'stock' ? '$path?ownerOrgId=1&countId=1' : '$path?partnerId=1&settingId=1';
        unawaited(router.push<void>(destination));
        await tester.pumpAndSettle();
        router.pop();
        await tester.pumpAndSettle();
        if (workflow == 'stock') {
          expect(container.read(stockOverviewViewModelProvider).ownerOrgId, 1);
        } else {
          expect(container.read(importsScopeViewModelProvider).partnerId, 1);
        }
        unawaited(router.push<void>(destination));
        await tester.pumpAndSettle();
        late Future<void> pending;
        if (workflow == 'stock') {
          final vm = container.read(stockCountsViewModelProvider(1, countId: 1).notifier)..setQuantity('2');
          pending = vm.recordCount();
        } else {
          final vm = container.read(importsUploadViewModelProvider(1, 1).notifier)..setCsv('value');
          await vm.importCsv();
          pending = vm.refreshImport();
        }
        await tester.pump();
        final cancellation = workflow == 'stock' ? stock.cancellation : imports.cancellation;
        expect(cancellation, isNotNull);
        expect(cancellation!.isCancelled, isFalse);
        switch (exit) {
          case 'menu':
            router.go('/menu');
          case 'logout':
            await container.read(bootstrapStoreProvider.notifier).logout();
          case 'expiry':
            await container.read(bootstrapStoreProvider.notifier).authenticationExpired();
        }
        await tester.pumpAndSettle();
        expect(cancellation.isCancelled, isTrue);
        if (workflow == 'stock') {
          stock.pending.complete(_count.copyWith(countedQuantity: 2, version: 2));
        } else {
          imports.pending.complete(const LogisticsImportJob(id: 1, state: 'uploaded'));
        }
        await pending;
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        if (exit != 'menu') {
          await container.read(bootstrapStoreProvider.notifier).authenticate();
          await tester.pumpAndSettle();
        }
        router.go('/$workflow');
        await tester.pumpAndSettle();
        if (workflow == 'stock') {
          expect(container.read(stockOverviewViewModelProvider).ownerOrgId, isNull);
        } else {
          expect(container.read(importsScopeViewModelProvider).partnerId, isNull);
        }
        await tester.pumpWidget(const SizedBox());
        await tester.pumpAndSettle();
      });
    }
  }
}

SessionConfiguration _configuration(String workflow) {
  final stages = BusinessScreenIds.workflowStages[workflow]!;
  final paths = <String, String>{};
  for (final stage in stages) {
    paths[stage.stepId] = stage.parentStepId == null ? '/$workflow' : '${paths[stage.parentStepId]}/${stage.stepId}';
  }
  return SessionConfiguration(
    schemaVersion: 2,
    configurationVersion: 'lifecycle',
    currentUser: const CurrentUser(userId: 'test', displayName: 'Test'),
    workflows: [
      WorkflowDefinition(
        workflowId: workflow,
        menuOrder: 0,
        menuLabel: LocalizedText(ja: workflow, en: workflow),
        iconKey: 'logistics',
        rootRouteId: stages.first.stepId,
        steps: [
          for (final stage in stages)
            WorkflowStepDefinition(
              stepId: stage.stepId,
              screenId: stage.screenId,
              routeId: stage.stepId,
              title: LocalizedText(ja: stage.stepId, en: stage.stepId),
            ),
        ],
      ),
    ],
    routes: [
      for (final stage in stages)
        RouteDefinition(
          routeId: stage.stepId,
          screenId: stage.screenId,
          path: paths[stage.stepId]!,
          parentRouteId: stage.parentStepId,
          presentation: RoutePresentation.page,
          scope: stage.parentStepId == null ? RouteScope.businessFlow : RouteScope.page,
        ),
    ],
  );
}

const _count = LogisticsCount(id: 1, stockBalanceId: 1, baselineQuantity: 2, version: 1);
const _stock = LogisticsStock(
  id: 1,
  ownerOrgId: 1,
  itemVariantId: 1,
  locationId: 1,
  lotId: 1,
  stockStatusId: 1,
  quantity: 2,
  reservedQuantity: 0,
  availableQuantity: 2,
);
const _setting = LogisticsCsvSetting(
  id: 1,
  orgId: 1,
  code: 'test',
  name: 'Test',
  skipRecords: 0,
  mappings: [
    LogisticsCsvMapping(
      voucherType: 'arrival',
      columns: [LogisticsCsvColumn(number: 1, field: 'transaction.voucherNumber')],
    ),
  ],
);
const _masters = LogisticsMasters(organizations: [LogisticsMaster(id: 1, label: 'Owner')]);

class _StockRepository implements StockRepository {
  final pending = Completer<LogisticsCount>();
  OperationCancellation? cancellation;
  @override
  Future<LogisticsMasters> masters() async => _masters;
  @override
  Future<List<LogisticsStock>> stocks(int ownerOrgId, {OperationCancellation? cancellation}) async => [_stock];
  @override
  Future<List<LogisticsReservation>> reservations({OperationCancellation? cancellation}) async => [];
  @override
  Future<List<LogisticsCount>> counts({OperationCancellation? cancellation}) async => [_count];
  @override
  Future<LogisticsCount> recordCount(
    LogisticsCount count,
    num quantity,
    String operationKey, {
    OperationCancellation? cancellation,
  }) {
    this.cancellation = cancellation;
    return pending.future;
  }

  @override
  Never noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('Unexpected test dependency call: ${invocation.memberName}');
}

class _ImportsRepository implements ImportsRepository {
  final pending = Completer<LogisticsImportJob>();
  OperationCancellation? cancellation;
  @override
  Future<LogisticsMasters> masters() async => _masters;
  @override
  Future<List<LogisticsCsvSetting>> csvSettings(int orgId, int? officeId) async => [_setting];
  @override
  Future<LogisticsImportJob> importCsv(
    LogisticsCsvSetting setting,
    String voucherType,
    String fileName,
    Uint8List bytes,
    String createKey,
    String uploadKey,
    LogisticsCsvEncoding encoding, {
    OperationCancellation? cancellation,
  }) {
    this.cancellation = cancellation;
    return Future.syncValue(const LogisticsImportJob(id: 1, state: 'uploaded'));
  }

  @override
  Future<LogisticsImportJob> importStatus(int id, {OperationCancellation? cancellation}) {
    this.cancellation = cancellation;
    return pending.future;
  }

  @override
  Never noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('Unexpected test dependency call: ${invocation.memberName}');
}

class _Authentication implements AuthenticationService {
  @override
  Future<AuthenticationState> restore() async =>
      const AuthenticationSignedIn(AuthenticatedUser(userId: 'test', displayName: 'Test'));
  @override
  Future<AuthenticationSignedIn> signIn() async =>
      const AuthenticationSignedIn(AuthenticatedUser(userId: 'test', displayName: 'Test'));
  @override
  Future<void> signOut() async {}
  @override
  Future<void> clearCredentials() async {}
  @override
  Future<String?> accessToken() async => null;
  @override
  Future<String?> refreshAccessToken() async => null;
}
