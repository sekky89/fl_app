# ADR 0021: API契約をOpenAPI 3.1へ統一する

- Status: Accepted
- Date: 2026-08-23
- Supersedes: なし

## 文脈

API endpointの増加を見込み、Dart client、Freezed／Retrofit clientのPoC、Go mock
serverが一つの契約を消費する。OpenAPI 3.0固有の`nullable`を残したまま3.1機能を
混在させたり、consumerごとに契約を派生させたりすると、型と検証結果が経路ごとに
ずれる。

## 決定

`openapi/openapi.yaml`をOpenAPI 3.1.0の唯一のsource of truthとする。nullableは
JSON Schema準拠の`type: [T, "null"]`、参照型は`anyOf`と`type: "null"`で表す。

Dart client generator、swagger_parser PoC、Go mock generatorは同じ契約を直接読み、
3.1対応版へ固定する。Go mock生成にはoapi-codegen v2.8.0とruntime v1.6.0を使用し、
生成差分とcontract testを品質ゲートで検証する。

## 却下案

- 3.0.3を維持する案は現時点では安定しているが、将来3.1機能を導入するときに全consumer
  の移行をendpoint増加後へ先送りする。
- 3.1からmock専用3.0契約を派生生成する案は、変換処理と二つの検証対象を増やす。
- consumerごとに手書き契約を持つ案は、source of truthを分裂させる。

## 帰結

- 全consumerが同じnullable semanticsを生成する。
- generator更新時は3.1機能の対応範囲と生成差分を確認する。
- OpenAPI Generatorの3.1対応はbetaであるため、version更新時にDart contract testを
  必須とする。
- OpenAPI 3.1／JSON Schema 2020-12の全keywordが各generatorで利用可能とはみなさない。
  新しいkeywordは代表fixtureで全consumerを検証してから契約へ導入する。

## 検証

- `mise run api:validate`で3.1契約を検証する。
- Dart client、swagger_parser PoC、Go mockを再生成し、生成差分checkを通す。
- Dart client contract testとGo mock testでnullable、request／response、strict serverの
  observable contractを確認する。

## 再評価条件

- 採用generatorが必要な3.1 keywordを正しく生成できない場合。
- OpenAPI 3.2以降への移行、複数契約への分割、server側契約管理への移管が必要になった場合。
