# ADR 0082: Cloudflare dev環境の公開とfnox認証

- Status: Accepted
- Date: 2026-10-13
- Supersedes: なし

## 文脈

ユーザーはCloudflareへのデプロイを要求した。従来のWorker設定はローカルD1の仮IDを使い、devアプリのAPI接続先もlocalhostだった。既存の暗号化Cloudflare dev資格情報とKeychainのage鍵を利用できる。

## 決定

dev専用Worker、テナント別D1、CSV用R2、取り込みQueueとDLQを設ける。`cloudflare.config.ts`は明示したdev modeで実リソースを参照し、ローカルmodeでは従来のローカルD1を使う。R2とQueueのbinding、consumer、5分間隔のscheduled triggerを宣言する。

資格情報はこのリポジトリのfnox `cloudflare-dev` profileに暗号化したまま保持し、Keychainからage鍵を解決する。他リポジトリを実行時に参照しない。`backend:plan:dev`はビルドのみ、`backend:deploy:dev`は必須値と実DB IDの検査、dry-run、両D1のmigration、Worker公開を順に実行し、子プロセスの失敗で停止する。

devアプリのAPI_BASE_URLを公開HTTPS originとする。`backend-local` profileはlocalhostを上書きし、ローカルWorkerの入口でのみ併用する。端末上の既存バイナリへ接続先を反映するにはdevアプリの再ビルドが必要になる。

R2の`voucher-imports/` prefixへObjectCreated通知を設定し、取り込みQueueへ送る。API経由の通知との重複は既存の取り込み処理で抑止する。直接配置も登録済みジョブのobject keyとの一致を要求する。

## 却下案

- localhostをdev端末の接続先として維持する案は、実機からMac上のAPIへ接続できないため採用しない。
- ブラウザ認証のみでデプロイする案は、既存の暗号化APIトークンをfnoxで利用できるため採用しない。

## 帰結

リモートdevとローカル検証が分離され、端末からlocalhostに接続せずAPIを利用できる。リソース作成とR2通知設定は初回準備であり、通常のデプロイtaskが既存DBのデータを複製したりサンプルデータを投入したりすることはない。stg／prodの公開は別途設定する。

## 検証

dev Workerのdry-runと公開、両D1のmigration履歴・テーブル数・外部キー整合性、公開HTTPS APIの未認証401を確認する。ユーザー認証後の実機フローは別の検証とする。

## 再評価条件

stg／prodの公開、独自ドメイン、資格情報の分離、テナント追加や既存DBのmigration基準切替が必要になったとき。
