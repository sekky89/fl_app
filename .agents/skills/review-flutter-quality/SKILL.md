---
name: review-flutter-quality
description: Review test strategy and runtime quality for changes in this Flutter repository. Use for unit, widget, contract, integration, Patrol, Marionette, Semantics, performance, logging, crash reporting, native lifecycle, release verification, and quality-gate gaps that static lint cannot establish.
---

# Review Flutter Quality

## Review procedure

1. Inspect the requested behavior or diff.
2. Use `AGENTS.md` first. If detailed criteria are necessary, list the `docs/concept.md` headings and read only the matching quality plus affected feature or platform sections, starting with at most three second-level sections.
3. Map each material behavior and failure mode to the lowest-cost test layer that can actually prove it.
4. Read all of `docs/concept.md` only when the user explicitly requests a document-wide quality audit. Separate continuously automated checks, change-time checks, and real-device or measured validation.

## Quality checklist

- Unit tests cover typed state transitions, cancellation, retry classification, idempotency, and error mapping.
- Widget tests cover provider disposal, route-stack behavior, one-shot effects, form dirty behavior, overlays, and Semantics state.
- Contract tests apply the same fixtures to production adapters, fakes, and Web stubs where interface parity matters.
- OpenAPI changes pass schema validation and add executable examples or contract tests for semantics that structural validation cannot prove, including idempotency, asynchronous lookup, version conflicts, paging-wide actions, and retry classification.
- Integration tests cover bootstrap and core flows independently of Patrol-specific setup.
- Patrol is reserved for permissions, Auth0 WebView, background or foreground transitions, camera, audio interruptions, and other native surfaces.
- Marionette exploration is converted into deterministic automated tests when the scenario becomes a quality gate.
- Semantics allows tests to identify the current screen, actions, meaningful values, async state, errors, dialogs, and disabled or hidden state without locale-dependent selectors or fixed sleeps.
- Lifecycle tests prove cleanup of providers, streams, timers, camera, audio, Haptic, callbacks, and queued effects.
- Offline tests cover transaction boundaries, restart recovery, online restoration, backoff, permanent failure, success deletion, logout discard, and capacity limits.
- Observability tests distinguish debug-only sensitive logs from normalized release telemetry and verify background-isolate and native-adapter errors reach the appropriate logger.
- Performance-sensitive work defines a release-device scenario, baseline, trace boundary, and acceptance criterion rather than relying on debug impressions.
- Performance evidence covers iOS and Android separately and records device class and build mode. Emulator or Simulator debug runs are diagnostic fallbacks, not release baselines; unsupported mode combinations are rejected by preflight before a long build.
- FrameTiming harnesses justify the binding/frame policy and workload, delimit and drain the timing window, and define validity thresholds. Zero required samples or delivered timings filtered out of the window are reported as inconclusive or failed evidence.
- Device workflows preflight signing, device-reachable endpoints, owned ports, service identity, and writable output. Generic drivers propagate child/test failures and validate complete artifacts rather than accepting an open port, partial records, or exit code alone.
- Measurement artifacts include platform, device class, build mode, flavor, revision, schema version, expected and actual sample counts, and validity. Tests cover malformed/partial output and a deliberate failure path that must exit unsuccessfully without a success artifact.
- Flavor, distribution, SPM, OTA, backup exclusion, and symbol upload changes include the platform or release verification they require.

## Report

- Prioritize missing tests that could allow a user-visible regression or data loss.
- State the exact behavior each proposed test proves and why a cheaper layer is insufficient.
- Distinguish test absence from implementation defects.
- Distinguish release-device evidence, diagnostic fallback evidence, unsupported cells, and evidence that is still unverified.
- Call out flaky timing, fixed-delay waits, test-only architecture leakage, and mocks that bypass the contract under test.
- End with residual real-device, Store, signing, or performance checks that cannot be established locally.
