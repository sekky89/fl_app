# 業務アプリ向けアーキテクチャ検証 PoC

## 目的

中〜大規模の Flutter 業務アプリを想定し、保守性、テスト容易性、オフライン動作、パフォーマンス、ネイティブ SDK 連携を検証する。

本アプリは、実案件へ転用可能なアーキテクチャと開発手法の検証を目的とする。本番で利用予定の画像認識 SDK は組み込まず、同一インターフェースを実装するスタブへ置き換える。

## 対象プラットフォーム

- iOS
- Android
- Web
  - UI、状態遷移、ポータビリティおよびスタブ実装の確認を主目的とする。
  - ネイティブ固有機能の品質保証は iOS／Android 実機の integration test で行う。

## Flavor／環境管理

- Flutter の flavor を利用し、最低限 `dev`、`stg`、`prod` を提供する。
- 環境は将来の追加・削除を前提とし、環境名をアプリコードや CI/CD の条件分岐へ散在させない。環境定義と Store 配布先の対応を一元管理する。
- iOS は Scheme／Build Configuration、Android は product flavor を環境定義と対応させる。
- 各環境で、bundle identifier／application ID、表示名、アイコン、API endpoint、認証設定、Deep Link、ログ・監視設定を分離できる構成とする。
- 同一端末へ複数環境をインストールできるよう、少なくとも非本番環境と本番環境の application ID を分ける。
- ビルド時に対象 flavor を必須指定し、指定漏れによって誤った環境へ接続しないようにする。
- `prod` の値を暗黙のデフォルトとして扱わず、環境と配布先の組み合わせをビルド前に検証する。

## 環境依存値／シークレット管理

- 開発ツール、Flutter、Rubyなどのバージョンと共通タスクの入口を `mise` で管理する。
- 環境依存値とシークレットは `mise` と `fnox` を組み合わせて管理し、`dev`、`stg`、`prod` に対応する profile／設定を明示する。
- シークレットの実体、平文の `.env`、署名鍵、Store API key、サービスアカウント鍵をリポジトリへコミットしない。
- ローカル開発と GitHub Actions の双方で、同じ名前と解決規則を用いて必要な値を実行時またはビルド時に注入する。
- 値の必須チェックをビルド開始前に行い、不足、空文字、対象環境との不一致がある場合はfail-fastする。
- ログ、CI出力、ビルド成果物へシークレットを出力しない。必要な一時ファイルはジョブ終了時に破棄する。
- モバイルアプリへ埋め込まれた値は利用者が解析できるため、クライアントシークレットとして扱わない。秘匿が必要な資格情報や認可判断はバックエンド側へ保持する。
- シークレットの保管先、アクセス権、ローテーション、失効手順、緊急時対応の詳細は別途定義する。

## パッケージ構成

- Dart の Pub workspace を利用した monorepo 構成とする。
- アプリ固有機能と再利用可能な機能を package 単位で分離する。
- 初期候補は以下とする。
  - `app_core`: 共通モデル、エラー型、基盤インターフェース
  - `api_client`: OpenAPI 生成コードと Dio 設定
  - `auth`: Auth0 の抽象化と認証状態管理
  - `design_system`: Theme と共通 Widget
  - `image_recognition`: 画像認識インターフェースとスタブ
- 過度な細分化は避け、独立した責務、テスト境界または再利用性がある単位だけを package 化する。

## アーキテクチャ

- MVVM を採用する。
  - View: UI の描画とユーザーイベントの通知
  - ViewModel: UI State、画面ロジック、非同期処理の状態管理
  - Repository: アプリケーションデータの source of truth
  - Service: API、ローカル DB、ネイティブ SDK など外部システムとの接続
  - UseCase: 複数 Repository をまたぐ複雑な業務処理に限り導入
- Riverpod と `riverpod_generator` を利用する。
- ViewModel は `Notifier`／`AsyncNotifier` を基本とし、画面の状態を不変な State として公開する。
- 永続化すべき状態や業務状態を Widget 内へ保持しない。
- ディレクトリ構成は feature-first とし、各 feature 内で View、ViewModel、State を近接させる。

## UI と状態管理

- View は原則として StatelessWidget／ConsumerWidget で構築し、状態管理を ViewModel 側へ集約する。
- StatefulWidget／ConsumerStatefulWidget は、以下のような Widget のライフサイクルに属する一時的状態に限定する。
  - `AnimationController`
  - `TextEditingController`
  - `FocusNode`
  - `ScrollController`
  - OS や Widget ライフサイクルとの連携
- `StatefulWidget` を禁止事項にはせず、ViewModel へ移すべき状態とローカル UI 状態を区別する。
- `ref.watch(provider.select(...))`、Consumer の局所配置、Widget の分割によって再ビルド範囲を限定する。
- 可能な箇所では const constructor を使用する。
- 大規模リストには `ListView.builder`、`SliverList.builder`、`SliverGrid.builder` などの遅延生成を利用する。
- `SliverToBoxAdapter` 内に大規模な `Column` を配置するなど、仮想化を失う構成を避ける。
- パフォーマンス判断は Stateless／Stateful の種別だけで行わず、Flutter DevTools の frame chart と rebuild 情報で計測する。

## データモデルとコード生成

- `freezed` と `freezed_annotation` を利用する。
- JSON シリアライズには `json_serializable` を利用する。
- ルーティングには `go_router` と `go_router_builder` を利用する。
- API クライアントは OpenAPI 定義から生成し、HTTP クライアントに Dio を利用する。
- 生成ツールのバージョンを固定する。
- CI でコード生成を実行し、生成差分が残らないことを検証する。

## 通信とパース処理

- HTTP 通信は非同期 I/O として実行し、通信処理自体を一律に background isolate へ移さない。
- Dio の `FusedTransformer` を利用し、大規模 JSON の UTF-8／JSON デコードを background isolate へ移す。
- isolate へ切り替えるレスポンスサイズの閾値は設定可能にし、初期値は Dio 標準の 50 KiB とする。
- 閾値を下げる場合は、実機で isolate 起動・データ転送コストを含めて計測する。
- JSON から OpenAPI 生成モデルへの変換は別の CPU 処理として計測し、必要な場合のみ isolate 化する。
- タイムアウト、キャンセル、リトライ、認証更新、エラーマッピングの責務を API package 内に集約する。

## 認証

- `auth0_flutter` を利用する。
- Auth0 への依存は `auth` package 内へ閉じ込め、ViewModel は抽象化された Repository を利用する。
- 認証情報は各プラットフォームの安全なストレージへ保存する。
- Native と Web の認証フローおよびストレージ差異を View へ漏らさない。

## オフライン対応

- 読み取りキャッシュ
- オフライン中の更新キュー
- 再接続検知と同期再開
- 楽観的更新の採否
- 競合解決方針
- キャッシュ有効期限
- ローカル DB のスキーママイグレーション
- 機密データの暗号化とログ出力制限

オフライン対応は「画面を表示できる」だけではなく、各機能について読み取り、更新、同期、競合時の期待動作を定義してテストする。

## OTA／Code Push

- OTA は初期 PoC の必須機能とはせず、アプリの基本機能と Store 配布フローを確立した後に追加導入できるものとする。
- OTA を後付けする場合、既に配布済みのバイナリへ updater 自体を追加することはできないため、updater を組み込んだバージョンを一度 Store release する。OTA patch を受信できるのは、そのバージョン以降とする。
- OTA ベンダーの変更やセルフホスト方式への移行でも、updater／Flutter Engine などのネイティブ部分が変わる場合は Store release を必要とする。updater 自体の変更を OTA patch だけで配信しない。
- 後付けと方式変更を容易にするため、更新確認、ダウンロード、適用状態の取得をアプリの業務ロジックから分離し、特定の OTA 実装へ直接依存させない。
- OTA が無効または利用不能な場合も通常の Store 更新だけで運用できる構成を維持する。
- Flutter 向け Code Push として Shorebird の採用を第一候補とする。
- Microsoft App Center CodePush はサービス終了済みであり、採用対象としない。
- Shorebird の release／patch／track を CI/CD に組み込む。
- patch の署名、段階配信、ロールバック、監査ログを運用要件に含める。
- Code Push の確認・ダウンロードをアプリ起動完了の前提にせず、起動をブロックしない。
- patch の適用には再起動が必要であることを UX と運用で考慮する。
- Dart コードだけの変更を OTA patch の対象とする。
- 以下を含む変更は Store release とする。
  - Swift／Objective-C／Kotlin／Java の変更
  - Flutter Engine／Flutter バージョンの変更
  - ネイティブ依存を持つ plugin の追加・更新
  - 権限、entitlement、ビルド設定の変更
  - 画像、フォントなど asset の変更
- OTA によって審査済みアプリの主目的を変更しない。

## ビルド／配布基盤

- CI/CD のオーケストレーションに GitHub Actions、モバイルアプリのビルド・署名・Store連携に Fastlane を利用する。
- GitHub Actions は、トリガー、テスト、コード生成差分確認、キャッシュ、環境選択、承認、成果物保持、Fastlane lane の実行を担当する。
- Fastlane は、iOS／Androidのビルド、コード署名、build number管理、成果物生成、App Store Connect／TestFlightおよびGoogle Play Consoleへのアップロードを担当する。
- ローカルとCIで同じFastlane laneを利用し、CI専用のビルド手順を増やさない。
- flavorとFastlane lane、bundle identifier／application ID、署名設定、Store上のアプリ、配布trackの対応を一元的かつ明示的に定義する。
- `dev`、`stg`、`prod` のビルドおよび配布先を分離し、異なる環境の成果物を誤ったStoreアプリやtrackへアップロードできないよう事前検証する。
- `prod` の署名・アップロードはGitHub Environmentなどの保護された環境を経由し、必要に応じて承認、tag、保護branch等を実行条件とする。
- App Store Connect API key、Google Playのサービスアカウント、署名関連情報は `fnox` から必要なジョブにだけ注入し、最小権限とする。
- iOSジョブは必要なXcodeを持つmacOS runner、Androidジョブは固定したJDK／Flutter／Android SDK環境で実行する。
- FastlaneとRuby gemはBundlerでバージョンを固定し、Flutter、Ruby、Java等のバージョンは `mise` の定義と整合させる。
- Storeへのbinaryアップロードと、審査提出／段階配信／本番公開は別の操作として扱い、自動化範囲と承認条件を環境ごとに定義する。
- 実行したcommit、flavor、version／build number、使用した設定の識別子、成果物、配布結果を追跡可能にする。ただしシークレット値自体は記録しない。

## 強制アップデート

- Firebase Remote Config から以下を配信する。
  - `minimumSupportedVersion`
  - `recommendedVersion`
  - プラットフォーム別 Store URL
  - メンテナンス状態
  - 更新メッセージ
- アプリ内デフォルト値と最後に取得成功した値を保持し、Remote Config の一時的な取得失敗だけで起動不能にしない。
- セキュリティや API 互換性を理由とする最低バージョン制約は、バックエンドでも検証する。
- 必須更新と推奨更新を区別し、推奨更新は延期可能とする。
- Web では Store 更新ではなくデプロイ済みバージョンへの更新誘導を行う。

## iOS 依存管理

- Swift Package Manager を標準とする。
- SPM 非対応の Flutter plugin を採用する場合のみ CocoaPods の利用を個別に検討する。
- 新規 plugin の選定時に、SPM 対応、最低 iOS バージョン、Privacy Manifest、ライセンスを確認する。

## Web とプラットフォーム依存

- プラットフォーム固有機能は共通インターフェースと実装 package に分離する。
- `dart:io` と `dart:js_interop` の実装は conditional import／export で切り替える。
- `kIsWeb` による実行時分岐だけに依存せず、Web のコンパイル対象から `dart:io` を除外する。
- Native SDK の Web 実装には、実処理を模擬するスタブまたは Fake を使用する。
- Web build を CI で実行し、プラットフォーム固有 import の混入を検出する。

## 音声再生

- iOS で音声再生開始時に約 250 ms のメインスレッドブロックが観測されているため、解消または許容値まで短縮することを PoC の評価項目とする。
- 原因を利用ライブラリだけに限定せず、以下を個別に計測する。
  - Flutter から platform channel を呼び出す処理
  - `AVAudioSession` の設定・有効化
  - プレイヤー生成と破棄
  - asset／ファイル／ネットワークの読み込み
  - デコードと初回バッファ生成
  - 音声出力デバイスおよび Bluetooth の切り替え
- Flutter DevTools、Dart Timeline、Xcode Instruments の Time Profiler を用い、Dart UI isolate と iOS main thread のどちらが停止しているかを特定する。
- `play()` の直前に初期化、AudioSession 有効化、バッファ準備を集中させない。
- プレイヤーと AudioSession を可能な範囲で再利用し、音声を事前ロード／prepare する。
- `stop()` とインスタンス破棄によって準備状態が失われるライブラリでは、`pause()`／seek／player pool の利用を検討する。
- 音声再生自体を一律に background isolate へ移す方針とはしない。ネイティブ側で main thread をブロックしている場合、Dart isolate の変更だけでは解決しないためである。
- ライブラリ比較は同一音源、同一端末、release build、初回／2 回目以降、ローカル／ネットワークの条件を揃えて行う。
- バックグラウンド再生が必要な場合は、OS のメディアサービス、通知、ロック画面操作、割り込み、音声出力先変更へ対応する。

## 画像認識

本番では、外部の画像認識 SDK が提供するカメラ機能を利用する。SDK がカメラの起動、プレビュー表示、フレーム解析を行い、読み取りに成功した値をアプリが受け取って業務処理へ渡す構成を想定する。具体的な SDK／製品名は本ドキュメントに記載しない。

- 本 PoC には本番用 SDK を組み込まず、同一インターフェースを実装するスタブを使用する。
- SDK 固有の型、コールバック、例外を ViewModel や業務ロジックへ公開しない。
- 認識結果はアプリ共通のモデルへ正規化してから ViewModel／UseCase へ通知する。
- カメラの開始、停止、一時停止、再開、認識結果の購読、リソース解放を抽象インターフェースとして定義する。
- カメラ権限の未決定、許可、拒否、恒久拒否を区別し、設定画面への誘導を含む状態を ViewModel で管理する。
- 画面遷移、アプリの background／foreground、割り込み時にカメラと解析処理を適切に停止・再開する。
- 画面破棄時はカメラ、認識セッション、結果 Stream／callback を確実に解放する。
- 連続フレームで同じ値が複数回認識されることを前提に、重複排除、debounce、読み取り確定条件を業務要件として定義する。
- 複数候補を同時に認識した場合の選択、優先順位、再スキャン方法を定義する。
- SDK 側で解析可能な場合、raw camera frame を Dart 側へ継続転送しない。Flutter UI isolate の負荷、メモリコピー、GC を抑えるため、原則として認識結果だけを受け取る。
- カメラプレビュー上のガイド、認識範囲、成功・失敗表示は再利用可能な View として分離する。
- 認識結果を受け取った後の API 問い合わせや業務処理中も、追加読み取りの許可／停止状態を明示的に管理する。
- raw image は原則として保存・ログ送信しない。保存が必要な場合は目的、保存期間、暗号化、同意、削除方法を別途定義する。
- 本番実装とスタブ実装は同一インターフェースに準拠し、共通 fixture を用いた contract test を実施する。
- スタブでは、成功、認識なし、重複認識、複数候補、タイムアウト、権限拒否、カメラ利用不可、SDK エラーを再現可能にする。
- Web ではカメラ解析 SDK を使用せず、fixture を選択または順次再生できるスタブ UI を提供する。
- SDK を組み込んだ段階では、iOS／Android の実機でカメラ起動時間、読み取り時間、フレーム落ち、発熱、メモリ、background 復帰を計測する。

## テストと品質

- ViewModel、UseCase、Repository の unit test
- 主要画面と状態遷移の widget test
- API、認証、画像認識スタブの contract test
- iOS／Android 実機での integration test
- Web build と主要画面の smoke test
- オフライン、復帰、認証期限切れ、強制更新、OTA patch 適用のシナリオテスト
- Flutter DevTools と実機プロファイルによるフレーム落ち、メモリ、起動時間の継続計測

## 非目標

- 本番用画像認識 SDK の性能・精度評価
- すべての画面・業務機能の実装
- 計測根拠のない全面的な isolate 化
- Native／asset 変更を含む OTA patch
