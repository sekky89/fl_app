# ADR 0032: アプリ専用API runtimeをdata層へ統合する

- Status: Accepted
- Date: 2026-08-25

## 文脈

`packages/api_runtime`はtimeout、cancel、Dio transport error正規化、HTTP性能計測を所有していたが、
本番利用者はbusiness appだけであり、独立した再利用先やversioning要件はなかった。
`packages/api_client`からの参照も生成clientとruntimeを結ぶ単一の開発用テストだけで、生成物自体は
`api_runtime`へ依存していなかった。この状態ではpackage境界が依存解決、task、テスト配置、変更影響の
管理対象を増やす一方、変更隔離や再利用の便益を提供しない。

また、性能計測のrequest／result／runner契約までDio依存のpackageに同居しており、domainがそのpackageを
re-exportすることで依存方向が不明瞭になっていた。

## 決定

- OpenAPI生成コードは引き続き`packages/api_client`だけに置き、手書きコードを生成対象へ混在させない。
- timeout、cancel、transport error正規化、Dio性能計測を`lib/data/api/runtime`へ移す。
- 性能計測のrequest／result／runner契約はDio非依存の`lib/domain/validation`へ置く。
- `packages/api_runtime`と専用mise taskを廃止し、そのobservable contract testをbusiness appのdata testへ移す。
- Auth0実接続時の認証更新も、独立した利用者が生じない限り同じdata runtime境界へ追加する。

## 却下案

- 手書きruntimeを`packages/api_client`へ統合する案は、再生成対象と手書きpolicyの所有境界を壊し、generator変更時の
  差分と保守責任を混在させるため採用しない。
- `packages/api_runtime`を現状のまま維持する案は、単一利用者に対するpackage管理コストを正当化する独立性がないため
  採用しない。
- 性能計測契約をdataへ含める案は、UI／計測controllerがDio実装へ依存する逆方向を作るため採用しない。

## 帰結

- アプリの通信実装は`api_client`、`lib/data/api/runtime`、業務data adapterの三責務を保つが、workspace packageは
  生成境界である`api_client`だけになる。
- runtimeとdata adapterを同時に変更しやすくなり、pub workspace memberと専用test taskが1つ減る。
- runtimeを別アプリでも再利用する必要が生じた場合は、domain契約とDio実装の依存方向を維持して再抽出する。

## 検証

- 移管したtimeout、cancel、error正規化、header、性能計測のcontract testをbusiness app testとして実行する。
- `mise run api:client:generate:check`と`mise run analyze`で生成packageが再現可能かつアプリruntimeに依存しないことを確認する。生成コード自体をUnitTestしない。
- `mise run architecture:validate`と`mise run analyze`でdata／domain依存方向とworkspace解決を検査する。
- repository内の現行コードと設定に`api_runtime` package参照が残らないことを確認する。

## 再評価条件

- runtimeを複数アプリまたは独立toolから共有し、公開APIと独立versioningが必要になった場合。
- transport実装がDio以外にも増え、アプリ内data境界では変更隔離が不十分になった場合。
