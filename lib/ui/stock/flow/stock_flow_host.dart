import 'dart:async';
import 'package:fl_app/ui/stock/flow/stock_flow_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Retains one flow owner while its child screens are mounted.
class StockFlowHost extends ConsumerStatefulWidget {
  /// Creates the stock flow host value.
  const StockFlowHost({required this.child, super.key});

  /// The active stage retained by this flow host.
  final Widget child;
  @override
  ConsumerState<StockFlowHost> createState() => _StockFlowHostState();
}

class _StockFlowHostState extends ConsumerState<StockFlowHost> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future<void>.microtask(() async {
        if (mounted) await ref.read(stockFlowStoreProvider.notifier).activate();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(stockFlowStoreProvider);
    return widget.child;
  }
}
