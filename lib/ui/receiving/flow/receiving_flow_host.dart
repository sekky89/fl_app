import 'dart:async';

import 'package:fl_app/ui/receiving/flow/receiving_flow_store.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Retains exactly one receiving store throughout its route subtree.
class ReceivingFlowHost extends ConsumerStatefulWidget {
  /// Hosts declared steps without transporting business values through routes.
  const ReceivingFlowHost({required this.child, super.key});

  /// Nested route content.
  final Widget child;
  @override
  ConsumerState<ReceivingFlowHost> createState() => _ReceivingFlowHostState();
}

class _ReceivingFlowHostState extends ConsumerState<ReceivingFlowHost> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future<void>.microtask(() async {
        if (mounted) await ref.read(receivingFlowStoreProvider.notifier).initialize();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(receivingFlowStoreProvider);
    return widget.child;
  }
}
