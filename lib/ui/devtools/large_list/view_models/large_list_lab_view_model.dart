import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'large_list_lab_view_model.freezed.dart';
part 'large_list_lab_view_model.g.dart';

enum LargeListLoadPhase { idle, loading, ready }

final class LargeListRecord {
  const LargeListRecord({required this.index, required this.id, required this.groupId});

  final int index;
  final String id;
  final String groupId;
}

@freezed
abstract class LargeListLabState with _$LargeListLabState {
  const factory LargeListLabState({
    @Default(LargeListLoadPhase.idle) LargeListLoadPhase phase,
    @Default(3000) int selectedRecordCount,
    @Default(0) int loadedRecordCount,
    @Default(false) bool reachedEnd,
  }) = _LargeListLabState;
}

@riverpod
final class LargeListLabViewModel extends _$LargeListLabViewModel {
  static const supportedRecordCounts = <int>[3000, 10000, 100000];
  int _loadGeneration = 0;

  @override
  LargeListLabState build() => const LargeListLabState();

  void selectRecordCount(int count) {
    if (!supportedRecordCounts.contains(count) || state.phase == LargeListLoadPhase.loading) return;
    state = state.copyWith(selectedRecordCount: count);
  }

  Future<void> loadSelected() async {
    if (state.phase == LargeListLoadPhase.loading) return;
    final generation = ++_loadGeneration;
    final count = state.selectedRecordCount;
    state = state.copyWith(phase: LargeListLoadPhase.loading, loadedRecordCount: 0, reachedEnd: false);
    await Future<void>.delayed(Duration.zero);
    if (!ref.mounted || generation != _loadGeneration) return;
    state = state.copyWith(phase: LargeListLoadPhase.ready, loadedRecordCount: count);
  }

  LargeListRecord recordAt(int index) {
    if (state.phase != LargeListLoadPhase.ready || index < 0 || index >= state.loadedRecordCount) {
      throw RangeError.index(index, this, 'index', null, state.loadedRecordCount);
    }
    return LargeListRecord(
      index: index,
      id: 'record-${(index + 1).toString().padLeft(6, '0')}',
      groupId: 'group-${(index ~/ 100 + 1).toString().padLeft(4, '0')}',
    );
  }

  void markEndReached() {
    if (state.phase == LargeListLoadPhase.ready && state.loadedRecordCount > 0 && !state.reachedEnd) {
      state = state.copyWith(reachedEnd: true);
    }
  }
}
