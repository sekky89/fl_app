import 'dart:async';

import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/selection/item_selection_contract.dart';
import 'package:fl_app/ui/core/ui/selection/item_selection_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _candidate = LogisticsCandidate(
  id: 1,
  voucherId: 2,
  voucherNumber: 'Voucher-A',
  itemVariantId: 3,
  itemLabel: 'Goods',
  quantity: 4,
);

void main() {
  test('item search uses both label and voucher from the current flow snapshot', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final provider = itemSelectionViewModelProvider(ItemScreenKind.receiving);
    final subscription = container.listen(provider, (_, _) {});
    addTearDown(subscription.close);
    final model = container.read(provider.notifier)..search('GOODS');
    expect(model.visibleRows(const _Data([_candidate])), [_candidate]);
    model.search('voucher-a');
    expect(model.visibleRows(const _Data([_candidate])), [_candidate]);
    expect(model.visibleRows(const _Data([])), isEmpty);
    expect(container.read(provider).search, 'voucher-a');
  });

  test('item commits the candidate and routes only after flow acceptance', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final provider = itemSelectionViewModelProvider(ItemScreenKind.putaway);
    final subscription = container.listen(provider, (_, _) {});
    addTearDown(subscription.close);
    final model = container.read(provider.notifier);
    var accepted = false;
    LogisticsCandidate? selected;
    final actions = ItemSelectionCallbacks(
      onChoose: (candidate) async {
        selected = candidate;
        return accepted;
      },
      onReload: () async => true,
      resolveNextRoute: () => 'location',
    );
    await model.choose(actions, _candidate);
    expect(selected, _candidate);
    expect(container.read(provider).navigationIntent, isNull);
    accepted = true;
    await model.choose(actions, _candidate);
    final intent = container.read(provider).navigationIntent! as OpenRouteNavigationIntent;
    expect(intent.routeId, 'location');
    model.consumeNavigation(intent.id);
    expect(container.read(provider).navigationIntent, isNull);
  });

  test('disposed item choice cannot deliver an effect to the next visit', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final provider = itemSelectionViewModelProvider(ItemScreenKind.receiving);
    final subscription = container.listen(provider, (_, _) {});
    final completion = Completer<bool>();
    final pending = container
        .read(provider.notifier)
        .choose(
          ItemSelectionCallbacks(
            onChoose: (_) => completion.future,
            onReload: () async => true,
            resolveNextRoute: () => throw StateError('Disposed item screen must not navigate'),
          ),
          _candidate,
        );
    container.read(provider.notifier).search('old item');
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

final class _Data implements ItemSelectionData {
  const _Data(this.candidates);
  @override
  final List<LogisticsCandidate> candidates;
  @override
  bool get busy => false;
  @override
  String? get error => null;
}
