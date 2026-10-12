import 'dart:async';

import 'package:fl_app/ui/sorting/flow/sorting_flow_store.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Retains exactly one sorting store throughout its route subtree.
class SortingFlowHost extends ConsumerStatefulWidget {
  /// Hosts declared steps without transporting business values through routes.
  const SortingFlowHost({required this.child, super.key});

  /// Nested route content.
  final Widget child;
  @override
  ConsumerState<SortingFlowHost> createState() => _SortingFlowHostState();
}

class _SortingFlowHostState extends ConsumerState<SortingFlowHost> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future<void>.microtask(() async {
        if (mounted) await ref.read(sortingFlowStoreProvider.notifier).initialize();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(sortingFlowStoreProvider);
    return widget.child;
  }
}
