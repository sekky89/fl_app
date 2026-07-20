# Measurement mock API

`openapi/openapi.yaml`から`oapi-codegen`で生成したstrict server interfaceを実装する、HTTP性能・失敗系計測用APIです。固定fixtureのみを返し、認証は検証しません。

## 起動と検証

リポジトリルートで実行します。

```sh
mise run api:mock:run
mise run test:mock-api
mise run api:mock:generate:check
```

既定のlisten addressはcanonical measurement portの`:18082`です。変更する場合は
`MOCK_API_ADDR=127.0.0.1:19082`のように指定します。SIGINT／SIGTERMでは最大5秒でgraceful shutdownします。

OpenAPI変更後は生成物を更新し、差分を確認します。

```sh
mise run api:mock:generate
jj diff tools/mock_api/internal/api/api.gen.go
```

## 計測コントロール

query parameterまたは対応するheaderで決定的にfixtureを選べます。headerを指定した場合はqueryより優先されます。

| query | header | 値 | 動作 |
| --- | --- | --- | --- |
| `size` | `X-Mock-Size` | `small` / `large` / `heavy` | listを2件／5,000件／100,000件にする |
| `count` | `X-Mock-Count` | `1`〜`100000` | list件数を明示する（上限を超えた値は100,000件に制限） |
| `gzip` | `X-Mock-Gzip` | `on` / `off` | gzipを強制的に有効／無効にする |
| `delayMs` | `X-Mock-Delay-Ms` | `0`〜`30000` | response生成前の遅延を加える |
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
curl -H 'Accept-Language: ja' 'http://localhost:8080/v1/workflows/inventory/step-1/items?size=large&gzip=on&delayMs=250' --compressed
```

Webからの計測用にCORS preflightへ対応し、`X-Mock-*` headerを許可しています。
