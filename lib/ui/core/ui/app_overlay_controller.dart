import 'dart:collection';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_overlay_controller.freezed.dart';
part 'app_overlay_controller.g.dart';

/// Ordering of pending global notifications; active notifications are not preempted.
enum GlobalOverlayPriority {
  /// Routine global feedback.
  normal,

  /// Urgent feedback ordered before routine pending effects.
  high,

  /// Highest-priority pending global feedback.
  critical,
}

/// Global conditions that block application interaction.
enum GlobalOverlayKind {
  /// The authenticated session is no longer valid.
  authenticationExpired,

  /// The service is temporarily under maintenance.
  maintenance,

  /// A compatible application update is required.
  forceUpdate,

  /// The service cannot currently accept work.
  serviceUnavailable,

  /// Application initialization cannot continue.
  fatalInitialization,
}

/// An application notification with a deduplication identity and optional session owner.
final class GlobalOverlayEffect {
  /// Creates a notification with a nonempty identity and optional session owner.
  const GlobalOverlayEffect({required this.id, required this.kind, required this.priority, this.sessionUserId})
    : assert(id != '', 'Global notification identities must not be empty.'),
      assert(sessionUserId == null || sessionUserId != '', 'Session owners must be null or nonempty.');

  /// Identity used to acknowledge and deduplicate this notification.
  final String id;

  /// Condition that selects the localized global notification content.
  final GlobalOverlayKind kind;

  /// Relative ordering of this notification among pending notifications.
  final GlobalOverlayPriority priority;

  /// Null means the notification belongs to the App rather than one login.
  final String? sessionUserId;
}

/// Immutable active notification, pending queue, and application visibility.
@freezed
abstract class AppOverlayState with _$AppOverlayState {
  /// Creates notification ordering and foreground state without rendering UI.
  const factory AppOverlayState({
    GlobalOverlayEffect? active,
    @Default([]) List<GlobalOverlayEffect> queued,
    @Default(true) bool isForeground,
  }) = _AppOverlayState;
}

/// Owns only global notification ordering. Rendering remains in `AppOverlayHost`.
@Riverpod(keepAlive: true)
final class AppOverlayController extends _$AppOverlayController {
  final Set<String> _seenIds = {};

  @override
  AppOverlayState build() => const AppOverlayState();

  /// Enqueues an unseen notification in priority order without preempting the active one.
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

  /// Completes a matching active notification and promotes the next queued item.
  void completeActive(String effectId) {
    if (state.active?.id != effectId) return;
    _promote(state.queued);
  }

  /// Updates visibility so the host displays notifications only in the foreground.
  void setForeground({required bool isForeground}) {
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
