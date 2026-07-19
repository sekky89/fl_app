# OpenAPI client generation

The API client is generated from `openapi/openapi.yaml` with OpenAPI Generator
`7.23.0` and the stable `dart-dio` generator. The generated package deliberately
uses the generator's default `built_value` serialization path.

Run generation from the repository root:

```console
mise exec -- dart run tooling/openapi/generate.dart
```

The runner downloads the pinned CLI through `uvx`, replaces only generated
output under `packages/api_client/lib`, resolves package dependencies, runs
`build_runner`, and formats the package sources and tests. Do not place
hand-written code under the generated `lib` directory.

`packages/api_client` remains outside the Pub workspace until the in-progress
monorepo migration is committed. Integration should then add the package to the
root workspace and expose generation through `mise run api:generate`.
