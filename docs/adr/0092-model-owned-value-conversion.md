# ADR 0092: 単純な値変換はmodel、層間変換はadapterが所有する

- Status: Accepted
- Date: 2026-11-01
- Supersedes: なし（ADR 0026・0061の変換境界を補足）

## 文脈

ユーザーは、業務判断を伴わない変換を業務処理へ混在させず、同一層の単純な値変換はmodel、層間変換はadapterへ置く方針を指針にするよう求めた。

## 決定

同一層の単純な値変換・正規化・表示用modelの組立ては、modelのfactory／method／getterを基本とする。ViewModel／Storeは入力と実行契機を決め、変換を呼び出す。業務上の判断・計算は意味に応じたdomain model／policyへ残す。

生成API DTO／DB行等との層間変換は、その両側へ依存できるadapterが所有する。domain modelに生成DTOやinfrastructure実装を参照するfactoryを追加しない。既存generatorが所有する型を直接編集せず、必要な変換はその境界へ置く。汎用mapper層や変換専用interfaceを一律には追加しない。

## 却下案

- 変換をすべてViewModel／Storeに置く案。操作の実行制御とfield変換が混在する。
- 変換をすべてdomain modelに集める案。外部型への逆依存や、画面固有の責務の混入を招く。

## 帰結・検証

純粋な変換を入力・出力と境界値で単独検証し、業務処理側では判断・状態遷移を検証する。層間変換はadapterの契約testで確認する。今回は指針のみの改訂であり、既存実装の移行や適合性検証は含まない。

## 再評価条件

変換が業務判断や外部I/Oを必要とする、または配置のために層の依存方向が逆転する場合。
