import 'dart:async';

import 'package:fl_app/ui/putaway/flow/putaway_flow_store.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Retains exactly one putaway store throughout its route subtree.
class PutawayFlowHost extends ConsumerStatefulWidget {
  /// Hosts declared steps without transporting business values through routes.
  const PutawayFlowHost({required this.child, super.key});

  /// Nested route content.
  final Widget child;
  @override
  ConsumerState<PutawayFlowHost> createState() => _PutawayFlowHostState();
}

class _PutawayFlowHostState extends ConsumerState<PutawayFlowHost> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future<void>.microtask(() async {
        if (mounted) await ref.read(putawayFlowStoreProvider.notifier).initialize();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(putawayFlowStoreProvider);
    return widget.child;
  }
}
