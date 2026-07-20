# Android Built-in Kotlin migration

## Purpose

This note records the local-source audit required before enabling Android Gradle
Plugin built-in Kotlin. It is an operational migration note, not a decision to
change the current Android build configuration.

Audit date: 2026-07-20

## Current status

The application remains in compatibility mode:

- Android Gradle Plugin is `9.0.1` and Gradle is `9.6.1`.
- `android.builtInKotlin=false` and `android.newDsl=false` are explicitly set.
- the settings plugin catalog still declares
  `org.jetbrains.kotlin.android` `2.3.20`.

The locally resolved plugin sources have the following status:

- `auth0_flutter` `2.5.0`: **update required**. Its Android build
  unconditionally applies `kotlin-android` and declares Kotlin Gradle Plugin
  `1.9.0`. This blocks forced built-in Kotlin.
- `firebase_remote_config` `6.5.5`: **conditionally ready**. Its Android build
  checks the AGP major version and `android.builtInKotlin`, then skips applying
  the Kotlin plugin when built-in Kotlin is enabled under AGP 9.
- `patrol` `4.7.1`: **conditionally ready**. Its Android build checks the AGP
  major version and `android.builtInKotlin`, then skips applying the Kotlin
  plugin when built-in Kotlin is enabled under AGP 9.

No dependency update is made from this audit. No newer compatible
`auth0_flutter` source is available in the local dependency cache, and external
version lookup is outside this source-only review.

## Safe migration sequence

1. Keep both compatibility flags at `false` while `auth0_flutter` applies
   `kotlin-android` unconditionally.
2. Update `auth0_flutter` to a version whose Android build removes that plugin
   application or conditionally skips it for AGP 9 built-in Kotlin. Verify the
   resolved source rather than relying only on release notes.
3. In one dedicated change, enable built-in Kotlin and evaluate removal of
   `android.newDsl=false` and the explicit Kotlin plugin declaration. Remove
   each setting only after confirming the active Flutter template and AGP
   requirements.
4. Do not patch the shared pub cache or force Gradle plugin resolution. If an
   upstream-compatible release is unavailable when migration becomes
   mandatory, use an explicitly owned and pinned temporary fork with a removal
   condition documented in an ADR.
5. Resolve dependencies from a clean state and verify Android debug, profile,
   and release builds, plus Patrol tests. Inspect Gradle output for duplicate or
   legacy Kotlin plugin application and exercise Auth0 and Firebase integration
   paths.

Revisit this migration when Flutter publishes a forced built-in Kotlin
transition date or a compatible `auth0_flutter` release is selected.
