# ADR 0087: Dependabotによる週次の依存更新

- Status: Accepted
- Date: 2026-10-25
- Supersedes: なし

## 文脈

ユーザー要件は、ローカルtoolchainとpackageの更新に加えてDependabotを導入すること。従来のconceptはDependabotまたはRenovateの選定を保留していた。

repositoryにはルートPub workspace、独立した`tools/architecture_lints`、`auth0`・`backend`・`tools/checks`のBun project、Android Gradleがある。Bunはtext形式の`bun.lock`を使用する。GitHub Actions workflow、BundlerのGemfile、管理対象のSwiftPM `Package.swift`は存在せず、iOSにはXcodeの`Package.resolved`がある。

## 決定

- `.github/dependabot.yml`でDependabotを選定する。運用上の初期値として毎週月曜日に更新を確認し、majorを含む更新PRをreviewする。自動mergeは設定しない。
- Pubはworkspace rootと独立したAnalyzer Pluginに別々の更新設定を置く。workspace memberごとの重複jobは作らない。
- Riverpod関連packageはversion更新とsecurity更新のそれぞれでgroup化し、互換解決とコード生成を一組として確認する。group化だけで互換性の保証とはしない。
- Bunには`bun` ecosystemを使い、3つのprojectを明示する。Androidは`gradle` ecosystemで検出する。
- backendは公式のnpm alias構成でTS 7と互換API用TS 6を併用する。`@typescript/native`を`npm:typescript`へ割り当てて`tsc`による型検査に使い、`typescript`を`npm:@typescript/typescript6`へ割り当てて`openapi-typescript`のJavaScript Compiler APIを維持する。当初のTS 6固定はユーザー提示の併用方法を確認して撤回し、DependabotのTS 7除外も解除する。generatorが新APIに対応した時点で互換packageの必要性を再評価する。
- `target-branch`は指定せず、現在のdefault branchである`develop`を使用する。security updatesにも適用される設定を非default branch向け設定と分離してしまうことを避ける。
- 存在しないworkflow、Gemfile、`Package.swift`向けのjobは作らない。対応する管理対象を導入した際に追加する。

## 却下案

- Renovateとの併用: ユーザーが指定したDependabotと更新PRが重複する。
- Bun projectをnpmとして扱う: text形式のBun lockfileをnative ecosystemで更新できるため不要。
- 全packageを単一groupで更新する: unrelatedな更新の影響を切り分けにくくなる。

## 帰結

- GitHubでのversion更新は設定がdefault branchに反映されてから開始する。ローカルファイルの作成だけでは稼働確認にならない。
- alertsとsecurity updatesのrepository設定は別途確認する。Gradleのsecurity updatesにはdependency submissionが必要で、この設定だけでは有効化されない。
- Dependabotは`mise`管理のFlutter・Bun・Java等のtoolchainを更新しない。Xcode projectとFlutter生成物に依存するSwiftPMも今回の監視対象外。
- Gradle依存の静的更新は可能だが、wrapper更新にはGradle実行が必要になる。Flutter SDK・`local.properties`・flavor環境値を前提とする現構成でwrapper更新が成功するかはGitHubのjob結果で確認する。失敗時は既存の`mise`経由で更新し、bot用にsecretや環境値を埋め込まない。
- PRの更新内容に応じて既存のquality gate、コード生成差分確認、native検証を行う。特にmajor更新はmigrationと最低OS等の影響を人が確認する。

## 検証

- YAMLとDependabot schemaを検証し、対象directoryと実在するmanifest／lockfileを照合する。
- default branchへの反映後にGitHubのDependabot job、対象manifest、作成されたPRを確認する。Pub workspaceのmemberと共有lockfileの整合、およびRiverpod groupの解決結果を確認する。
- platform buildや実機検証は更新対象に応じて実施し、設定の構文検証で代用しない。

## 再評価条件

- GitHub Actions、Bundler、管理対象のSwiftPM manifestを導入した場合。
- 更新PR数や待ち時間が運用負荷になる場合、またはtoolchainの自動更新が必要になった場合。
- DependabotのPub workspace、Bun、Gradle wrapperの実行結果に未対応が判明した場合。

## 参照

- [Dependabot supported ecosystems](https://docs.github.com/en/code-security/reference/supply-chain-security/supported-ecosystems-and-repositories)
- [Dependabot options reference](https://docs.github.com/en/code-security/reference/supply-chain-security/dependabot-options-reference)
- [Pub workspace manifest fetcher](https://github.com/dependabot/dependabot-core/blob/main/pub/lib/dependabot/pub/file_fetcher.rb)
- [TypeScript公式のTS 6／7併用方法](https://devblogs.microsoft.com/typescript/announcing-typescript-7-0/#running-side-by-side-with-typescript-6.0)
