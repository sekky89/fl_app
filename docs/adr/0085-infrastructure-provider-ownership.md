# ADR 0085: 基盤providerを独立した所有・提供の必要性に基づいて分割する

- Status: Accepted
- Date: 2026-10-25
- Supersedes: なし。ADR 0031の責務単位のcompositionと既存のstate owner／Dependency provider分類を具体化する

## 文脈

同じ寿命・業務責務の可変状態は一つのStoreへ集約する。一方、HTTP接続、Router、DB、SDK等は同じApp寿命であっても生成条件、利用者、解放責任が異なる。スコープを一つのproviderと同一視すると基盤の責務が混在するが、「基盤だから分割可」だけでは不要なproviderの乱立を防げない。

ユーザーは、独立した生成・共有・差し替え・解放の必要性がある単位に限って基盤providerを設ける方針を採用した。個々のclassや補助オブジェクトごとのprovider化は要求しない。

## 決定

### 分割の基準

業務状態のownerと基盤依存を提供するDependency providerを区別する。前者は同じ寿命・同じ業務責務なら集約し、後者は次の条件をすべて満たす場合に独立したproviderを定義できる。

1. 対象と責務が一つに定まり、業務stateや取得snapshotの正本を所有しない。HTTP接続、Router等の内部状態や資源は、その対象の動作・解放に必要なものとして扱う。
2. 複数の利用者による同一instanceの共有、環境や外部接続の差し替え、非同期初期化、独立した取消・解放など、既存ownerの内部構築だけでは満たせない具体的な提供・所有の必要性がある。単にテスト可能なclassであることや、将来の再利用の可能性だけでは分割しない。
3. 生成する時点、保持期間、再生成する条件、解放する主体と方法を説明できる。依存するSessionの状態変更と基盤instanceの再生成を同一視しない。
4. 既存providerやownerでは必要性を満たせない理由があり、同じ接続、設定、購読、解放責任を重複して所有しない。

独立した契約を持たない補助オブジェクトは、そのowner内部で構築する。単なる転送・再公開・プロパティの取り出しだけを目的としたproviderは追加しない。画面向けの必要な契約、実際に差し替える依存、観測範囲を限定する導出は、それぞれの具体的な必要性で判断する。

Scopeは保持する期間、providerは提供・所有する単位であり、一対一ではない。App／Session／Flowに複数のDependency providerを置けるが、そのscopeのStoreに基盤instanceの一覧を保持させない。必要なcomposition providerを`app/composition/<responsibility>`へ配置し、具象adapterはinfrastructureに置く。Router固有の生成・解放は既存のrouting所有境界に置き、全providerをcompositionへ移すことは要求しない。

### Repositoryへの注入

Repositoryはstatelessなデータアクセス境界を維持する。Service、API client、接続factory等はconstructor等から注入できるが、Riverpodの`Ref`やprovider自体をRepositoryへ渡さず、RepositoryからStore／compositionを参照しない。domainのRepository契約へDioや生成API clientの型を公開しない。

Repository実装と外部依存の選択・結線はcomposition providerが担当する。Session／Flow Storeは結線済みのdomain Repository契約を利用し、業務データのキャッシュ、更新中状態、再試行等を所有する。「Session／Flowで保持する」は論理的な寿命の指定であり、StoreがDioを取得してRepositoryを手動生成することを意味しない。

Dio、interceptor、生成API clientを同じ接続単位で生成・解放し、Dio単体の独立した利用者がない場合、接続ownerまたはfactoryの内部にまとめる。`dioProvider`を必須としない。独立した共有・注入が必要な場合に限り個別providerを設け、共有接続の解放と各Session／Flowのrequest取消を分離する。一つのFlowの終了で、共有接続を利用する別の処理まで停止させない。

GoRouterは通信接続とは利用者・設定・解放責任が異なり、独立したproviderで所有できる。App寿命のRouterがSessionのsnapshotに応じてrouting configを更新する場合でも、Session Storeの正本をRouter側の別の可変業務stateとして複製しない。設定の反映とinstance再生成の条件を明示する。

## 現実装と適用範囲

- `apiClientFactoryProvider(configuration)`は共通通信設定と認証callbackを結線し、factoryの`create`がDioと生成clientを束ねた`ApiClientConnection`を生成する。独立した`dioProvider`はない。
- 業務Repositoryのcompositionは`createLogisticsApiGateway`で接続とrequest取消scopeを生成し、呼び出し元providerの`ref.onDispose`で取消と接続のcloseを行う。Repository実装はgatewayへ委譲し、業務stateを保持しない。接続の寿命は呼び出し元providerの保持期間に従う。
- Session設定取得用Repositoryはfactoryを注入され、取得操作内で接続を生成し、`finally`でcloseする。Repository instanceの寿命と通信接続の寿命は一致しない。
- `routerProvider`はGoRouterとrouting configを所有し、Sessionの導出状態をlistenして設定を更新する。provider破棄時に両方をdisposeする。

決定時は基準の文書化に留めた。実装移行ではcompositionの20個、routingの1個、startupの基盤依存3個を上記四条件で調査した。Session等の業務state ownerはこの個数に含めない。

### 実装移行の対象

- 8業務のRepository、Session Repository、API factoryは独立した契約、注入、通信の所有責任を持つため維持する。
- logger、navigator observers、開発用通信diagnostics、audio初期化、startupの設定取得・認証・SDK初期化は実際の共有・差し替え・資源所有に必要なため維持する。
- Stock／Importsのoperation ID転送providerは除き、既存の共通factoryを直接利用する。
- 利用者のないclockとhapticのprovider、bootstrapで既定と同じSession Repositoryを生成するoverride、startup認証ownerへの転送だけのAuth0 providerを除く。Haptic adapterの契約自体は維持する。
- Routerの遅延callbackはprovider破棄後に実行しない。Session設定の反映では同じRouter instanceを維持する。
- ADR 0086の短期処理の取消はdomainの取消契約でRepositoryへ渡し、infrastructureでFlowの通信取消scopeに結び付ける。子処理の取消でFlow接続をcloseせず、後続処理を継続できるようにする。

単一のApp共用Dioやwire API契約への変更は行わない。Session設定取得は従来どおり遅延結果を破棄し、操作完了時に接続をcloseする。今回の短期処理の物理取消をSession設定取得へ拡張することは対象に含めない。

## 却下案

- 同じscopeの依存を一つのStore／providerへ集約する案。業務状態と基盤の設定・解放責任を混在させる。
- 基盤classや補助オブジェクトごとにproviderを作る案。提供する必要性のない中間層や転送だけの結線が増える。
- 各StoreがDioやRepositoryを直接生成する案。業務処理と具象実装の選択・結線が混在する。
- Sessionに依存する基盤はすべてSession変化で再生成する案。不要な再接続やRouterの破棄を招き、設定反映と資源寿命を混同する。

## 帰結

基盤providerの追加時は、上記四条件と生成・再生成・解放の契約をレビューで確認する。同じApp寿命でも独立した責務は分けられる一方、内部部品をすべてproviderとして公開する必要はない。DIによる差し替えと業務stateの所有を区別し、業務状態の集約ルールを維持する。

## 検証

- provider追加時には、対象、利用者、分割の必要性、寿命、再生成条件、解放、既存ownerとの非重複を実コードで確認する。四条件を満たさない場合は既存owner内へ戻す。
- Repositoryが業務state／cacheを持たず、StoreやRiverpodを参照せずに注入された依存だけで動作することを確認する。
- 実装変更時には必要な既存テストで接続のclose、Flow単位の取消、logout／認証期限切れ後の旧要求・遅延結果の扱い、Router更新とdisposeを確認する。App共用接続へ変更する場合は他の利用者を巻き込まないことも検証する。
- provider・境界を変更した場合は`mise run architecture:validate`、生成対象の変更時は`mise run generate:dart:check`と関連する解析・テストを実行する。本ADR追加だけでは実装・実機検証の成功を主張しない。

## 再評価条件

接続共有の要求、複数Session、環境切替、並行する業務、資源の初期化・解放コスト、providerの増加による具体的な重複や責務混在が確認された場合。
