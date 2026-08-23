# ADR 0019: 開発補助toolをtools配下へ集約する

- Status: Accepted
- Date: 2026-08-16
- Supersedes: rootの`tool`／`tooling`／`tools`併設とPython製repository check

## 文脈

repository rootにFlutter慣習由来の`tool`、検証と生成を置く`tooling`、Go製mock APIを置く
`tools`が併存し、開発補助資産の所有境界が名前から判別しづらかった。repository checkは
Python標準libraryとscript単位のPyYAML依存で実装され、型検査、lint、format、testの統一した
project boundaryを持っていなかった。

## 決定

- アプリ本体に含めない開発補助資産をrootの`tools`配下へ集約する。
- repository checkは`tools/checks`を単一のBun／TypeScript projectとして所有する。
- TypeScriptの型検査にはtsgo、lint／formatにはBiome、test実行にはBun testを使用する。
- YAML、TOML、XML、ICU message、OpenAPIの解析とprocess実行には保守されたlibraryを利用する。
- TypeScriptは`const` arrow functionとcollection APIを基本にした関数型寄りのstyleとし、
  状態機械など命令的表現が明瞭な限定箇所だけを例外とする。
- Flutter／Dart SDKに密接なlauncherは`tools/dart`、Go製mock serverは`tools/mock_api`、
  OpenAPI生成設定とmanifestは`tools/openapi`に置く。
- developer-facing entrypointは引き続き`mise` taskとする。

## 却下案

- `tool`、`tooling`、`tools`を用途別に維持する案は、境界名の類似と参照pathの分散を残す。
- checkをDartへ移植する案はFlutter toolchainとの親和性は高いが、repository設定解析用libraryと
  高速な独立tooling projectという今回の要件に合わない。
- Node projectとする案も成立するが、補助tool専用境界ではBunがTypeScript runtime、package
  manager、test runnerを一つにまとめられるため採用しない。

## 帰結

- Python／uvはrepository checkとOpenAPI validation／generator wrapperから不要になる。
- Bun依存とlockfileをrepositoryで管理し、Node 26 LTS互換の標準APIを優先する。
- `tools/checks`の変更はtsgo、Bun test、Biomeの全gateを通す必要がある。
- OpenAPI構造検証とrepository checkのBun依存をlockfileで固定する。OpenAPI Generator固有依存はADR 0028で削除した。

## 検証

- `mise run tools:checks`で型検査、test、lint、format checkが成功する。
- `mise run l10n:validate`、`mise run architecture:validate`、`mise run api:validate`、
  `mise run api:client:swagger-poc:generate:check`が成功する。
- `rg`でfirst-party Python fileとrootの`tool`／`tooling`参照が残っていないことを確認する。

## 再評価条件

- Bunが対象host OSまたは必要libraryを継続的にsupportしなくなった場合。
- repository checkをDart analyzer pluginや別の共有quality platformへ統合する要件が確定した場合。
