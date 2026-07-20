---
name: develop-flutter-feature
description: Implement or refactor Flutter and Dart code in this repository according to docs/concept.md. Use for feature work, bug fixes, dependency integration, state-management changes, routing, persistence, platform adapters, tests, and tooling changes where architecture and lifecycle decisions cannot be guaranteed by lint alone.
---

# Develop Flutter Feature

## Establish the contract

1. Inspect `jj status` and `jj diff` and preserve unrelated working-copy changes.
2. Use `AGENTS.md` for a localized change that does not create or alter an architecture decision. Otherwise, list the `docs/concept.md` headings and read up to three relevant second-level sections first; expand only when the implementation evidence requires it.
3. Identify the affected ownership boundary, state lifetime, failure modes, platform differences, and observable test contract before editing.
4. Read all of `docs/concept.md` only for an explicitly document-wide task. If the request changes a durable decision, update the affected section and an ADR together. Do not silently diverge from the concept.
5. Label user requirements, repository evidence, and working assumptions separately. If an unstated domain assumption would determine public names, API shapes, routes, or persistence, keep the first implementation neutral or confirm it before making it durable.

## Make the change

- Keep responsibilities narrow and follow the existing structure until the planned monorepo boundary is actually introduced.
- Put state in the shortest valid Page, Business flow, Login session, or App lifetime. Define creation and teardown explicitly.
- Keep View events, ViewModel state transitions, Repository ownership, and Service integration unidirectional.
- Model navigation, UI effects, errors, retry policies, and identifiers with typed values rather than arbitrary strings or maps.
- Preserve native/Web interface parity with stubs or no-op implementations where the concept intentionally limits Web.
- Add tests at the lowest layer that proves the behavior. Add lifecycle or integration tests when unit tests cannot prove disposal, navigation, Semantics, or native behavior.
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

## Verify and hand off

1. Run focused tests while iterating.
2. Run the relevant `mise` quality task or the equivalent format, analyze, test, generation, and build checks already defined by the repository. Format only tracked or explicitly targeted Dart sources; never use an unbounded `dart format .` that reaches ignored build products or dependency checkouts.
3. Inspect the final `jj diff` for generated files, unintended platform changes, and unrelated edits.
4. Report completed behavior, checks run, and residual device, Store, signing, or performance verification.
5. Do not commit or push unless the user explicitly requests it.
