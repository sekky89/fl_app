# Project guidance

## Sources of truth

- Use `docs/concept.md` as the document index. The adopted reusable policy is in `docs/guidelines/README.md` and its topic chapters; repository-specific settings and constraints are in `docs/project/`. Read policy and applicable project settings together.
- Use this file's summarized policies for routine, localized changes that do not introduce or alter an architecture decision.
- Before reading detailed documents, list their headings with `rg -n '^#{2,3} ' <path>` and read only relevant bounded ranges. Start with at most three relevant second-level sections and expand when evidence requires another topic. The concept index links each topic to its current document.
- Do not load all design documents by default. Full-document reading is appropriate when the user explicitly requests a document-wide review, rewrite, or consistency audit.
- Keep reusable policy free of business names, repository paths, product choices, and environment-specific values. Put these in project settings or business specifications. Keep implementation status and deferred migration separate from adopted policy.
- A current user instruction wins over repository guidance. For durable decisions, update the relevant guideline/project setting, keep the concept index accurate, and add or update an ADR in the same change.

## Working contract

- Use Git for repository operations.
- Preserve pre-existing working-copy changes and keep unrelated edits out of the requested change.
- Separate user-stated requirements, repository facts, and illustrative inferences in both reasoning and durable documents. When an unspecified business assumption would shape names, APIs, routes, or persisted data, use neutral terms or confirm it before encoding it.
- Do not create a commit, describe a revision, or push unless the user explicitly asks.
- Use `mise` tasks as the developer-facing entry point and `fnox` for flavor-dependent values and secrets. Do not add an alternate command path casually.
- Trace every flavor-dependent build, run, integration, and measurement path from its `mise` task through the selected `fnox` profile to the final Flutter arguments. Fail before a long build when the profile, required values, or flavor mapping is invalid.
- Avoid adding shell scripts or OS-specific commands to shared workflows. Prefer a small Dart tool when non-trivial cross-platform automation is required.
- For device or performance work, define an evidence matrix for iOS and Android with the target class, build mode, and acceptance role. Treat emulator or Simulator debug results as diagnostic evidence only, and do not use desktop, host, emulator, or debug results to close a release-device criterion.
- Before a device build, verify the selected device and mode are compatible, signing is available when required, the endpoint is reachable from that device, owned ports are available, and the output destination is writable. A spawned service is ready only after its identity is verified; an unrelated listener on the expected port is a collision.
- A test or measurement succeeds only when the owning process exits successfully and the expected complete artifact is validated. Preserve platform, device class, build mode, flavor, revision, schema, and sample-count provenance; reject partial output, inconclusive required metrics, and success paths that mask child or driver failures.
- Use the narrowest verification that gives confidence while working, then run the relevant repository quality gate before handing off a completed implementation.
- Do not add tests that merely read back static configuration values or mirror implementation constants. Test observable behavior, state transitions, semantics, rendered constraints, failure handling, or another contract that can detect a user-relevant regression.
- Format tracked or explicitly targeted Dart sources only. Do not run an unbounded `dart format .` that can rewrite ignored build products, generated dependency checkouts, or tool caches.
- Run `mise run api:validate` after changing the OpenAPI contract. Treat it as structural validation only; update representative contract fixtures or semantic tests when request or response behavior changes.

## Decisions that require semantic review

- Keep state in the narrowest lifetime that satisfies the requirement: Screen, Business flow, Login session, then App. State that survives navigation does not automatically belong in App scope.
- Keep at most one Login session and one Business flow active. Use generated auto-dispose providers, route hosts, and explicit session teardown; do not issue UUIDs or keyed families just to express these lifetimes. Use stable screen kinds only where a shared Screen owner needs separation. Verify child pop, flow exit, re-entry, logout, and authentication expiry separately.
- Keep mutable business state in the narrowest App, Login session, Flow, or Screen Store/ViewModel; repositories remain stateless data-access boundaries. Use StatefulWidget only for Widget-owned lifecycle resources such as controllers, focus, animation, scrolling, or platform lifecycle integration.
- Do not add an application UseCase layer. Prioritize screen independence: Screen ViewModels/Stores own screen reads, updates, refresh, and retries through domain Repository contracts. Pass screen arguments through typed path/query parameters wherever possible; destinations fetch their own data. Extract heavy loading/retention or continuing operations into a responsibility-named Store (for example an inspection Store), not a mandatory whole-flow Store. Earlier screens may request preloading when needed; the destination must also support loading through the same Store. Define the target, retention owner, handoff, cancellation, and teardown. Place such Stores under ui/<feature>/stores/<responsibility>. Do not make screens depend on other Screen ViewModels. App/Session Stores retain authentication and session responsibilities. State-owner dependencies point from shorter to longer lifetimes. Keep Repository -> Service as the external-I/O boundary. Follow ADR 0089.
- Prioritize loose coupling and testability. Depend on minimal Interfaces at independently tested responsibility boundaries, including Repository and responsibility-specific Store access; inject implementations and test doubles without exposing concrete internals. A single production implementation does not remove a present test-isolation need. Test inputs and prior state against observable outputs, state transitions, and external requests; verify adapter contracts separately rather than multiplying dependency-internal combinations. Follow ADR 0090.
- Adopt dart_code_linter with a rule set derived from the intended design policy, not from what currently passes. Resolve overlap with existing analysis and formatting; fix violations rather than broadly disabling rules or baselining them. Keep exceptions narrow and justified, align IDE/CLI enforcement, and retain semantic review and contract tests for Interface boundaries. The adoption decision is ADR 0093. The adopted rule set and exclusions are in analysis_options.yaml; mise run analyze includes DCL and its IDE/CLI detection contract.
- Place a Widget at the narrowest ownership boundary. Promote it only when responsibility and reasons to change are shared, not merely because two screens look similar.
- Put same-layer, non-business value conversion, normalization, and presentation-model construction in model factories/methods/getters. ViewModels/Stores choose inputs and timing, then delegate conversion. Keep cross-layer DTO/DB mapping in adapters; do not introduce domain-to-infrastructure dependencies or mix mechanical mapping into business decisions. Do not add a universal mapper layer or interface solely for conversion. Follow ADR 0092.
- Keep navigation typed. ViewModels emit Navigation Intents; Views execute them. Prefer typed path/query parameters with IDs and small conditions; do not serialize business models, drafts, or secrets into routes or use route `extra`/arbitrary maps. Preserve normal pop; allow only small typed control results or explicitly required selection IDs. Each screen owns its refresh policy. Responsibility-specific Stores may own preloading/continuing work; shared state is not the default transport for screen arguments.
- Treat the loaded menu and route graph as one immutable Login-session snapshot. Validate it before showing Menu and do not introduce operation-time route mutation without changing the concept.
- Choose retry policy per operation. The application side issues and retains the logical request ID and immutable request snapshot; the shared communication runtime coalesces concurrent requests with the same authentication generation and ID and rejects differing content. Keep the same operation ID/idempotency key for retries. UI busy state is feedback; do not require a separate execution lock in each ViewModel/Flow Store. Server admission idempotency remains required.
- Do not persist update requests, form state, scan results, raw images, or read caches without an explicit requirement change.
- Separate feature feedback from global blocking feedback. Repositories and services return typed errors and never display UI directly.
- Keep Web as a mobile-development aid. Prefer interface-compatible stubs or no-op implementations over Web-only production infrastructure.
- For native plugins and SDK changes, review lifecycle, minimum OS, SPM support, Privacy Manifest, permissions, binary or asset impact, release size, and required real-device tests.
- Treat accessibility and automation identifiers as a contract: stable identifiers, meaningful observable states, no secrets, and no exposure of irrelevant internal calculations.
- For performance harnesses, review binding and frame policy, frame workload, timing-window and callback-drain semantics, and metric validity. Delivered-but-filtered timings or zero required samples are inconclusive unless the scenario explicitly permits them.

## Codex workflows

- Use `$develop-flutter-feature` for implementation and refactoring work.
- Use `$review-flutter-change` for correctness and regression review of a concrete diff.
- Use `$review-flutter-architecture` for package, layer, provider-scope, routing, persistence, or dependency-boundary decisions.
- Use `$review-flutter-quality` for test strategy, Semantics, performance, lifecycle, native integration, and release-quality review.
- Proactively delegate independently bounded work when specialization, parallelism, or isolation of noisy investigation materially improves speed or quality. Use the project custom agents `implementer`, `reviewer`, `architect`, and `quality-reviewer` for their named roles. The user does not need to request delegation for each task.
- Prefer parallel investigation and read-only review, or review after a coherent implementation diff. Keep each assignment concrete and avoid overlapping edits to the same files or delegating tiny sequential steps whose coordination cost exceeds the work.
- Reviews must lead with actionable findings ordered by severity and cite file and line evidence. Do not report analyzer-formatting findings as manual review findings.
- Do not treat PoC status or an explicitly deferred integration as permission to violate a dependency, ownership, directory, or lifecycle contract that applies to code already present. Keep fixtures behind the same boundary intended for production adapters.
- When the user asks whether the repository or implementation conforms to `docs/concept.md`, audit the requested repository scope rather than only the current diff. State separately what is conformant, structurally non-conformant, intentionally deferred, and unverified.
- Run `mise run architecture:validate` after moving application code, adding a provider or package, or changing an import across `app`, `infrastructure`, `domain`, `routing`, or `ui` boundaries.
- Declare every production Riverpod provider with `@riverpod`/`@Riverpod`; do not handwrite `Provider`, `NotifierProvider`, or related constructors. Generate ViewModel providers and Freezed ViewModel State, use go_router_builder for fixed routes, and run `mise run generate:dart:check` after changing these sources.

## Completion

- Report the user-visible outcome, changed files, verification performed, and any unverified platform or real-device risk.
- If no relevant test exists, state the gap and decide whether adding one is part of the requested change; do not imply coverage from compilation alone.
- Use `git diff` for the final diff review and mention unrelated pre-existing changes separately.
