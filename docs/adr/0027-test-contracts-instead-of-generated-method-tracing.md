# ADR 0027: Repository／UseCase契約をテストで保証し、生成method traceを廃止する

- Status: Accepted
- Date: 2026-08-23
- Supersedes: ADR 0025

## 文脈

ADR 0025では、Repository／UseCaseの全入出力をdebug実行時に観測するため、独自のsource_gen package、annotation、decorator proxy、runtime、renderer、DI分岐を導入した。しかし、Repository／UseCaseが契約どおり動作することはunit test／contract testの責務であり、ログはその保証にならない。UseCaseとRepositoryで同じ値を重複記録し、生成物とcompositionの変更範囲を増やす一方、機密値や大きな業務modelを出力する危険もあった。

Dioには既にdebug diagnosticsがあり、アプリには型付き業務eventとperformance loggerがある。実行時の調査に必要なのは、テストで再現できる全methodの値ではなく、外部I/O、遅延、timeout、retry、cancel、非同期状態遷移、相関ID等の境界情報である。

## 決定

- `@DevelopmentTrace`、生成proxy、専用generator package、runtime、renderer、DI配線を撤去する。
- Repository／UseCaseの正常系、失敗分類、引数転送、戻り値、状態遷移はunit test／contract testで検証する。
- 実行時観測はDio diagnostics、Riverpod observer、Navigator observer、performance logger、型付きの明示的な境界eventへ限定する。
- 明示eventではpayload全体を記録せず、固定event ID、結果分類、所要時間、非機密なoperation／flow ID、必要最小限の件数を記録する。
- 一時的な詳細診断が必要な場合は対象adapter境界へ明示的に追加し、問題解決後に撤去する。全methodへ自動展開する仕組みは再導入しない。

## 却下案

- 生成proxyを維持して出力値だけ減らす案は、契約保証と実行時診断の責務混同、generatorとDI分岐の変更費を残すため採用しない。
- 各UseCase／Repositoryへloggerを手書きする案は、同じ重複観測を業務コードへ移すだけなので採用しない。

## 帰結

- 新しいRepository／UseCaseを追加してもannotation、生成proxy、debug用DI分岐、generator testは不要になる。
- 業務契約の回帰検出は実行時ログではなく自動テストの失敗として得られる。
- debug時の呼び出し値を無条件には取得できなくなるが、境界eventのsignal-to-noise、機密性、保守性が改善する。
- generator固有の依存、生成時間、生成差分、release到達可能性の確認が不要になる。

## 検証

- `mise run generate:dart:check`で削除後の生成状態が安定していることを確認する。
- `mise run architecture:validate`でlayer境界を確認する。
- Repository／UseCaseの既存unit test／contract testと全workspace testを実行する。
- `rg`による残存参照確認とdependency解決で専用packageが除去されたことを確認する。

## 再評価条件

標準toolingで安全に得られず、複数の実問題で継続的に必要だと確認された境界情報がある場合だけ、その境界に限定した観測方法を再評価する。Repository／UseCaseの契約保証をログへ戻すことは再評価理由にしない。
