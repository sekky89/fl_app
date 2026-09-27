# ADR 0043: UseCase層を廃止し、actionを寿命に応じたStoreが所有する

- Status: Accepted
- Date: 2026-09-27
- Supersedes: ADR 0024のUseCaseに関する決定、ADR 0030、ADR 0031・0034のusecase依存／配置に関する決定、ADR 0040の設定取得・検証をUseCaseが所有する決定

## 背景

独立した`lib/usecase`層は、現状ではRepository／Gatewayへの単純な委譲とsession設定の取得・検証を主に所有している。実際の業務状態、処理中の競合、再試行、破棄はすでに寿命を持つstate owner側が管理する。UseCaseを常に経由する規則は、actionの所有者を分かりにくくし、委譲classとDI providerを増やしている。

認証前後の共有state、複数画面をまたぐflow state、画面固有stateには異なる寿命がある。これらを一つのアプリ全体Storeへ集約せず、必要な最小寿命の所有者へactionを置く。

## 決定

- 独立したapplication UseCase層と`lib/usecase`を廃止する。Repositoryのmethodを一対一で包むaction classを作らない。
- 認証前に共有するstateとactionはApp Store、認証後に共有するstateとactionは別のLogin session Storeが所有する。App Storeはbootstrap、認証復元・ログインと未認証状態を担当し、Login session Storeはsession設定の取得、不変snapshot化、route契約の検証、current userとメニューを担当する。同じ意味の状態を両Storeへ複製しない。
- 複数画面にまたがる業務state、読み取りsnapshot、更新中状態、再試行と業務actionはfeature内のFlow Storeが所有する。画面固有の表示・入力状態と操作はScreen ViewModel／Storeが所有する。同じView／ViewModelを異なるFlow Storeで再利用するため、ViewModelは具体的なFlow Store型ではなく、その画面が必要とする最小限の型付きscreen-facing契約へ依存する。全画面共通の万能interfaceは設けない。
- state owner同士の依存は短い寿命から長い寿命へ向ける。Screenから画面向け契約を介してFlowへ、Flowから必要なLogin session／App contextへ依存できるが、逆向きには依存しない。Screen ViewModelはbusiness Repositoryを直接利用しない。
- Flow、Login session、App Storeは必要なdomain Repository契約を利用する。Repository実装と外部SDK等の選択・結線は`app/composition`に置く。Repositoryは引き続きstatelessなdata access境界、Storage／DBは永続stateの正本とし、StoreからService／Storageを直接更新しない。
- StoreはRiverpodの既存lifecycleを使い、独自のcontainerや破棄機構を重ねない。logout／認証期限切れ時はLogin session Storeと配下のFlow／Screen Storeを破棄し、App Storeは維持して未認証状態へ戻す。進行中のsession取得結果は無効化し、旧sessionを復活させない。

## 却下案

- UseCase層を維持する案は、現状の委譲と状態所有の分離を残す。
- すべてのactionを一つのApp Storeへ集約する案は、flow／screen終了後も短命な状態を保持し、変更理由を混在させる。
- Screen ViewModelから直接Repositoryを呼ぶ案は、複数画面で共有するsnapshotや再試行の所有者を分散させる。
- Flow StoreからScreen Storeを参照する案は、広い寿命から狭い寿命への依存を作り、画面破棄後の参照を招く。

## 帰結

- `View → Screen ViewModel／Store → Flow Store → Repository → Service／Storage`が共有業務stateの基本経路となる。認証・session actionは対応するApp／Login session StoreからRepositoryへ進む。
- `app/composition`はRepository等のstatelessな依存結線に限定する。業務stateやactionをcomposition providerへ移さない。
- 純粋な業務規則は`domain`に残す。Widgetbookの`@UseCase`はWidget previewの用語であり、本ADRのapplication UseCase層とは無関係である。
- 過去のADRや検証レポートは当時の判断・証跡として残し、現在の構成と異なる記述は本ADRと`docs/concept.md`を優先する。

## 検証

- 在庫flowのload、scan、validation、submit、明示retryでFlow Storeが唯一のsnapshotとoperation IDを保持することを確認する。
- App Storeのbootstrap・認証状態と、Login session Storeの設定取得・検証・logout／認証期限切れ中の非同期結果無効化を別々のowner testで確認する。
- screen pop、flow exit、logoutで各state ownerが破棄され、逆方向のstate依存と`lib/usecase`のproduction参照が残らないことを確認する。
- code generation、静的解析、architecture gate、関連するunit／widget testを実行する。

## 再評価条件

複数の寿命のStoreから再利用する、状態を持たない独立した業務調整が実際に必要になった場合、その責務と所有者を個別に再評価する。その場合もUseCase層を機械的に復活させない。
