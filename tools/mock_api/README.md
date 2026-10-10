# Mock API

`openapi/openapi.yaml`から`oapi-codegen`で生成したstrict server interfaceを実装する、開発・テスト用APIです。固定fixtureのみを返し、認証は検証しません。

## 起動と検証

リポジトリルートで実行します。

```sh
mise run api:mock:run
mise run test:mock-api
mise run api:mock:generate:check
```

既定のlisten addressは`:18082`です。変更する場合は
`MOCK_API_ADDR=127.0.0.1:19082`のように指定します。SIGINT／SIGTERMでは最大5秒でgraceful shutdownします。

OpenAPI変更後は生成物を更新し、差分を確認します。

```sh
mise run api:mock:generate
git diff -- tools/mock_api/internal/api/api.gen.go
```

## Fixtureコントロール

query parameterまたは対応するheaderで決定的にfixtureを選べます。headerを指定した場合はqueryより優先されます。

| query | header | 値 | 動作 |
| --- | --- | --- | --- |
| `error` | `X-Mock-Error` | 下表 | typed error responseを返す |
| `async` | `X-Mock-Async` | `on` / `off` | actionを202／200にする |
| `state` | `X-Mock-State` | `accepted` / `processing` / `completed` / `failed` | operation状態を選ぶ |

`error`はendpointがOpenAPI上で宣言しているresponseだけを返します。未対応値は通常responseになります。

| 値 | status | 主な用途 |
| --- | --- | --- |
| `bad_request` | 400 | query／request異常 |
| `unauthorized` | 401 | token失効 |
| `forbidden` | 403 | 権限不足 |
| `not_found` | 404 | workflow／item／operation不在 |
| `conflict` | 409 | version競合 |
| `locked` / `pessimistic_lock` | 409 | 悲観ロック競合（retryable） |
| `validation` | 422 | `quantity`のfield validation |
| `rate_limit` | 429 | rate limit（`Retry-After: 1`） |
| `unavailable` | 503 | 一時障害（`Retry-After: 1`） |

例:

```sh
curl -H 'Accept-Language: ja' 'http://localhost:18082/v1/workflows/inventory/step-1/items?error=unavailable'
```

Webからの開発・テスト用にCORS preflightへ対応し、上記の`X-Mock-*` headerを許可しています。
