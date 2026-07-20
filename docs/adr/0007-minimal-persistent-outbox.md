# ADR 0007: オフライン更新を最小永続outboxで扱う

- Status: Accepted
- Date: 2026-07-20
- Supersedes: なし

## 文脈

オフライン中の更新はアプリ終了後も保持して復帰時に自動送信する必要があるが、入力途中state、scan結果、読み取りmodelの永続化は
初期要件ではない。汎用offline-first基盤を先行導入すると、競合解決と同期modelが要件以上に広がる。

## 決定

Drift／SQLiteへ、送信に必要な最小request、operation ID／idempotency key、retry policy ID、状態、試行情報だけを保存する。
online即時送信とoutbox再送は同じ型付きretry・error分類を使用する。通信復帰、次回起動、foreground復帰で自動再送し、成功時は
通知後にrecordを削除する。恒久失敗と試行上限到達は保持し、確認後に破棄できるようにする。

outboxへの追加と関連ローカル更新は、同じDrift DBを共有するrepositoryを同一transactionへ参加させて原子的に保存する。
session sync開始前にSQLite integrity checkを行い、健全性を確認できなければ再送を開始しない。破損DBの自動削除や自動再作成は
未送信更新を黙って失うため採用しない。利用者がデータ損失を明示確認した場合だけDBとWAL／SHMをbackup対象外領域内へ隔離し、
次の構築で空のDBを作成する。隔離物は自動replayやtelemetry送信の対象にしない。

## 却下案

- Redux等の汎用offline frameworkは、読み取り同期まで含む責務が現在要件より大きい。
- UI stateやscan結果の永続化は、再起動後の復元要件がなく保存範囲を不必要に広げる。
- 破損検出時の自動削除／自動再作成は復旧が速い一方、未送信更新の存在と損失を利用者から隠すため採用しない。
- アプリ内でのSQLite修復や隔離DBの自動replayは、部分修復した更新の完全性と重複送信を保証できないため採用しない。

## 帰結

- 読み取りはmemory cacheだけで、再起動後のオフライン閲覧はできない。
- logout時は未送信件数を確認し、続行時に対象ユーザーのqueueを破棄する。
- DBを端末backupから除外し、token、raw image、個人情報を保存しない前提とする。
- DB破損時はsession syncがfail closedになり、再試行または確認付きresetの導線が必要になる。
- 隔離物の保存期間とsupport-led recoveryの要否は運用要件として別途決定する。

## 検証

- restart、network復帰、backoff、競合、恒久失敗、成功削除、logout、容量上限、backup除外を検証する。
- operation ID単位で重複送信と異なるユーザーへの引継ぎがないことを確認する。
- 実SQLite fileで関連ローカル更新とenqueueのcommit／rollbackを確認する。
- 正常DB、非DB file、確認なしreset、DB／WAL／SHM隔離後の新規DB作成を自動testで確認する。

## 再評価条件

- 再起動後の読み取り、双方向同期、楽観modelの永続化、個人情報保存、複雑な自動競合解決が必要になった場合。
