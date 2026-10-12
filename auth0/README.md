# Auth0 development configuration

`tenant.yaml` manages the `fl-camel` Native Application, `fl-camel-api-dev` API, and two fixed test Organizations in the shared development Auth0 tenant. Each Organization enables the existing username/password and Google connections. User membership is managed separately. The Deploy CLI Management API credentials are age-encrypted in the `auth0-dev` fnox profile; public domain, client ID, audience, and test Organization IDs are in `dev`.

Run `mise run auth0:plan:dev` before `mise run auth0:apply:dev`. `AUTH0_ALLOW_DELETE=false` prevents the CLI from deleting other resources that a plan may show as deletion candidates. The CLI scope is limited by `AUTH0_INCLUDED_ONLY` to clients, resource servers, and organizations. Existing connection definitions, Actions, and triggers are outside this repository's management scope.

The age identity is stored in macOS Keychain under service `react-native-poc-fnox`, account `age-identity`. `providers.age.identity` references that entry through the Keychain provider. The service name is historical; its public recipient matches this project's encryption recipient. No plaintext identity file is required.

## Deploy CLI Management API scopes

The dedicated CLI M2M application needs this set for the current YAML and the CLI's plan/apply reads:

- Applications: `read:clients`, `create:clients`, `update:clients`
- API: `read:resource_servers`, `create:resource_servers`, `update:resource_servers`
- Organizations: `read:organizations`, `create:organizations`, `update:organizations`
- Existing connections and organization connections: `read:connections`, `read:organization_connections`, `create:organization_connections`, `update:organization_connections`
- CLI relationship reads: `read:client_grants`, `read:organization_client_grants`, `read:organization_discovery_domains`, `read:organization_clients`

This is the scope of the current deployment, rather than every scope that the CLI can use for other resources or future YAML changes. It was checked against the [Deploy CLI configuration reference](https://github.com/auth0/auth0-deploy-cli/blob/master/docs/configuring-the-deploy-cli.md), [organization resource reference](https://github.com/auth0/auth0-deploy-cli/blob/master/docs/resource-specific-documentation.md), and the Management API responses observed during plan/apply. Review the scope set if the managed resource fields change.

The Android/iOS callback and logout URLs resolve the domain and native identifiers from the `dev` profile. The Android App Links entry contains this host's debug-signing certificate fingerprint; other signing certificates need their own registration. The iOS association uses the configured Apple Team ID and dev bundle identifier; signed-device testing remains. The app requests the API audience and a fixed test Organization, then the Worker verifies the access token and routes by `org_id`.
