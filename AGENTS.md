# Project guidance

## Sources of truth

- Treat `concept.md` as the current architecture and product-engineering policy.
- Use this file's summarized policies for routine, localized changes that do not introduce or alter an architecture decision.
- Consult `concept.md` only when the task changes or depends on a detailed policy, the summarized guidance is ambiguous, or the user requests concept-level analysis.
- Before reading `concept.md`, list its headings with `rg -n '^#{2,3} ' concept.md`, then read only the relevant bounded ranges. Start with at most three second-level sections and expand incrementally only when evidence shows another section is required.
- Do not load all of `concept.md` by default. Full-document reading is appropriate only when the user explicitly requests a document-wide review, rewrite, consistency audit, or another task whose stated scope spans the whole concept.
- A current user instruction wins over repository guidance. When it changes a durable architecture decision, update `concept.md` and add or update an ADR in the same change.

## Working contract

- Use `jj status`, `jj diff`, `jj log`, `jj describe`, and `jj git push` for repository operations. Do not use Git commands as the normal interface.
- Preserve pre-existing working-copy changes and keep unrelated edits out of the requested change.
- Do not create a commit, describe a revision, or push unless the user explicitly asks.
- Use `mise` tasks as the developer-facing entry point and `fnox` for flavor-dependent values and secrets. Do not add an alternate command path casually.
- Avoid adding shell scripts or OS-specific commands to shared workflows. Prefer a small Dart tool when non-trivial cross-platform automation is required.
- Use the narrowest verification that gives confidence while working, then run the relevant repository quality gate before handing off a completed implementation.
- Run `mise run codex:validate` after changing `AGENTS.md`, `.agents/`, `.codex/`, or the Codex validator itself.

## Decisions that require semantic review

- Keep state in the narrowest lifetime that satisfies the requirement: Page, Business flow, Login session, then App. State that survives navigation does not automatically belong in App scope.
- Tie Page and Business flow state to typed instance IDs, auto-dispose families, route hosts, and explicit teardown. Verify child pop, flow exit, logout, and authentication expiry separately.
- Keep durable or business state in ViewModels and repositories. Use StatefulWidget only for Widget-owned lifecycle resources such as controllers, focus, animation, scrolling, or platform lifecycle integration.
- Preserve the `View -> ViewModel -> Repository -> Service` update direction. Add a UseCase only for genuinely shared or multi-repository business orchestration.
- Place a Widget at the narrowest ownership boundary. Promote it only when responsibility and reasons to change are shared, not merely because two screens look similar.
- Keep navigation typed. ViewModels emit Navigation Intents; Views execute them. Business data travels through the declared scope, not route `extra`, arbitrary maps, or Navigator results.
- Treat the loaded menu and route graph as one immutable Login-session snapshot. Validate it before showing Menu and do not introduce operation-time route mutation without changing the concept.
- Choose retry policy per operation. Confirm idempotency before retrying updates, and keep online and outbox retry classification consistent.
- Persist only the minimum update request needed by the outbox. Do not persist form state, scan results, raw images, or read caches without an explicit requirement change.
- Separate feature feedback from global blocking feedback. Repositories and services return typed errors and never display UI directly.
- Keep Web as a mobile-development aid. Prefer interface-compatible stubs or no-op implementations over Web-only production infrastructure.
- For native plugins and SDK changes, review lifecycle, minimum OS, SPM support, Privacy Manifest, permissions, binary or asset impact, release size, and required real-device tests.
- Treat accessibility and automation identifiers as a contract: stable identifiers, meaningful observable states, no secrets, and no exposure of irrelevant internal calculations.

## Codex workflows

- Use `$develop-flutter-feature` for implementation and refactoring work.
- Use `$review-flutter-change` for correctness and regression review of a concrete diff.
- Use `$review-flutter-architecture` for package, layer, provider-scope, routing, persistence, or dependency-boundary decisions.
- Use `$review-flutter-quality` for test strategy, Semantics, performance, lifecycle, native integration, and release-quality review.
- Use the project custom agents `implementer`, `reviewer`, `architect`, and `quality-reviewer` only when delegation is explicitly requested or independent work can be clearly bounded. Do not fan out routine work by default.
- Reviews must lead with actionable findings ordered by severity and cite file and line evidence. Do not report analyzer-formatting findings as manual review findings.

## Completion

- Report the user-visible outcome, changed files, verification performed, and any unverified platform or real-device risk.
- If no relevant test exists, state the gap and decide whether adding one is part of the requested change; do not imply coverage from compilation alone.
- Use `jj diff` for the final diff review and mention unrelated pre-existing changes separately.
