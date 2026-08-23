# Widgetbook Golden stability PoC — 2026-08-23

## Objective

Determine whether a deliberately small visual-regression matrix can reuse the
development-only `app_widgetbook` catalog without adding a production runtime
dependency. This PoC measures exact repeatability on one host; it does not claim
cross-host portability.

## Contract and matrix

All cases resolve the real Design System screen-pattern Use Cases from the
generated aggregate Widgetbook tree. The harness fixes the logical viewport to
390 × 844 and the device-pixel ratio to 1.

| Baseline | Theme | Locale | Text scale | State |
| --- | --- | --- | --- | --- |
| `list_en_light_default` | Light | English | 1.0 | Initial |
| `list_ja_dark_large_text` | Dark | Japanese | 1.5 | Initial |
| `list_en_light_selected_state` | Light | English | 1.0 | Second filter selected |
| `details_ja_light_default` | Light | Japanese | 1.0 | Initial |

The matrix intentionally samples independent change axes instead of taking the
full Cartesian product. It is intended to reveal theme, locale/layout,
text-scaling, and interaction-state regressions at low review cost.

## Result

Environment:

- macOS 26.6.2 (arm64)
- Flutter 3.47.1, pinned by `mise.toml`
- Four PNG baselines, each 390 × 844 at DPR 1

`mise run test:golden-stability` starts two independent `flutter test`
processes. On this host, both consecutive comparisons passed all four cases
with exact pixel equality. A focused Dart analysis of the harness also passed.

Baseline regeneration is deliberately separate and explicit:

```sh
mise run update:widgetbook-goldens
```

Review the PNG diff before accepting output from that command. A normal test
run never updates the expected images.

## Interpretation and limitations

- This establishes same-host repeatability only. A Linux CI runner has not yet
  been compared with the macOS baselines. Skia/engine or rasterization changes
  can produce legitimate diffs even when application behavior is unchanged.
- Flutter widget tests use their deterministic test font. That makes geometry
  stable, but Japanese glyphs render as placeholder boxes in these images.
  Therefore the Japanese cases validate locale-selected layout and overflow,
  not glyph shape or production typography. Typography needs a deliberately
  bundled, license-reviewed test font before it can become a portable visual
  contract.
- The baselines cover two static screen patterns and one interaction. They do
  not cover animations, platform views, native rendering, camera/audio state,
  or every Widgetbook Use Case.
- The suite should stay selective. Add a baseline only when it protects a
  distinct user-visible contract; broad catalog snapshots would increase image
  churn and review noise without proving more behavior.

## Next evidence

Run the exact task on the intended CI host. If the four images differ, compare
whether a bundled test font and a single canonical Linux container eliminate
the differences. Until that evidence exists, keep Golden comparison scoped to
the canonical host rather than treating macOS and Linux output as interchangeable.
