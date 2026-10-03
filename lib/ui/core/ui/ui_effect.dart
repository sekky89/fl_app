import 'package:flutter/widgets.dart';

/// Value identity used to deduplicate one-shot effects within their owner.
@immutable
final class UiEffectId {
  /// Creates a nonempty effect identity.
  const UiEffectId(this.value) : assert(value != '', 'Effect identities must not be empty.');

  /// Nonempty identity value compared by equality.
  final String value;

  @override
  bool operator ==(Object other) => other is UiEffectId && other.value == value;

  @override
  int get hashCode => value.hashCode;
}

/// Generates page- or flow-owned effect IDs without owning effect state.
final class UiEffectIdSequence {
  /// Creates an owner-local effect identity sequence.
  UiEffectIdSequence(this.prefix) : assert(prefix != '', 'Effect identity prefixes must not be empty.');

  /// Owner-local namespace prepended to generated effect identities.
  final String prefix;
  int _sequence = 0;

  /// Allocates the next identity in this owner-local sequence.
  UiEffectId next() => UiEffectId('$prefix:${++_sequence}');
}

/// Marker for one-shot effects emitted by a ViewModel and consumed by a View.
abstract interface class UiEffect {
  /// Identity used to acknowledge and deduplicate this notification.
  UiEffectId get id;
}

/// Determines when an effect is removed from its emitting state.
enum UiEffectConsumption {
  /// Acknowledge after the View completes handling.
  afterHandling,

  /// Acknowledge before handling so route removal cannot prevent cleanup.
  beforeHandling,
}

/// Delivers each effect ID at most once while this page listener is mounted.
///
/// The callback remains View-owned, so feature ViewModels never receive a
/// [BuildContext] or invoke dialogs, snackbars, or navigation directly.
/// Navigation uses [UiEffectConsumption.beforeHandling] because a successful
/// pop or replacement can unmount this listener before post-handling cleanup.
class UiEffectListener<T extends UiEffect> extends StatefulWidget {
  /// Creates a listener whose handling callback remains owned by the View.
  const UiEffectListener({
    required this.effect,
    required this.onEffect,
    required this.onConsumed,
    required this.child,
    this.consumption = UiEffectConsumption.afterHandling,
    super.key,
  });

  /// Pending output from the state owner, or null when none is queued.
  final T? effect;

  /// View-owned asynchronous handler invoked once per new effect identity.
  final Future<void> Function(BuildContext context, T effect) onEffect;

  /// Acknowledges the handled effect to its emitting state owner.
  final ValueChanged<UiEffectId> onConsumed;

  /// Content kept mounted while this wrapper supplies layout or feedback.
  final Widget child;

  /// Whether acknowledgement precedes or follows the asynchronous handler.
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
