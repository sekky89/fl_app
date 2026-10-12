import 'dart:async';

import 'package:fl_app/ui/picking/flow/picking_flow_store.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Retains exactly one picking store throughout its route subtree.
class PickingFlowHost extends ConsumerStatefulWidget {
  /// Hosts declared steps without transporting business values through routes.
  const PickingFlowHost({required this.child, super.key});

  /// Nested route content.
  final Widget child;
  @override
  ConsumerState<PickingFlowHost> createState() => _PickingFlowHostState();
}

class _PickingFlowHostState extends ConsumerState<PickingFlowHost> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future<void>.microtask(() async {
        if (mounted) await ref.read(pickingFlowStoreProvider.notifier).initialize();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(pickingFlowStoreProvider);
    return widget.child;
  }
}
