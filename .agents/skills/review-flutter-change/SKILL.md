---
name: review-flutter-change
description: Review a concrete Git diff, working copy, revision, pull request, or Flutter code change in this repository for correctness, regressions, lifecycle errors, and missing tests. Use when semantic review is requested; do not duplicate formatter, analyzer, generated-code, or other mechanically reported findings.
---

# Review Flutter Change

## Review procedure

1. Read the request and inspect `git status` and the requested `git diff` or revision.
2. Use the summarized guidance in `AGENTS.md` first. If a finding depends on detailed policy, list the `docs/concept.md` headings and read only the bounded section that governs the changed behavior; start with at most three second-level sections.
3. Trace changed public behavior through callers, consumers, disposal paths, errors, and tests. Do not review the diff in isolation when adjacent code determines correctness. PoC or deferred status does not waive a structural contract for code already present.
4. Treat current analyzer and test output as evidence, not as the manual review result.
5. Do not read all of `docs/concept.md` unless the review explicitly covers the entire concept. Do not modify files unless the user changes the request from review to implementation.

## Semantic checklist

Check only applicable items:

- The state lifetime matches the business lifetime and has explicit teardown for pop, flow exit, logout, and authentication expiry.
- Async work is awaited or deliberately owned; cancellation and late completion cannot update a disposed or different scope.
- View, ViewModel, Repository, Service, and optional UseCase responsibilities remain one-directional.
- Shared Widgets, packages, overlays, and App-scope state were introduced for shared responsibility rather than convenience.
- Navigation uses typed intents and stable parameters, preserves back-stack behavior, and cannot execute the same effect twice.
- Loaded route and menu data is validated before use and remains an immutable Login-session snapshot.
- Form dirty, validation, duplicate submission, error focus, and forced-session teardown behavior remain coherent.
- Update retries are operation-specific and idempotent; outbox persistence and user ownership survive restart without crossing logout.
- Errors appear at the right feature or global layer and degraded dependencies do not block bootstrap unnecessarily.
- Localization, timezone, accessibility, and Semantics expose user-relevant behavior without unstable IDs or sensitive values.
- Web remains an interface-compatible verification target and native-only behavior has an appropriate stub.
- Native resource start, pause, resume, cancellation, and disposal cover navigation and app lifecycle transitions.
- Tests prove the changed contract, including failure and teardown paths, rather than only the happy path.
- Tooling changes preserve the `mise` -> `fnox` -> flavor/Flutter-argument path and fail fast on unsupported device/mode, unavailable signing, unreachable endpoints, occupied ports, and invalid output destinations.
- Spawned services and generic drivers have one lifecycle owner; readiness verifies service identity rather than any listener, teardown is awaited, and child, test, and artifact failures produce a non-successful result.
- Measurement output is complete and attributable to platform, device class, build mode, flavor, revision, schema, expected sample count, and validity; partial or inconclusive required metrics cannot be reported as success.

## Findings format

- Lead with findings ordered by severity.
- Give each finding a concise title, file and line, concrete failure scenario, and minimal corrective direction.
- Report only actionable defects or material regression risks. Do not add style preferences already governed by tooling.
- After findings, list open assumptions or residual test gaps briefly.
- If there are no findings, say so explicitly and state what was not verified, especially native-device and performance behavior.
