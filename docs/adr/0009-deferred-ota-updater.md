# ADR 0009: OTA updaterをStore基盤確立後に追加する

- Status: Accepted
- Date: 2026-07-20
- Supersedes: なし

## 文脈

Flutter向けCode Pushは望ましいが、PoC段階では業務基盤と通常のStore配布を先に検証する。updaterは既配布binaryへ後からOTAだけで追加できず、
vendor／engine／native部分の変更にもStore releaseが必要になる。

## 決定

初期PoCへOTAを組み込まず、Store build／配布経路の確立後に導入する。第一候補はShorebirdとする。導入時はupdater入りbinaryを一度Store
releaseし、それ以降のDart変更だけをpatch対象とする。更新確認は起動をblockせず、OTAが利用不能でもStore更新だけで運用できるようにする。
業務層はvendor APIへ直接依存させず、導入時に更新状態のadapter境界を設ける。

## 却下案

- PoC開始時からvendor実装を組み込む案は、未検証の配布運用を主要機能の前提にする。
- updater自体、native plugin、権限、assetの変更をpatch配信する案は、binary境界とStore審査を越える。

## 帰結

- updater未搭載versionはOTAを受信できず、導入・方式変更にはStore release計画が必要になる。
- patch署名、track、段階配信、rollback、監査、再起動UXを導入時に定義する。
- 永続データを将来追加する場合は、Store／patch／rollbackが並存する期間のschema互換性を保つ必要がある。

## 検証

- 導入時にStore-only fallback、更新失敗時の起動、patch署名、段階配信、rollback、version provenanceを検証する。
- native／asset変更がpatch pipelineへ入らないquality gateを設ける。

## 再評価条件

- Store配布基盤が安定し、patch頻度・復旧時間の目標と運用責任者が確定した場合。
- Shorebirdの要件、価格、self-host要件、platform policyが採用条件を満たさなくなった場合。
