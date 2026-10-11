# swagger_parser API client

This package generates the Flutter application's selected API client from
`openapi/openapi.yaml` using pinned `swagger_parser`, Freezed 4, Retrofit, and
Dio versions. The inferior, runtime-unused OpenAPI Generator comparison client
was removed after the comparison period; this package is the only maintained
Flutter API generator.

Generate and verify it from the repository root:

```console
mise run api:client:generate
mise run api:client:generate:check
mise run analyze
```

Generated sources are not unit-tested directly. Reproducible generation,
committed-output comparison, and workspace analysis verify this package. API
semantics are tested by the application's data adapters and the Cloudflare
Worker's contract and D1 integration tests (`mise run backend:check`); timeout
and cancellation belong to `lib/infrastructure/api/runtime`.

## Result

| Contract | Generated result |
| --- | --- |
| Existing `Dio` instance | Supported by every tag client and the root `ApiClient` |
| Raw response | Supported as `HttpResponse<T>` with status and headers |
| Arbitrary headers/options | Supported through `@DioOptions() RequestOptions?` |
| Extras/metadata | Supported through `@Extras()` and generated OpenAPI metadata |
| Cancellation | Supported through `RequestOptions.cancelToken`; there is no dedicated generated `CancelToken` parameter |
| `200 ActionExecutionResult` | Decodes successfully |
| `202 ActionAccepted` | Not representable by the generated method; it still attempts to decode `ActionExecutionResult` and fails |

These results are retained as the generator-selection PoC record rather than as
tests that duplicate generated implementation behavior. In particular, the
multiple-success-model limitation must be handled or re-evaluated at the API
adapter boundary if the application consumes the `202` response.
