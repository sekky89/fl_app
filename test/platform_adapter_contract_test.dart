import 'package:fl_app/domain/feedback/user_feedback.dart';
import 'package:fl_app/data/auth/auth0_client.dart';
import 'package:fl_app/data/inventory/fake_inventory_repository.dart';
import 'package:image_recognition/image_recognition.dart';

import 'support/platform_adapter_contract_suites.dart';

void main() {
  // The inventory and recognition fixtures intentionally implement both the
  // native fake and Web stub roles. Register both roles here so a future
  // platform-specific adapter must continue to satisfy the same contract.
  inventoryRepositoryContract(
    'native fixture',
    () => FakeInventoryRepository(delay: Duration.zero),
  );
  inventoryRepositoryContract(
    'Web stub',
    () => FakeInventoryRepository(delay: Duration.zero),
  );

  auth0ClientContract('native fake', _NativeAuth0ClientFake.new, available: true);
  auth0ClientContract('Web unavailable stub', _WebAuth0ClientStub.new, available: false);

  imageRecognitionSessionContract('native fixture', FixtureImageRecognitionSession.new);
  imageRecognitionSessionContract('Web stub', FixtureImageRecognitionSession.new);

  hapticFeedbackContract('native fake', _RecordingHapticFeedbackService.new);
  hapticFeedbackContract('Web no-op', () => const NoOpHapticFeedbackService());
}

final class _NativeAuth0ClientFake implements Auth0Client {
  static final _credentials = Auth0CredentialSnapshot(
    userId: 'native-user',
    displayName: 'Native User',
    accessToken: 'native-access-token',
    expiresAt: DateTime.utc(2026, 7, 20, 12),
  );

  @override
  Future<Auth0CredentialSnapshot?> restore() async => _credentials;

  @override
  Future<Auth0CredentialSnapshot> signIn() async => _credentials;

  @override
  Future<void> signOut() async {}

  @override
  Future<Auth0CredentialSnapshot?> credentials({bool forceRefresh = false}) async => _credentials;
}

final class _WebAuth0ClientStub implements Auth0Client {
  Never _unavailable() => throw const Auth0ClientException(Auth0ClientFailureKind.unavailable, code: 'web_stub');

  @override
  Future<Auth0CredentialSnapshot?> restore() async => _unavailable();

  @override
  Future<Auth0CredentialSnapshot> signIn() async => _unavailable();

  @override
  Future<void> signOut() async => _unavailable();

  @override
  Future<Auth0CredentialSnapshot?> credentials({bool forceRefresh = false}) async => _unavailable();
}

final class _RecordingHapticFeedbackService implements HapticFeedbackService {
  final performed = <HapticFeedbackCue>[];

  @override
  Future<void> perform(HapticFeedbackCue cue) async => performed.add(cue);
}
