import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// App-owned wall-clock boundary.
///
/// Production uses the system clock. Tests and deterministic harnesses replace
/// this provider instead of depending on the process wall clock.
final appClockProvider = Provider<Clock>((ref) => const Clock());
