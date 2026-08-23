# swagger_parser API client

This package generates the Flutter application's selected API client from
`openapi/openapi.yaml` using pinned `swagger_parser`, Freezed 4, Retrofit, and
Dio versions. The package name retains its PoC suffix for now. The inferior,
runtime-unused OpenAPI Generator comparison client was removed after the
comparison period; this package is the only maintained Flutter API generator.

Generate and test it from the repository root:

```console
mise run api:client:swagger-poc:generate
mise run api:client:swagger-poc:generate:check
mise run test:api-client:swagger-poc
```

The focused tests record whether the generated boundary supports an injected
`Dio`, raw `HttpResponse`, per-request options and headers, cancellation, and
the OpenAPI operation that declares distinct `200` and `202` response models.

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

The cancellation test integrates the generated method with the existing
`ApiRequestExecutor` and verifies timeout cancellation reaches the Dio adapter.
The `200`/`202` test deliberately pins the remaining multiple-success-model gap.
