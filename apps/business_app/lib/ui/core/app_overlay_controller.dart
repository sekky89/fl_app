import 'dart:collection';

import 'package:flutter_riverpod/flutter_riverpod.dart';

enum GlobalOverlayPriority { normal, high, critical }

enum GlobalOverlayKind { authenticationExpired, maintenance, forceUpdate, serviceUnavailable, fatalInitialization }

final class GlobalOverlayEffect {
  const GlobalOverlayEffect({required this.id, required this.kind, required this.priority, this.sessionUserId})
    : assert(id != ''),
      assert(sessionUserId == null || sessionUserId != '');

  final String id;
  final GlobalOverlayKind kind;
  final GlobalOverlayPriority priority;

  /// Null means the notification belongs to the App rather than one login.
  final String? sessionUserId;
}

final class AppOverlayState {
  AppOverlayState({this.active, List<GlobalOverlayEffect> queued = const [], this.isForeground = true})
    : queued = UnmodifiableListView(queued);

  final GlobalOverlayEffect? active;
  final List<GlobalOverlayEffect> queued;
  final bool isForeground;
}

final appOverlayControllerProvider = NotifierProvider<AppOverlayController, AppOverlayState>(AppOverlayController.new);

/// Owns only global notification ordering. Rendering remains in [AppOverlayHost].
final class AppOverlayController extends Notifier<AppOverlayState> {
  final Set<String> _seenIds = {};

  @override
  AppOverlayState build() => AppOverlayState();

  void enqueue(GlobalOverlayEffect effect) {
    if (!_seenIds.add(effect.id)) return;
    final active = state.active;
    if (active == null) {
      state = AppOverlayState(active: effect, queued: state.queued, isForeground: state.isForeground);
      return;
    }

    final queued = state.queued.toList();
    final insertionIndex = queued.indexWhere((candidate) => candidate.priority.index < effect.priority.index);
    if (insertionIndex < 0) {
      queued.add(effect);
    } else {
      queued.insert(insertionIndex, effect);
    }
    state = AppOverlayState(active: active, queued: queued, isForeground: state.isForeground);
  }

  void completeActive(String effectId) {
    if (state.active?.id != effectId) return;
    _promote(state.queued);
  }

  void setForeground(bool isForeground) {
    if (state.isForeground == isForeground) return;
    state = AppOverlayState(active: state.active, queued: state.queued, isForeground: isForeground);
  }

  /// Removes only effects owned by the ending Login session.
  void discardForLogout(String userId) {
    final queued = state.queued.where((effect) => effect.sessionUserId != userId).toList();
    if (state.active?.sessionUserId == userId) {
      _promote(queued);
    } else if (queued.length != state.queued.length) {
      state = AppOverlayState(active: state.active, queued: queued, isForeground: state.isForeground);
    }
  }

  void _promote(List<GlobalOverlayEffect> queued) {
    state = AppOverlayState(
      active: queued.firstOrNull,
      queued: queued.length > 1 ? queued.sublist(1) : const [],
      isForeground: state.isForeground,
    );
  }
}
