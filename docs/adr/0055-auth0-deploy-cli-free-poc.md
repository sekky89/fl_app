# ADR 0055: Auth0 FreeでIaCを検証する

- Status: Accepted
- Date: 2026-10-04
- Supersedes: なし

## 文脈

Auth0の設定をコードで管理したいが、Terraformの導入は避けたい。現段階の目的は認証基盤の検証であり、FlutterアプリとWorkerの認証接続は後で行う。React Native PoCは既に検証用Auth0テナントを使うが、そのNative ApplicationとAPI audienceはこのアプリのものではない。PoCは独自の`organization_ids` claimを使い、Post Login triggerをそのリポジトリで管理している。

## 決定

- 検証にはAuth0 Freeプランと公式Auth0 Deploy CLIを使う。CLI導入時にバージョンを固定し、実行入口は`mise` task、テナントごとの資格情報は`fnox` profileから渡す。現状の`fnox.toml`の`plain` providerにはCLIのclient secretを置かず、導入前に`age`などの暗号化providerを設定する。
- 静的な設定をリポジトリに保持し、Deploy CLIの管理対象を明示する。API、アプリ、必要なActionなどは、それぞれの識別子と用途が決まってから設定へ追加する。動的に作成する組織とその所属情報はDeploy CLIの管理対象から外す。
- 検証用Auth0テナントのdomainとユーザー基盤は共有する。このFlutterアプリには別のNative Applicationを作成し、新しいWorker APIには別のAuth0 API identifierを与える。domainなど再利用する値はこのリポジトリの`fnox` profileへ複製して独立管理し、他リポジトリの設定ファイルやsecretを参照しない。既存アプリのclient IDやAPI audienceをそのまま使用しない。共有テナントのPost Login triggerを上書きしないよう、このリポジトリのDeploy CLIから`actions`と`triggers`を管理しない。
- このアプリのNative Application名は`fl-camel`とする。開発用のAndroid application IDとiOS bundle identifierは`com.h4cca.camel.dev`を使う。
- 適用前に`--dry-run`で差分を確認し、`AUTH0_ALLOW_DELETE=false`を維持する。CLI用のManagement API資格情報やActionなどの秘匿値の平文はリポジトリへ保存しない。静的な設定には置換キーだけを置き、実行時に`fnox`の暗号化providerから`AUTH0_KEYWORD_REPLACE_MAPPINGS`へ注入する。secretを含むexportは行わない。初回のCLI用Machine-to-Machineアプリと権限付与は、別途ブートストラップする。
- Freeに含まれるAuth0テナントは1つ、組織は5つ。外部API向けMachine-to-Machine認証は月1,000回の枠があるが、Deploy CLIが使うAuth0 Management API向けtokenはその枠に算入されない。Actionにもプラン上限がある。組織に紐づくM2M Access for OrganizationsはFreeの対象外だが、今回の`org_id`は利用者が組織へログインして得るaccess tokenから取得する。`dev`、`stg`、`prod`それぞれに分離したAuth0環境が必要になる段階でプランと運用方法を再評価する。

## 却下案

- Terraformは今回の検証に対して導入と保守の負担が大きいため採用しない。
- Dashboardだけで設定を維持する案は、設定の差分と再現手順をリポジトリへ残せないため採用しない。
- 未確定のaudience、callback URL、組織を仮の値でIaCへ固定する案は採用しない。

## 帰結

- Deploy CLIが管理する静的な設定と、アプリが運用時に管理するテナント組織を分ける必要がある。
- このアプリ用の`fl-camel` Native Applicationは検証用テナントに作成済みで、公開client IDを`dev` profileへ記録した。Android／iOSの開発用callbackとlogout URL、Android開発用証明書のSHA-256、iOS Apple Team ID／bundle identifierも設定する。Worker API identifierは`urn:com:h4cca:camel:api:dev`とする。署名済み端末でのApp Links／Universal Links検証、Auth0 Organizationと所属情報は別途準備する必要がある。
- 検証用テナントdomainはこのリポジトリの`dev` profileへ複製済み。
- Freeプランでは検証規模に上限があり、本番環境の分離やテナント増加をそのまま保証しない。

## 検証

- 実テナントの導入時に、CLIが管理する資源の範囲を限定してexportし、secretを含まない設定とdry-run差分をレビューする。
- `AUTH0_ALLOW_DELETE=false`のまま、差分確認後に検証用テナントへ適用し、再度dry-runして意図しない変更が残らないことを確認する。
- 組織を運用時に作成する場合、CLI適用後も組織と所属情報が維持されることを確認する。

## 再評価条件

- Freeプランの組織、Action、Machine-to-Machine認証回数の上限に達した場合。
- 環境別テナント、カスタムドメイン、複数組織の利用や本番SLAが必要になった場合。
- Auth0以外のクラウド資源も含む統一的なIaC運用が必要になった場合。

## 参考資料

- [Auth0 Pricing](https://auth0.com/pricing)
- [Deploy CLIの設定](https://github.com/auth0/auth0-deploy-cli/blob/master/docs/configuring-the-deploy-cli.md)
- [Deploy CLIのdry-run](https://github.com/auth0/auth0-deploy-cli/blob/master/docs/using-dry-run.md)
- [Management API tokenのM2M枠除外](https://support.auth0.com/center/s/article/Do-Management-API-tokens-count-towards-my-M2M-token-quota)
- [M2M Access for Organizationsの提供プラン](https://auth0.com/docs/manage-users/organizations/organizations-for-m2m-applications)
