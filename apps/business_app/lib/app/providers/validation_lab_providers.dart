import 'package:fl_app/data/inventory/fixture_inventory_dataset.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final class ValidationLabState {
  const ValidationLabState({required this.activeDataProfile, required this.pendingDataProfile});

  const ValidationLabState.initial()
    : activeDataProfile = InventoryDataProfile.small,
      pendingDataProfile = InventoryDataProfile.small;

  final InventoryDataProfile activeDataProfile;
  final InventoryDataProfile pendingDataProfile;

  bool get hasPendingChanges => activeDataProfile != pendingDataProfile;
}

final validationLabControllerProvider = NotifierProvider<ValidationLabController, ValidationLabState>(
  ValidationLabController.new,
);

/// App-scoped debug fixture selection.
///
/// Pending changes become active only when a new login session starts, so an
/// in-progress business flow never observes a repository swap.
final class ValidationLabController extends Notifier<ValidationLabState> {
  @override
  ValidationLabState build() => const ValidationLabState.initial();

  void selectDataProfile(InventoryDataProfile profile) {
    state = ValidationLabState(activeDataProfile: state.activeDataProfile, pendingDataProfile: profile);
  }

  void activatePending() {
    state = ValidationLabState(
      activeDataProfile: state.pendingDataProfile,
      pendingDataProfile: state.pendingDataProfile,
    );
  }
}
