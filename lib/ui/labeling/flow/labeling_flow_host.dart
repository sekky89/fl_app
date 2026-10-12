import 'dart:async';

import 'package:fl_app/ui/labeling/flow/labeling_flow_store.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Retains exactly one labeling store throughout its route subtree.
class LabelingFlowHost extends ConsumerStatefulWidget {
  /// Hosts declared steps without transporting business values through routes.
  const LabelingFlowHost({required this.child, super.key});

  /// Nested route content.
  final Widget child;
  @override
  ConsumerState<LabelingFlowHost> createState() => _LabelingFlowHostState();
}

class _LabelingFlowHostState extends ConsumerState<LabelingFlowHost> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future<void>.microtask(() async {
        if (mounted) await ref.read(labelingFlowStoreProvider.notifier).initialize();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(labelingFlowStoreProvider);
    return widget.child;
  }
}
