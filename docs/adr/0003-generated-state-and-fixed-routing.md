# ADR 0003: Provider・ViewModel State・固定ルートのコード生成を必須化する

- Status: Accepted
- Date: 2026-07-20

## 背景

Riverpod、Freezed、go_router_builderをdependencyへ追加していても、実装が手書きproviderやmutableなState、手書き固定routeのままでは、
generatorによる型安全性、family／auto-disposeの既定、copyWith／値等価性、route parameter検査を利用できない。
また、依存の存在だけをレビューすると「導入済み」と誤判定でき、実装者ごとに宣言方式が分岐する。

## 決定

- production codeのRiverpod providerはすべて`@riverpod`／`@Riverpod`から生成する。
- ViewModel／状態Controllerは生成された`_$ClassName`を継承し、provider宣言を手書きしない。
- ViewModelが公開するclass形式のStateは`freezed`で生成する。
- Splash、Login、Session loading、Menu、設定エラー等の固定routeはgo_router_builderで生成する。
- Login後の設定データで構築する業務route graphはruntime `RoutingConfig`で維持し、固定route生成の対象へ混在させない。
- `mise run generate:dart`を生成入口、`mise run generate:dart:check`を生成物の同期検査とする。
- architecture validatorとpre-pushで手書き宣言、annotation／part／生成物欠落、生成差分を拒否する。

## 影響

- 小さなdependency providerもannotation方式へ統一するため、生成ファイル数とbuild_runner実行時間は増える。
- provider名、family parameter、keepAliveはgenerator規約に従うため、review対象を状態寿命と依存へ集中できる。
- 生成ファイルはrepository管理し、source変更と同じrevisionに含める。

## 却下案

- ViewModelだけ生成し、単純な`Provider`は手書きを許可する。
- generator dependencyの導入だけを確認し、利用方式をreviewへ委ねる。

いずれも例外境界が曖昧で、今回と同じ導入漏れを機械的に防止できないため採用しない。

## 検証方法

- architecture validatorのfixture testで手書きProvider、未生成ViewModel／State、生成part欠落を検出する。
- build_runner実行前後の生成物を比較し、差分が生じた場合はquality gateを失敗させる。
- provider lifecycle、typed fixed route、動的業務routeのcontract testを継続する。

## 再評価条件

- generatorの保守停止、生成時間、Dart／Flutter互換性が継続開発のblockerになった場合。
- 固定routeとLogin session由来routeの境界自体を変更する要件が生じた場合。
