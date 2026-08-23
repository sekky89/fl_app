# ADR 0030: applicationディレクトリをusecaseへ改名する

- Status: Accepted
- Date: 2026-08-24
- Supersedes: ADR 0024の物理配置名`lib/application`のみ

## 文脈

`lib/application`にはstatelessなUseCaseだけを配置しており、一般的なapplication layerが含み得る
command handler、workflow state、port等を所有していない。抽象的な層名は実体の責務を読み取りにくくし、
`app`との名称上の区別も説明を必要としていた。

## 決定

- UseCaseの物理配置を`lib/usecase/<business_domain>/use_cases`とする。
- 依存方向は`ui → usecase → domain`とし、`usecase`から`data`の具象実装へ依存させない。
- `app`は引き続きcomposition rootを所有し、Repository実装とUseCaseの結線を担当する。
- この改名は責務と依存方向を変えず、既存UseCaseの実行時挙動も変更しない。

## 却下案

- `lib/application`を維持する案は、将来配置するかもしれない責務を現在のディレクトリ名へ先取りし、現状の
  所有物を明確にしないため採用しない。
- UseCaseを各`ui` featureへ置く案は、UIから独立してtestできる業務action／query境界と、複数利用者からの
  再利用境界を曖昧にするため採用しない。
- UseCaseを`domain`へ置く案は、pureな業務model／policyとRepositoryを調整するapplication actionを混在
  させるため採用しない。

## 帰結

- import pathとtest pathは`application`から`usecase`へ変わるが、公開classと処理契約は変わらない。
- architecture validatorは`application`を許可せず、`usecase`から上位層やdata実装への依存を拒否する。
- UseCase以外のapplication-level責務が必要になった場合、意味の異なるものを`usecase`へ押し込まず、所有者と
  lifecycleを評価して配置する。

## 検証

- `mise run architecture:validate`でトップレベル構造と`usecase → domain`の依存境界を検査する。
- UseCase unit testをProviderContainerなしのplain Dart testとして実行し、改名前後で契約が不変であることを
  確認する。
- repository内に旧`package:fl_app/application/` importと`lib/application`ディレクトリが残らないことを確認する。

## 再評価条件

- UseCase以外に独立したapplication layerの責務が複数追加され、共通の所有・依存境界が必要になった場合。
- 業務領域をworkspace packageへ昇格し、root app内の層名よりpackage公開APIが主要な境界になった場合。
