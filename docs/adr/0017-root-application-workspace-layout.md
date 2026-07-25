# ADR 0017: Business appをrepository rootへ配置する

- Status: Accepted
- Date: 2026-07-26
- Supersedes: `apps/business_app`を実行可能appとする構成

## 文脈

実行可能なFlutter appは1つだけだが、repository rootにはworkspace専用pubspecを置き、
app本体を`apps/business_app`へ配置していた。この一段の分離により、ほぼすべての
`mise` task、検証tool、生成処理、文書で同じapp pathを繰り返し指定していた。
独立した複数appを所有する要件はなく、このwrapper境界には個別のrelease、依存解決、
再利用、test ownershipが存在しない。

## 決定

- repository rootを`fl_app` package兼Pub workspace rootとする。
- appの`lib`、`test`、`integration_test`、platform directory、asset、toolをrootへ置く。
- 再利用可能なpackageだけを`packages/*`のworkspace memberとする。
- `mise` taskはroot appを暗黙の作業directoryとし、app pathを重ねて指定しない。
- architecture validationはroot appと各workspace memberのtest／generation ownershipを
  ともに検証する。

## 却下案

- `apps/business_app`を維持する案は、単一appのためだけにpath指定とwrapper pubspecを
  保守し続ける。
- rootにworkspace専用packageを残し、appの一部だけrootへ移す案は、ownershipを分断し、
  Flutter toolが期待するproject rootを曖昧にする。
- appと共有packageをすべてrootへ平坦化する案は、独立した公開APIとtest境界を失う。

## 帰結

- Flutter標準のroot project layoutとなり、developer commandとtool pathが短くなる。
- root pubspecはapp dependencyとworkspace memberの双方を宣言する。
- 将来、独立releaseされる複数appが必要になった場合は、root appを含むworkspace layoutを
  改めて設計する必要がある。

## 検証

- `mise run pub:get`でroot appとworkspace packageの依存を解決する。
- `mise run generate:dart:check`、`mise run analyze`、`mise run architecture:validate`、
  `mise run test`を実行する。
- rootからWeb buildおよびopt-in measurement entrypoint buildを実行できることを確認する。

## 再評価条件

- 2つ以上の独立したapp binary、release cadence、flavor contractを同一repositoryで
  所有する要件が確定した場合。
- Flutter／Pub workspaceの仕様変更によりroot packageとworkspace rootの兼用が
  サポートされなくなった場合。
