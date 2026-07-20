import 'package:fl_app/data/outbox/outbox_repository_factory_unsupported.dart'
    if (dart.library.io) 'package:fl_app/data/outbox/outbox_repository_factory_native.dart'
    if (dart.library.js_interop) 'package:fl_app/data/outbox/outbox_repository_factory_web.dart'
    as platform;
import 'package:fl_app/data/outbox/outbox_repository_handle.dart';

/// Creates the platform implementation without exposing Drift or Web storage
/// choices to app and session composition.
OutboxRepositoryHandle createOutboxRepositoryHandle() => platform.createOutboxRepositoryHandle();
