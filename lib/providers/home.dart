import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home.g.dart';
part 'home.freezed.dart';

@freezed
abstract class HomeStateModel with _$HomeStateModel {
  const factory HomeStateModel({@Default(0) int counter}) = _HomeStateModel;
  factory HomeStateModel.fromJson(Map<String, Object?> json) =>
      _$HomeStateModelFromJson(json);
}

@riverpod
class HomeState extends _$HomeState {
  @override
  HomeStateModel build() => const HomeStateModel();

  void increment() {
    state = state.copyWith(counter: state.counter + 1);
  }
}
