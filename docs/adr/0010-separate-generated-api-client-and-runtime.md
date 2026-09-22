# ADR 0010: 生成API clientと手書きtransport runtimeを分離する

- Status: Accepted
- Date: 2026-07-25
- Supersedes: なし

## 文脈

`api_client`はOpenAPI生成時に`lib`全体を置換するため、timeout、cancel、Dio
error正規化等の手書き通信方針を安全に所有できない。これらをアプリ内の複数adapterへ
置くと実装とlifecycleが重複する。

## 決定

OpenAPI生成物だけを`api_client`が所有し、手書きの共通通信基盤を
`api_runtime` packageが所有する。`api_runtime`はrequest単位のtimeoutと
cancel token、caller cancellationとの接続解除、Dio transport errorから
vendor非依存errorへの正規化を担当する。

HTTP statusとresponse bodyを業務errorへ変換する処理、retry policyの選択、
認証状態の所有は利用側adapterに残す。Auth0 token更新は外部接続を導入する段階で
`api_runtime`の拡張点として追加し、本決定では実装しない。

## 却下案

- `api_client/lib`へ手書き処理を追加する案は、OpenAPI再生成で削除される。
- アプリ内の共通helperに置く案は、API packageへ通信方針を集約する境界を崩す。
- OpenAPI generator templateへ組み込む案は、通信lifecycleをgenerator更新へ
  結合し、生成差分の保守範囲を広げる。

## 帰結

- `api_runtime`はDioに依存するが、domainとViewModelへDio型を公開しない。
- 生成clientを再生成しても手書き通信方針とそのtestは保持される。
- adapterごとに異なるbusiness status mappingは共通化しない。

## 検証

- `api_runtime`のunit testで成功、事前／実行中cancel、timeout、Dio分類、
  status／body保持、listener解除を確認する。
- adapter contract testでtransport errorからdomain errorへの変換を確認する。
- OpenAPI生成差分check後も`api_runtime`が変更されないことを確認する。

## 再評価条件

- Dio以外のtransportを併用する場合。
- 認証更新、共通retry policy、telemetry interceptorの要件が確定し、公開APIの
  拡張が必要になった場合。
