# Auth0 development configuration

`tenant.yaml` manages only the `fl-camel` Native Application and `fl-camel-api-dev` API in the shared development Auth0 tenant. The Deploy CLI Management API credentials are age-encrypted in the `auth0-dev` fnox profile. The tenant domain, Native Application client ID, and API audience are in the `dev` profile.

Run `mise run auth0:plan:dev` to preview changes, then `mise run auth0:apply:dev` to apply the reviewed change. `AUTH0_ALLOW_DELETE` remains false. A plan may show existing applications as deletion candidates; the CLI cannot delete them with this setting.

The dev Android/iOS callback and logout URLs resolve the domain and native identifiers from the `dev` fnox profile. The Android App Links entry includes this development host's debug-signing certificate fingerprint; other signing certificates must be registered before their builds can use HTTPS callbacks. The iOS association uses the configured Apple Team ID and dev bundle identifier; signed-device testing remains. The Worker API audience is registered, while token verification and API calls remain to be connected. Existing applications and APIs are absent from `tenant.yaml` and cannot be deleted while `AUTH0_ALLOW_DELETE` is false. Connections, organizations, Actions, and triggers are excluded by `AUTH0_INCLUDED_ONLY`.
