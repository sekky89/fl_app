import 'package:flutter/widgets.dart';

final class UiEffectId {
  const UiEffectId(this.value) : assert(value != '');

  final String value;

  @override
  bool operator ==(Object other) => other is UiEffectId && other.value == value;

  @override
  int get hashCode => value.hashCode;
}

/// Generates page- or flow-owned effect IDs without owning effect state.
final class UiEffectIdSequence {
  UiEffectIdSequence(this.prefix) : assert(prefix != '');

  final String prefix;
  int _sequence = 0;

  UiEffectId next() => UiEffectId('$prefix:${++_sequence}');
}

/// Marker for one-shot effects emitted by a ViewModel and consumed by a View.
abstract interface class UiEffect {
  UiEffectId get id;
}

enum UiEffectConsumption { afterHandling, beforeHandling }

/// Delivers each effect ID at most once while this page listener is mounted.
///
/// The callback remains View-owned, so feature ViewModels never receive a
/// [BuildContext] or invoke dialogs, snackbars, or navigation directly.
/// Navigation uses [UiEffectConsumption.beforeHandling] because a successful
/// pop or replacement can unmount this listener before post-handling cleanup.
class UiEffectListener<T extends UiEffect> extends StatefulWidget {
  const UiEffectListener({
    required this.effect,
    required this.onEffect,
    required this.onConsumed,
    required this.child,
    this.consumption = UiEffectConsumption.afterHandling,
    super.key,
  });

  final T? effect;
  final Future<void> Function(BuildContext context, T effect) onEffect;
  final ValueChanged<UiEffectId> onConsumed;
  final Widget child;
  final UiEffectConsumption consumption;

  @override
  State<UiEffectListener<T>> createState() => _UiEffectListenerState<T>();
}

class _UiEffectListenerState<T extends UiEffect> extends State<UiEffectListener<T>> {
  final Set<UiEffectId> _handled = {};

  @override
  void initState() {
    super.initState();
    _schedule(widget.effect);
  }

  @override
  void didUpdateWidget(covariant UiEffectListener<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.effect?.id != widget.effect?.id) _schedule(widget.effect);
  }

  void _schedule(T? effect) {
    if (effect == null || !_handled.add(effect.id)) return;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      if (widget.consumption == UiEffectConsumption.beforeHandling) widget.onConsumed(effect.id);
      await widget.onEffect(context, effect);
      if (mounted && widget.consumption == UiEffectConsumption.afterHandling) widget.onConsumed(effect.id);
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
