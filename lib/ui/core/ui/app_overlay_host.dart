import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/ui/app_overlay_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Renders application notifications and forwards foreground lifecycle changes.
class AppOverlayHost extends ConsumerStatefulWidget {
  /// Wraps mounted content with lifecycle-aware global notification rendering.
  const AppOverlayHost({required this.child, super.key});

  /// Content kept mounted while this wrapper supplies layout or feedback.
  final Widget child;

  @override
  ConsumerState<AppOverlayHost> createState() => _AppOverlayHostState();
}

class _AppOverlayHostState extends ConsumerState<AppOverlayHost> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    ref.read(appOverlayControllerProvider.notifier).setForeground(isForeground: state == AppLifecycleState.resumed);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(appOverlayControllerProvider);
    final effect = state.isForeground ? state.active : null;
    return Stack(
      fit: StackFit.expand,
      children: [
        widget.child,
        if (effect != null)
          ds.BlockingOverlay(
            semanticId: OverlaySemanticIds.global,
            primaryActionSemanticId: OverlaySemanticIds.primary,
            title: _title(AppLocalizations.of(context), effect.kind),
            message: _message(AppLocalizations.of(context), effect.kind),
            primaryActionLabel: AppLocalizations.of(context).acknowledge,
            onPrimaryAction: () => ref.read(appOverlayControllerProvider.notifier).completeActive(effect.id),
          ),
      ],
    );
  }
}

String _title(AppLocalizations l10n, GlobalOverlayKind kind) => switch (kind) {
  GlobalOverlayKind.authenticationExpired => l10n.globalAuthenticationExpiredTitle,
  GlobalOverlayKind.maintenance => l10n.globalMaintenanceTitle,
  GlobalOverlayKind.forceUpdate => l10n.globalForceUpdateTitle,
  GlobalOverlayKind.serviceUnavailable => l10n.globalServiceUnavailableTitle,
  GlobalOverlayKind.fatalInitialization => l10n.globalFatalInitializationTitle,
};

String _message(AppLocalizations l10n, GlobalOverlayKind kind) => switch (kind) {
  GlobalOverlayKind.authenticationExpired => l10n.globalAuthenticationExpiredMessage,
  GlobalOverlayKind.maintenance => l10n.globalMaintenanceMessage,
  GlobalOverlayKind.forceUpdate => l10n.globalForceUpdateMessage,
  GlobalOverlayKind.serviceUnavailable => l10n.globalServiceUnavailableMessage,
  GlobalOverlayKind.fatalInitialization => l10n.globalFatalInitializationMessage,
};
