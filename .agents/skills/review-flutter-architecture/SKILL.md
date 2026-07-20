---
name: review-flutter-architecture
description: Evaluate architecture proposals and changes in this Flutter repository against docs/concept.md and official or de facto Flutter guidance. Use for package boundaries, MVVM responsibilities, provider scopes, dynamic routing, persistence, offline behavior, platform adapters, dependency choices, and ADR decisions that require contextual judgment.
---

# Review Flutter Architecture

## Establish context

1. Read the relevant proposal or diff and use `AGENTS.md` as the initial policy summary.
2. List the `docs/concept.md` headings, then read the smallest bounded set of sections governing the decision. Start with at most three second-level sections and expand only when a cross-cutting dependency requires it.
3. Read all of `docs/concept.md` only for an explicitly document-wide architecture review or consistency audit.
4. Distinguish current implementation constraints, target architecture, PoC-only choices, and explicitly deferred work. Deferral may explain a missing production integration, but it does not excuse a dependency direction, directory, ownership, or lifecycle violation in code that already exists.
5. Identify the decision owner, lifetime, source of truth, dependency direction, failure boundary, and verification method.
6. Separate stated requirements and repository evidence from illustrative inference. Flag any unstated domain assumption that has already shaped durable names, contracts, routes, or persistence.

## Evaluate the design

- Prefer the smallest boundary that has independent ownership, lifetime, testing, or reuse.
- Keep MVVM pragmatic: ViewModels own UI state, repositories own application data, services integrate external systems, and UseCases exist only for real orchestration.
- Verify generator use from annotations, generated bases, parts, and synchronized outputs rather than dependency declarations. Reject handwritten production providers, ViewModel providers, class-based ViewModel State, and fixed routes.
- Evaluate provider scope as a lifetime decision, not a directory or nested-ProviderScope decision. Require typed IDs, host ownership, and teardown evidence for short-lived state.
- Keep dynamic routing data-driven but code-bounded: loaded data selects registered screens and validated graph structure, never arbitrary code or mutable runtime behavior.
- Separate route identity from business data and preserve normal Navigator pop semantics.
- Keep offline support as an outbox for minimal update requests until read persistence or full synchronization is explicitly required.
- Keep global UI, logging, retry, and error handling narrow enough that feature-specific behavior is still owned by the feature.
- Keep native SDK types and lifecycle behind adapters, with Web stubs and shared contract tests where applicable.
- Evaluate additions against mobile-first scope, cross-platform development hosts, SPM-first iOS dependency management, release constraints, and OTA compatibility.
- For runtime or performance decisions, require separate iOS and Android evidence cells with target class and build mode. Host, desktop, emulator, Simulator, or debug evidence may diagnose a problem but cannot silently replace a release-device acceptance criterion.
- Review the execution boundary as architecture: `mise` owns the public entry point, `fnox` owns flavor-dependent values, and a generic driver has explicit ownership of child lifecycle, port/service identity, exit propagation, and complete artifact provenance.
- Require an ADR when changing a durable non-default decision named in `docs/concept.md`.

## Report

Provide:

1. an overall fit assessment;
2. blocking gaps and concrete failure modes;
3. non-blocking trade-offs or deferred decisions;
4. required contract, lifecycle, integration, or real-device verification;
5. unsupported, diagnostic-only, and unverified platform/mode cells;
6. the `docs/concept.md` or ADR changes required if the proposal is adopted.

For a repository-wide conformance question, inspect the current tree and dependency graph in addition to the diff, and report structural mismatches even when they predate the active revision. Run `mise run architecture:validate`; treat it as a minimum guard rather than a substitute for semantic review.

Do not reject a design solely because another valid Flutter pattern exists. Tie findings to this project's stated constraints, observable failure, or maintainability cost.
