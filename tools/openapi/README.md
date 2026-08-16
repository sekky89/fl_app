# OpenAPI client generation

The API client is generated from `openapi/openapi.yaml` with OpenAPI Generator
`7.23.0` and the stable `dart-dio` generator. The generated package deliberately
uses the generator's default `built_value` serialization path.

Run generation from the repository root:

```console
mise run api:client:generate
```

The runner downloads the pinned CLI through the Bun tooling project, replaces only generated
output under `packages/api_client/lib`, resolves package dependencies, runs
`build_runner`, removes OpenAPI Generator's transient metadata, and formats the
package sources and tests. The committed
`tools/openapi/api_client.generated.json` manifest records input and output
hashes for `mise run api:client:generate:check`. Do not place
hand-written code under the generated `lib` directory.

Representative JSON fixtures under `packages/api_client/test/fixtures` pin the
wire contract for Session configuration, workflow lists, and action execution.
Run the package tests after regeneration to detect generated-model or
serialization drift.

## Generator limitation for asynchronous actions

`executeWorkflowAction` has both `200 ActionExecutionResult` and
`202 ActionAccepted` success responses in the OpenAPI document. The generated
`dart-dio` method currently selects `ActionExecutionResult` as its sole response
type. Both models have fixture coverage, but a `202` response cannot be consumed
through that generated method without an adapter or a revised API response
shape. Resolve that boundary before using asynchronous action acceptance in the
application.
