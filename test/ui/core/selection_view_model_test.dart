import 'dart:async';

import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/selection/partner_selection_contract.dart';
import 'package:fl_app/ui/core/ui/selection/partner_selection_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('search projects fresh flow data and retry keeps the screen draft', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final provider = partnerSelectionViewModelProvider(PartnerScreenKind.receiving);
    final subscription = container.listen(provider, (_, _) {});
    addTearDown(subscription.close);
    final model = container.read(provider.notifier)..search('AL');
    expect(model.visibleRows(const _Data([LogisticsMaster(id: 1, label: 'Alpha')])).single.id, 1);
    expect(model.visibleRows(const _Data([LogisticsMaster(id: 2, label: 'Beta')])), isEmpty);
    var reloads = 0;
    await model.reload(
      PartnerSelectionCallbacks(
        onChoose: (_) async => false,
        onReload: () async {
          reloads++;
          return true;
        },
        resolveNextRoute: () => 'next',
      ),
    );
    expect(reloads, 1);
    expect(container.read(provider).search, 'AL');
  });

  test('choice requires acceptance and emits one consumable navigation effect', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final provider = partnerSelectionViewModelProvider(PartnerScreenKind.picking);
    final subscription = container.listen(provider, (_, _) {});
    addTearDown(subscription.close);
    final model = container.read(provider.notifier);
    var accepted = false;
    final actions = PartnerSelectionCallbacks(
      onChoose: (_) async => accepted,
      onReload: () async => true,
      resolveNextRoute: () => 'office',
    );
    await model.choose(actions, 7);
    expect(container.read(provider).navigationIntent, isNull);
    accepted = true;
    await model.choose(actions, 7);
    final intent = container.read(provider).navigationIntent! as OpenRouteNavigationIntent;
    expect(intent.routeId, 'office');
    model.consumeNavigation(intent.id);
    expect(container.read(provider).navigationIntent, isNull);
  });

  test('late choice after disposal cannot navigate a replacement screen', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final provider = partnerSelectionViewModelProvider(PartnerScreenKind.receiving);
    final subscription = container.listen(provider, (_, _) {});
    final completion = Completer<bool>();
    final pending = container
        .read(provider.notifier)
        .choose(
          PartnerSelectionCallbacks(
            onChoose: (_) => completion.future,
            onReload: () async => true,
            resolveNextRoute: () => throw StateError('Disposed screen must not resolve navigation'),
          ),
          1,
        );
    container.read(provider.notifier).search('old draft');
    subscription.close();
    await container.pump();
    final replacement = container.listen(provider, (_, _) {});
    addTearDown(replacement.close);
    completion.complete(true);
    await pending;
    expect(container.read(provider).search, isEmpty);
    expect(container.read(provider).navigationIntent, isNull);
  });
}

final class _Data implements PartnerSelectionData {
  const _Data(this.organizations);
  @override
  final List<LogisticsMaster> organizations;
  @override
  bool get busy => false;
  @override
  String? get error => null;
}
