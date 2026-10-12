import 'dart:async';

import 'package:fl_app/ui/shipping/flow/shipping_flow_store.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Retains exactly one shipping store throughout its route subtree.
class ShippingFlowHost extends ConsumerStatefulWidget {
  /// Hosts declared steps without transporting business values through routes.
  const ShippingFlowHost({required this.child, super.key});

  /// Nested route content.
  final Widget child;
  @override
  ConsumerState<ShippingFlowHost> createState() => _ShippingFlowHostState();
}

class _ShippingFlowHostState extends ConsumerState<ShippingFlowHost> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future<void>.microtask(() async {
        if (mounted) await ref.read(shippingFlowStoreProvider.notifier).initialize();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(shippingFlowStoreProvider);
    return widget.child;
  }
}
