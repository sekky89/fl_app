# ADR 0056: Worker開発にCloudflare CLI `cf`を使用する

- Status: Accepted
- Date: 2026-10-04
- Supersedes: なし

## 文脈

WorkerとD1のローカル検証はWranglerで構成されていた。Cloudflareは2026年9月に`cf` CLIのbetaを公開し、Worker開発、ビルド、デプロイとCloudflare API操作を一つのCLIで扱えるようにした。

## 決定

- Workerの設定を`cloudflare.config.ts`へ移し、`mise` taskからバージョン固定した`cf`でローカル起動とデプロイのdry-runを実行する。
- D1スキーマのsource of truthは引き続きDrizzleとする。migrationはレビュー済みSQLをD1履歴へ適用する。
- 現行の`cf` betaでは、この開発環境の`cf d1 migrations apply --local`と`cf d1 raw --local`が結果を出してもプロセスを終了しない。この間はローカルD1のmigrationとseedに限りWranglerを使い、成功終了を確認する。互換設定の`wrangler.jsonc`はテストharnessとこの操作のために維持する。

## 却下案

- `cf`の終了しないローカルD1操作を、出力だけを見て成功扱いする案は、処理完了を確認できない。
- 既存のWorker起動とビルドをWranglerだけに固定し続ける案は、`cf`を開発CLIとして使う方針を満たさない。

## 帰結

- `cf` betaの仕様変更時には設定とCLI呼び出しを確認する。Cloudflareへの本番デプロイには実際のD1 ID、アカウント設定、資格情報とremote migrationの手順が別途必要である。
- `cf`のローカルD1操作が正常終了する版へ更新できた時点でWrangler互換経路を廃止する。

## 検証

- `cf deploy --dry-run`でWorkerと2つのD1 binding、Auth0設定値が解決されることを確認する。
- `cf dev`でローカルWorkerを起動し、認証なしのリクエストが401を返すことを確認する。
- 両方のローカルD1でmigrationとseedが成功終了することを確認する。

## 再評価条件

- `cf`のbeta仕様またはローカルD1操作の終了動作が変わった場合。

## 参考資料

- [Cloudflare CLI](https://developers.cloudflare.com/cf/)
- [Wranglerからの移行](https://developers.cloudflare.com/cf/wrangler/migrate/)
- [ローカルD1操作](https://developers.cloudflare.com/cf/projects/#local-resource-data)
