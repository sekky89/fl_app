# ADR 0077: 伝票アップロード・取り込み・受付復旧

- Status: Accepted
- Date: 2026-10-12

## 文脈

ユーザーは列番号マッピングによるCSV取り込みとR2に置いたファイルからの処理、atomic更新、UUIDv7受付での二重抑止を求めている。受付成功の応答喪失やWorker終了で永久にprocessingが残る経路を補う必要がある。

## 決定

PUT /v1/voucher-import-jobs/{jobId}/fileはtext/csvのbyte列を受け、サーバー発行キーへR2条件付き書込みを行う。同じキーの異内容上書きは拒否する。内容SHA-256と文字コードを固定する。対応文字コードはUTF-8とShift_JIS。2MiB、200業務レコード、1レコード64KiBの技術上限を超えたファイルは部分取り込みせず拒否する。

queuedジョブは永続outboxであり、APIからQueueへ通知する。R2 ObjectCreated通知にも対応し、5分のscheduled sweepが通知失敗、R2成功後DB確定前の終了、期限切れconsumerを再通知する。ジョブは正本のobjectKeyを要求し、テナントを登録情報とジョブから解決する。consumerは5分leaseと所有tokenで処理権を取得する。

受付は60秒leaseと所有tokenを持つ。同じ指紋の期限切れprocessingのみCASで引継ぎ可能。lease expiry自体では取消さず、token変更で旧所有者を排除する。batchと引継ぎを同じD1で直列化し、親・子・応答にtoken guardをかける。確定結果の保持期限は既定どおりUUIDv7発行から1時間。

型変換は商品variant・事業所のDB IDを厳密に照合し、数量は安全整数、予定日は実在するYYYY-MM-DDとする。単位重量はdecimal文字列からNUMERICへ渡し、重量換算しない。transaction.importKey、voucher.importKey、detail.importKeyがあればグループ化に使う。なければ伝票番号、ファイル種別、取引行番号をそれぞれ使う。header矛盾、重複明細、参照不整合はファイル全体を拒否する。全取引・伝票・明細とジョブ完了を一つのD1 batchで保存する。取り込みだけでは作業実績を自動確定しない。

## 却下案

任意のCSV列をDB列に直結する案、最新設定を処理時に読む案、複数transactionに分けて部分保存を成功とする案、応答喪失時に無条件で再実行する案は採用しない。

## 影響

UTF-8／Shift_JISと最大件数の範囲でCSV全経路を提供する。別ファイルによる既存伝票の訂正・取消は提供しない。R2/Queue/DLQのリモート作成と通知設定はデプロイ時の環境準備であり、ローカル検証だけで完了したと扱わない。

## 検証方法

実D1/R2ローカル環境でAPI upload、再送、異内容拒否、変換保存、重複通知、業務拒否、R2直接通知、outbox修復、lease takeoverと旧所有者拒否を確認する。通常テストスイートはユーザー指定で保留。

## 再評価条件

大規模ファイル、外部コード照合、既存伝票の訂正、別形式、リモート環境やconsumerの処理時間制約が具体化した時に再評価する。
