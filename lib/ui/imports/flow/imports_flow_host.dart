import 'dart:async';
import 'package:fl_app/ui/imports/flow/imports_flow_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Retains one flow owner while its child screens are mounted.
class ImportsFlowHost extends ConsumerStatefulWidget {
  /// Creates the imports flow host value.
  const ImportsFlowHost({required this.child, super.key});

  /// The active stage retained by this flow host.
  final Widget child;
  @override
  ConsumerState<ImportsFlowHost> createState() => _ImportsFlowHostState();
}

class _ImportsFlowHostState extends ConsumerState<ImportsFlowHost> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future<void>.microtask(() async {
        if (mounted) await ref.read(importsFlowStoreProvider.notifier).activate();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(importsFlowStoreProvider);
    return widget.child;
  }
}
