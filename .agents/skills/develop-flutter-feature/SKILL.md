---
name: develop-flutter-feature
description: Implement or refactor Flutter and Dart code in this repository according to docs/concept.md. Use for feature work, bug fixes, dependency integration, state-management changes, routing, persistence, platform adapters, tests, and tooling changes where architecture and lifecycle decisions cannot be guaranteed by lint alone.
---

# Develop Flutter Feature

## Establish the contract

1. Inspect `git status` and `git diff` and preserve unrelated working-copy changes.
2. Use `AGENTS.md` for a localized change that does not create or alter an architecture decision. Otherwise, list the `docs/concept.md` headings and read up to three relevant second-level sections first; expand only when the implementation evidence requires it.
3. Identify the affected ownership boundary, state lifetime, failure modes, platform differences, and observable test contract before editing. For device or measurement tooling, include an iOS/Android evidence matrix and distinguish release-device evidence from emulator, Simulator, host, and debug diagnostics.
4. Read all of `docs/concept.md` only for an explicitly document-wide task. If the request changes a durable decision, update the affected section and an ADR together. Do not silently diverge from the concept.
5. Label user requirements, repository evidence, and working assumptions separately. If an unstated domain assumption would determine public names, API shapes, routes, or persistence, keep the first implementation neutral or confirm it before making it durable.

## Make the change

- Keep responsibilities narrow and follow the existing structure until the planned monorepo boundary is actually introduced.
- Treat the documented directory and dependency structure as an implementation contract. A PoC fixture may replace an external system, but it must remain behind the same composition, repository, service, and UI boundaries as the production adapter.
- Put state in the shortest valid Page, Business flow, Login session, or App lifetime. Define creation and teardown explicitly.
- Keep View events, ViewModel state transitions, Repository ownership, and Service integration unidirectional.
- Use Riverpod annotations for every production provider, generated `_$ViewModel`/`_$Controller` bases for state owners, Freezed for class-based ViewModel State, and go_router_builder for fixed routes. A generator dependency without generated production use is not an implementation.
- Model navigation, UI effects, errors, retry policies, and identifiers with typed values rather than arbitrary strings or maps.
- Preserve native/Web interface parity with stubs or no-op implementations where the concept intentionally limits Web.
- Add tests at the lowest layer that proves the behavior. Add lifecycle or integration tests when unit tests cannot prove disposal, navigation, Semantics, or native behavior.
- Keep developer-facing execution behind `mise`. Trace flavor-dependent tasks through `fnox`, and add fail-fast device/mode, signing, endpoint, owned-port, service-identity, and output preflight before expensive builds.
- Give each generic driver or spawned process one clear owner for startup, readiness, teardown, exit propagation, and artifact validation. Do not treat an open port, partial output, or an unconditional successful exit as proof that its child succeeded.
- Avoid opportunistic abstractions. Introduce UseCases, packages, shared Widgets, global state, or global overlays only when their ownership criteria are met.

## Review semantic risks

Before declaring completion, check the change for:

- stale state after pop, flow exit, logout, authentication expiry, or app restart;
- duplicate async actions, Navigation Intents, UiEffects, scan results, or outbox operations;
- retrying a non-idempotent update or using inconsistent online and outbox policies;
- UI code leaking into ViewModels, repositories, services, or native adapters;
- business or SDK types crossing their intended package boundary;
- a mobile feature accidentally becoming a Web implementation commitment;
- missing localized, accessible, and automation-observable success, loading, disabled, cancelled, and failure states;
- debug-only diagnostics or payloads reaching release telemetry;
- missing real-device or performance validation for camera, audio, Haptic, isolate, background, or native SDK changes.
- measurement artifacts that omit platform, device class, build mode, flavor, revision, schema, sample counts, or an explicit validity state;
- performance harnesses whose binding/frame policy, workload, timing window, callback drain, or zero-sample behavior can make FrameTiming evidence misleading.

## Verify and hand off

1. Run focused tests while iterating.
2. Run the relevant repository `mise` quality task plus focused checks. Format only tracked or explicitly targeted Dart sources; never use an unbounded `dart format .` that reaches ignored build products or dependency checkouts.
   Run `mise run architecture:validate` whenever directories, packages, providers, or cross-layer imports changed.
3. Inspect the final `git diff` for generated files, unintended platform changes, and unrelated edits.
4. Report completed behavior, checks run, and residual device, Store, signing, or performance verification.
5. Do not commit or push unless the user explicitly requests it.
