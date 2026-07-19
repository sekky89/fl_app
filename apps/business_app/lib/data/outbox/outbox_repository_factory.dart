import 'outbox_repository_factory_unsupported.dart'
    if (dart.library.io) 'outbox_repository_factory_native.dart'
    if (dart.library.js_interop) 'outbox_repository_factory_web.dart'
    as platform;
import 'outbox_repository_handle.dart';

/// Creates the platform implementation without exposing Drift or Web storage
/// choices to app and session composition.
OutboxRepositoryHandle createOutboxRepositoryHandle() => platform.createOutboxRepositoryHandle();
