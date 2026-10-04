# ADR 0054: 検証済みAuth0テナント識別子でD1を選択する

- Status: Accepted
- Date: 2026-10-04
- Supersedes: なし

## 文脈

アプリの業務データはテナントごとに別のD1 databaseへ保存する。WorkerはAuth0 access tokenを受け取る。D1のWorker APIは環境に設定したbindingからdatabaseへアクセスするため、token内の文字列だけで任意のdatabaseを開くことはできない。テナント数と追加頻度は未確定である。

## 決定

- Auth0 Organizationsをテナント識別に使う。クライアントは組織を指定してログインし、WorkerのauthorizerはAPI向けaccess tokenの署名、issuer、audience、有効期限を検証してから`org_id`を取得する。`org_id`がないtokenは拒否する。クライアントが自由に変更できるmetadata、ID token、未検証claimをDB選択に使わない。
- 検証済みテナント識別子をサーバー管理の登録情報へ照合し、有効なテナントに対応するD1 bindingを選ぶ。claimにdatabase ID、binding名、接続先URLを持たせない。未登録、無効、対応するbindingがない場合はfail closedとする。
- 選択したD1 bindingをrequest単位でKyselyのD1 dialectへ渡す。テナント間でDB client、query結果、認可状態を共有しない。業務上の権限と対象リソースへのアクセス可否は認証後に別途確認する。
- 検証では単一WorkerにテナントごとのD1 bindingを宣言する。tenant→bindingの登録・停止・変更と、全対象databaseへのmigration適用を運用対象に含める。テナント追加にはWorkerの設定更新と再デプロイが必要になる。
- R2はテナントごとにbucketを分ける。object key、bindingと運用方法の詳細は保存対象が確定した時点で決める。

## 却下案

- tokenのclaimをCloudflare database IDやbinding名として直接使用する案は、接続先の管理と有効性判定をtokenへ委ねる。
- リクエストheaderやpathだけで接続先を選ぶ案は、検証済みのテナント所属と接続先の対応を保証しない。
- 単一D1にtenant_id列を置く案は、テナントごとに接続DBを分離する要件を満たさない。

## 帰結

- 新しいテナントにはD1 databaseの作成、migration、接続登録、利用可能化が必要になる。無効化、復旧、schema versionの確認もテナント単位になる。
- 新しいDBをWorkerへbindingする際に設定更新とdeploymentが必要になる。FreeプランのD1 database数はアカウントあたり10個なので、検証はこの範囲で行う。規模と追加頻度が増えたら接続方式を再評価する。
- API向けaccess tokenの`org_id`とサーバー側の既知テナントを照合する。複数組織に所属するユーザーの切替フローは導入時に確認する。

## 検証

- 別テナントの有効なtokenで異なるD1へ到達し、同じ業務IDでも互いのデータを読めないことを確認する。
- 未検証token、誤ったissuer／audience、期限切れ、欠落・未知・無効な`org_id`、対応bindingなしを拒否する。
- 登録情報変更、テナント停止、migration失敗時に別テナントのDBへフォールバックしないことを確認する。
- 全テナントdatabaseのschema versionとmigration適用結果を検証し、部分失敗を検知できることを確認する。

## 再評価条件

- テナント数、追加頻度、database bindingの制限により単一Workerで運用できなくなった場合。
- 複数組織所属、テナントをまたぐ管理操作、R2の分離要件が具体化した場合。
