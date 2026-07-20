import 'package:clock/clock.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_clock_provider.g.dart';

/// App-owned wall-clock boundary.
///
/// Production uses the system clock. Tests and deterministic harnesses replace
/// this provider instead of depending on the process wall clock.
@Riverpod(keepAlive: true)
Clock appClock(Ref ref) => const Clock();
