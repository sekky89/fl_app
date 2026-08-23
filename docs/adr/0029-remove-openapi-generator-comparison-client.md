# ADR 0029: OpenAPI Generator比較clientを削除する

- Status: Accepted
- Date: 2026-08-23
- Amends: ADR 0022

## 文脈

ADR 0022ではswagger_parserをFlutter appの生成clientに選択しつつ、OpenAPI Generator版を比較、互換性確認、即時rollback候補として保持した。比較期間を終え、app runtimeは一度もOpenAPI Generator版へ依存せず、生成品質とFreezed／Retrofit構成ではswagger_parser側を採用済みである。

OpenAPI Generator版を残すために、workspace package、Java generator wrapper、Bun依存、生成manifest checker、contract fixture、専用test／generation gateを二重に保守していた。OpenAPIのoptional field追加実験では、isolated workspaceにlocal Node依存がない場合に`bun x`が同名placeholder packageを実行し、正しいgenerator出力を確認しないまま後続処理へ進むfail-open経路も確認した。

## 決定

- `packages/api_client`とOpenAPI Generator固有の生成・manifest検査・test・Bun依存を削除する。
- Flutter appと品質gateは`packages/api_client_swagger_poc`だけを生成clientとして扱う。
- rollbackは旧generatorの常時保守ではなく、revision historyとOpenAPI source of truthから行う。
- OpenAPI構造検証、swagger_parser生成差分、adapter contract、strict mock APIは継続する。

## 却下案

- 未使用clientをrollback候補として保持し続ける案は、二重の生成・test・依存更新コストに対して得られる保証が小さいため採用しない。
- 両generatorをproductionで併用する案は、DTOとerror処理を二重化するため採用しない。

## 帰結

- OpenAPI変更時の生成packageと品質gateが1系統になり、変更時間と依存面積が減る。
- 劣勢generatorへの即時切替はできなくなるが、未使用clientの継続生成が与える保証は小さく、revision historyから復元可能である。
- swagger_parserの異なる200／202 success model制約は解消しない。data adapterのraw 202処理とcontract testを維持し、generator更新時に再評価する。

## 検証

- app sourceに旧`api_client` importがないことを確認する。
- `mise run api:validate`、swagger_parser生成差分check、API client／adapter contract testを実行する。
- `mise run architecture:validate`と全workspace dependency解決を実行する。

## 再評価条件

- swagger_parserでは表現できない必須契約が生じ、他generatorが実fixtureとadapter contractで優位だと再確認された場合。
