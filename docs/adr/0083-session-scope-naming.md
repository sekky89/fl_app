# ADR 0083: 業務共通の状態所有境界をSessionと命名する

- Status: Accepted
- Date: 2026-10-25
- Supersedes: 既存方針・ADRの「Login session」というスコープ／Storeの命名のみ

## 文脈

現在の設計では、アプリの起動・認証を所有するApp Storeと、複数の業務Flowから使う共通状態を所有するLogin session Storeを分離している。後者はcurrent user、権限、メニュー、不変なroute graphなどを扱い、一つのFlowより長く、アプリプロセスより短い寿命を持つ。

ユーザーは、この境界の責務を「認証後」や「ログイン」よりも「業務共通」と捉えている。認証はこの境界を開始・終了する条件であり、共有する業務情報全体の責務を表す名前ではない。検討の結果、正式名称をSessionとすることを決定した。図や説明だけでなく、実装の命名にも適用する。

## 決定

業務を横断して共有する状態とactionの所有境界を`Session`、その論理的な寿命を`Session scope`（識別子では`SessionScope`）、所有者を`Session Store`（実装classでは`SessionStore`）と呼ぶ。「業務共通」は責務の説明として用い、型名に追加しない。

Sessionは、同じ利用が続く間の業務共通状態を表す。認証SDKやサーバーの認証セッションそのものとは区別する。スコープ名だけを理由に、新しい`SessionScope` Widget、nested `ProviderScope`、`ProviderContainer`、IDを導入しない。

App Storeは起動・認証状態と操作を所有し、Session Storeは業務共通のstateとactionを所有する。Flow Storeは一つの業務内、Screen ViewModelは一画面内の状態と操作を所有する。メモリ上の業務共通状態の正本はSession Storeに置き、Repositoryや各Flowへ可変コピーを分散しない。

寿命と依存方向は従来どおりとする。同時にactiveなSessionは一つであり、認証成立を受けて共有設定を取得・検証する。logout、認証期限切れ、ユーザー切替では旧Sessionのsnapshotと進行中の取得結果を無効化し、Flow／Screenの状態を引き継がない。App Storeは存続して未認証状態へ戻る。Session StoreはApp Storeの認証状態に依存できるが、App StoreからSession／Flow／Screen Storeへの依存は追加しない。

### 実装の命名変更

以下を実装変更の対象とする。参照元、テスト、Riverpod／Freezedの生成出力も同時に揃え、旧名の互換aliasを残して二つのownerが存在するように見せない。

| 現在 | 採用する名称 |
| --- | --- |
| `LoginSessionStore` | `SessionStore` |
| `loginSessionStoreProvider` | `sessionStoreProvider` |
| `LoginSessionState` | `SessionStoreState` |
| `LoginSessionInactive`／`LoginSessionReady`／`LoginSessionLoadError` | `SessionStoreInactive`／`SessionStoreReady`／`SessionStoreLoadError` |
| `loginSessionConfiguration`／`loginSessionConfigurationProvider` | `sessionConfiguration`／`sessionConfigurationProvider` |
| `LoginSessionHost`／`login_session_host.dart` | `SessionHost`／`session_host.dart` |
| domainの`RouteScope.loginSession` | `RouteScope.session` |

既存の`SessionState`／`sessionViewProvider`は、AppとSessionの状態から導出する読み取り専用projectionであり、Session Storeの可変stateの正本ではない。StoreのStateは`SessionStoreState`とすることでこのprojectionとの名前の衝突・責務の混同を避ける。今回の決定は`BootstrapStore`、個別Flow Store、既存の`SessionRepository`や`SessionConfiguration`の改名を要求しない。

API契約に現存する`loginSession`などのwire valueは、この内部命名変更だけでは変更しない。生成API型は契約のまま扱い、infrastructure adapterでdomainの`RouteScope.session`へ変換する。契約の変更が必要になった場合は、OpenAPIと互換性を別途評価する。過去ADRは当時の判断記録として保持し、現在方針は`docs/concept.md`と本ADRを参照する。

## 却下案

- `LoginSession`／「認証後」: 開始条件が前面に出て、業務共通の状態とactionを所有する責務が伝わりにくい。
- `UserContext`／`BusinessContext`: ユーザー情報だけに範囲を狭めて見せたり、この境界だけに`Context`を付けたりする必要がない。AppやFlowもそれぞれの文脈を持つ。
- `Business`／`BusinessCommon`: 採用する用語として合意されず、個別の業務Flowとの粒度の区別も名前だけでは伝わりにくい。
- `Shared`／`CrossWorkflow`: 共有の事実や利用箇所を表すが、保持する単位と寿命の表現にはSessionを採用する。

## 帰結

設計用語と実装名をSessionへ統一する。業務共通という責務と、認証に連動する寿命は分けて説明する。認証方式、state ownerの数、配置、データ保持・破棄条件、immutableなmenu／route graphの契約は変更しない。

本ADRの追加時点では、方針文書・依存図の用語を更新する。上表のproduction code、テスト、生成出力の改名は後続の実装作業とし、ADRのAcceptedは実装移行の完了を意味しない。

## 検証

- 文書・図ではSessionを正式名称とし、旧名は移行説明と過去ADRに限定する。
- 実装移行時には、対象のsource、参照元、テスト、生成出力に旧識別子が残らないことを確認する。外部契約由来の識別子はadapter境界に限定する。
- `mise run generate:dart:check`と`mise run architecture:validate`、関連する静的解析・既存テストを実行する。
- 起動・認証成功・設定取得失敗と再試行、Flowの子画面pop／終了／再進入、logout失敗時のSession維持、logout成功／認証期限切れ／再ログイン時の旧状態と遅延結果の無効化が改名前と同じ契約を満たすことを確認する。
- wire valueからdomainの`RouteScope.session`への変換と、読み取り専用projectionが第三のstate ownerにならないことを確認する。

## 再評価条件

複数Sessionの同時利用、認証に依存しない業務共通状態、業務状態のSessionをまたぐ保持、または一つのSession内に別の独立した共有寿命が必要になった場合。
