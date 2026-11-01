# 実行環境・通信設定・配布規約

この文書はこのリポジトリの採用設定と固有の制約を定める。共通の設計方針は[設計・開発ガイド](../guidelines/README.md)、文書全体の入口は[concept.md](../concept.md)を参照する。

## 対象プラットフォーム

- iOS／Androidを本番アプリの主対象とし、機能、UI／UX、アクセシビリティ、性能、ネイティブ連携、配布および品質保証は両モバイルプラットフォームを基準に設計・実装・検証する。
- 最低対応OSはAndroid 8.0（API 26）とiOS 15.0とする。AndroidはAuth0 Flutter 3系の要件に合わせ、全Flavor共通の`minSdk`を26へ固定する。Android 7系以前は対象外とし、iOSの最低値は変更しない（[ADR 0095](../adr/0095-android-minimum-api-26-for-auth0-v3.md)）。
- Webは開発補助プラットフォームとする。ネイティブ連携を伴わないUI、状態遷移、Dartロジック、ポータビリティおよびスタブ実装を容易に確認するために利用する。macOS／Windows／Linux向けアプリは対象に含めない。
- 開発補助プラットフォームはモバイルとの完全な機能同等性や専用UXを目標とせず、動作確認に必要な最低限を超える固有実装・性能最適化・配布対応を行わない。
- カメラ、画像認識、音声、Haptic Feedback、secure storage、background処理等のネイティブ固有機能と最終的な品質保証は、iOS／Android実機のintegration testおよびprofile計測で行う。

## 開発ホストOS

- macOSを主要な開発環境とするが、Linuxも正式な開発環境として扱い、Flutter／Dart実装、コード生成、format、analyze、unit／widget test、Web実行、Android開発を支障なく行える状態を維持する。Windowsも将来の開発環境追加を想定し、特定OSへ不要に固定した構成を採用しない。
- iOSのbuild、署名、Simulator／実機test、App StoreへのuploadはXcodeを必要とするためmacOSで実行する。Linux／Windowsの開発者はiOS以外の共通実装とtestをローカルで完結でき、iOS固有部分はmacOSのCIまたは開発環境で検証できる責任分界とする。
- 開発者向け操作はOSにかかわらず`mise` taskを共通の入口とし、同じtask名、引数、flavor指定で実行できるようにする。OS固有処理が必要な場合はtask内部で吸収し、利用者へ異なる手順を要求しない。
- `sh`、`bash`、`open`、`osascript`、`sed`等の特定OS／shell固有コマンドへ共通taskを依存させない。複数OSで必要な非自明な処理はDart製toolingを優先し、OS固有実装が避けられない場合だけ小さなadapterへ分離する。
- source codeと設定ではOS固有の絶対path、path separator、shell展開、command quotingへ依存せず、Dart／Flutterのpath APIとリポジトリ相対pathを使用する。ファイル名の大文字／小文字、改行コード、実行権限の差もCIで問題化しない構成とする。
- Flutter、Dart、Java、Ruby、lefthook、fnox等の必要toolとversionは`mise`を中心に再現可能にする。Gitで履歴と差分を管理する。ホストOSごとに導入方法や未対応toolが異なる場合も、代替手段と制約を開発手順へ明記する。
- format、analyze、unit／widget test、コード生成差分、主要なtooling taskは少なくともmacOSとLinuxで継続的に検証する。Windowsを正式導入する時点で同じquality gateをWindows CIへ追加する。
- native SDKやpluginを選定・更新する際は、対象アプリplatformだけでなく開発ホストOS上でのdependency解決、コード生成、testへの影響も確認し、iOS SDKが利用できないLinux／Windowsではstubによって共通開発を阻害しないようにする。

## Flavor／環境管理

- Flutter の flavor を利用し、最低限 `dev`、`stg`、`prod` を提供する。
- 環境は将来の追加・削除を前提とし、環境名をアプリコードや CI/CD の条件分岐へ散在させない。環境定義と Store 配布先の対応を一元管理する。
- iOS は Scheme／Build Configuration、Android は product flavor を環境定義と対応させる。
- HTTPS の認証callbackを使う iOS ビルドでは、選択した `fnox` profile の `AUTH0_DOMAIN` を Runner の Associated Domains entitlement に反映する。Apple Team と Auth0 側のアプリ設定も一致させる。
- 開発版iOSの署名Team IDは`dev`の`fnox` profileの`APPLE_TEAM_ID`からXcodeへ渡し、ビルド前に検証する。
- 各環境で、bundle identifier／application ID、表示名、アイコン、API endpoint、認証設定、認証callback URL、ログ・監視設定を分離できる構成とする。
- 同一端末へ複数環境をインストールできるよう、少なくとも非本番環境と本番環境の application ID を分ける。
- アプリ識別子はAndroid／iOSともに`com.h4cca.camel`を本番、`.dev`を開発、`.stg`をステージングへ割り当てる。`com.h4cca.camel.local`はローカル開発用として予約し、現段階では`local` flavorを追加しない。表示名は本番を`Camel`、開発を`Camel Dev`、ステージングを`Camel Staging`とする。
- ビルド時に対象 flavor を必須指定し、指定漏れによって誤った環境へ接続しないようにする。
- `prod` の値を暗黙のデフォルトとして扱わず、環境と配布先の組み合わせをビルド前に検証する。

## 環境依存値／シークレット管理

- 開発ツール、Flutter、Rubyなどのバージョンと共通タスクの入口を `mise` で管理する。
- 環境依存値とシークレットは `mise` と `fnox` を組み合わせて管理し、`dev`、`stg`、`prod` に対応する profile／設定を明示する。
- シークレットの実体、平文の `.env`、署名鍵、Store API key、サービスアカウント鍵をリポジトリへコミットしない。
- ローカル開発と GitHub Actions の双方で、同じ名前と解決規則を用いて必要な値を実行時またはビルド時に注入する。
- ネイティブアプリの flavor 名は Flutter の `appFlavor` で取得し、Android product flavor／iOS Scheme はネイティブのビルド構成とアイコンの選択に使う。アプリ識別子、表示名、API／認証設定は、`mise` task が選択した `fnox` profile の環境変数で管理する。ビルド入口は profile と必須値を検証し、Dart 側の設定値を `envied` でコード生成して難読化する。生成値の再利用による profile 混在を防ぎ、生成ソースをリポジトリへコミットしない。設定取得だけの MethodChannel や中間 `.env` ファイルを設けない。
- 値の必須チェックをビルド開始前に行い、不足、空文字、対象環境との不一致がある場合はfail-fastする。
- debug実行ではAPI通信やSDK挙動の確認を優先し、Talkerのconsole／in-memory historyへ認証header、token、request／response payload等のシークレットが出ることを許容する。debug logは機密な開発データとして扱い、共有、export、問い合わせ添付、外部サービスへの送信を行わない。
- CIのdebug testはstub／fixtureと非機密のtest dataを使用し、実際のtokenや機密payloadをTalkerへ流すcredential付きシナリオを通常のCIで実行しない。CI出力、test成果物、profile／release log、Crashlytics等の外部telemetry、ビルド成果物へシークレットを出力しない。必要な一時ファイルはジョブ終了時に破棄する。
- `envied` の難読化は配布物からの単純な文字列抽出を妨げるが、復元用の情報もアプリに含まれる。モバイルアプリへ埋め込まれた値は利用者が解析できるため、クライアントシークレットとして扱わない。秘匿が必要な資格情報や認可判断はバックエンド側へ保持する。
- シークレットの保管先、アクセス権、ローテーション、失効手順、緊急時対応の詳細は別途定義する。

## 通信とパース処理

論理IDの発行、共通通信の要求集約、結果不明時の扱いは[API設計](../guidelines/api-design.md)に従う。このアプリは論理リクエストIDにUUIDv7を使用し、更新APIのIdempotency-Keyに渡す。具体的な受付保証は[バックエンド契約](backend.md#バックエンドとdb契約)に定める。

- HTTP 通信は非同期 I/O として実行し、通信処理自体を一律に background isolate へ移さない。
- Dio の `FusedTransformer` を利用し、大規模 JSON の UTF-8／JSON デコードを background isolate へ移す。
- isolate へ切り替えるレスポンスサイズの閾値は設定可能にし、初期値は Dio 標準の 50 KiB とする。
- isolate閾値を変更する場合は、機能要件と実機検証計画を別途定義し、恒常的なアプリ内計測器は追加しない。
- タイムアウト、キャンセル、リトライ、認証更新、transport error正規化の責務を`lib/infrastructure/api/runtime`へ集約する。HTTP status／response bodyを業務errorへ変換する責務はinfrastructure adapterへ残し、OpenAPI再生成対象の`api_client`へ手書き処理を置かない。独立した再利用先が生じるまでは、アプリ専用通信基盤をpackageへ分割しない。
- バックエンドの401は共通API clientで検出する。Auth0 SDKからAPI用access tokenを取得する際はSDKの期限前更新を利用し、それでも401になった場合はSDKに強制更新を1回要求する。バックエンドのauthorizerは業務handlerより前に401を返す契約のため、更新に成功した要求だけ同じ認証世代で1回再送できる。再送後も401、または更新不能と確定した場合だけAppの認証ownerへ通知して現在のSessionを終了する。更新時の一時的な通信失敗ではsessionを維持する。旧認証世代の遅延401は新しいsessionへ作用させない。403はsessionを終了せず、各adapterが権限不足として扱う。API clientの結線は共通composition providerに集め、各Repository／業務Serviceへ認証終了処理を重複実装しない。
- モバイルの更新系APIでは業務エラーを各呼び出し側が扱う。UUIDv7のIdempotency-Keyを持つPOST／PUT／PATCH／DELETEの通信エラーは通信層で100msから倍増する指数バックオフを最大5回行う（初回を含め最大6送信）。同じキー・対象・本文を維持する。接続エラーと接続／送信／受信タイムアウトだけを対象にし、HTTP応答・業務エラー、キャンセル、証明書・デコードエラーは再送しない。キャンセル・Sessionの認証世代変更で待機後の再送を中止する。読取APIへこの更新用の自動再送を適用しない。ViewやViewModelからDio固有設定を渡さない。詳細はADR 0073に従う。
- retry policy は少なくともリトライなし、一時的な通信／サーバー障害、受付済み処理中、楽観ロック競合などを区別し、対象となるエラー種別、最大試行回数、backoff、timeout、キャンセル条件を定義できるものとする。更新APIの通信再送は100・200・400・800・1600msを使い、今回jitterは追加しない。楽観ロック競合は最新状態を確認して再評価し、古い更新を無条件に自動再送しない。
- 楽観ロックの競合など業務上再試行が必要な処理は専用 policy を選択し、最新状態を確認して操作を再評価する。更新処理そのものを再送する場合は、operation ID／idempotency key とサーバー側の保証によって二重更新を防止できることを前提とする。
- 現行要件ではoffline queueを設けない。オンライン要求内の有限回の通信再送と、失敗確定後の利用者による明示的な再試行を区別し、後者も同じ論理操作のキー・対象・本文を使う。通信再送の上限後に自動再送loopや別の待ち行列を開始しない。


## エラー処理と観測性

このアプリのdebugローカル診断で認証情報・payloadを記録する規定は、共通ガイドのsecretをログへ出さない方針に対する既存の例外である。[ADR 0006](../adr/0006-local-debug-secret-logging.md)に従い、consoleと上限付きメモリに限定する。export、共有、外部送信は禁止し、profile／releaseのtelemetryには適用しない。

- App scope／Session scopeの構築に必要な環境設定、認証状態、ユーザー情報、メニュー／route graph、必須SDK、必須DB等を確定できない場合は先へ進めず、Splash／Session loading上で再試行可能なエラー画面を表示する。
- 通常の取得・送信失敗はRepository契約の型付きエラーとしてScreen／ViewModel／責務別Storeで扱い、画面に失敗と明示的な再試行を提示する。未知の例外をcatch-allで通常の通信失敗へ変換しない。予期せぬ例外は上位のエラー報告と継続不能時のfallback境界へ渡す。Flutterのbuild error表示は非同期通信失敗を捕捉しないため、Future／callbackのエラー経路を別に維持する。
- Analytics、Crash Reportingの送信、Haptic Feedback、推奨更新情報、補助的な監視設定等の縮退可能な依存は、初期化に失敗しても該当機能を無効化してアプリ起動を継続する。
- Native releaseのクラッシュ／非fatal例外／ANRの一次解析基盤としてFirebase Crashlyticsを採用する。AndroidはGoogle Play ConsoleのAndroid Vitals、iOSはApp Store Connect／Xcodeのクラッシュ・ハング情報を併用し、SDK初期化前やplatform固有の問題を補完する。
- `FlutterError.onError` と `PlatformDispatcher.instance.onError` をbootstrapで設定し、Flutter framework内の未処理例外と非同期の未処理例外を自動収集する。開発中の例外表示を失わず、debugではconsole、releaseではCrashlyticsへ適切に転送する。
- アプリ固有のlogger／telemetry interfaceを定義し、debug consoleとCrashlyticsの実装を差し替え可能にする。ViewModel、Repository、routingから特定ベンダーのSDKを直接呼び出さない。
- 開発中の診断ログ基盤にはTalkerを採用し、`kDebugMode`のときだけ初期化する。追加の診断flagは設けず、profile／releaseではTalker連携をtree shakingの対象とする。`lib`から参照するpackageはlintと依存解決の整合性のため通常の`dependencies`に置くが、native pluginを持たないpure Dartのcore packageだけを使用し、releaseへ不要なnative codeやassetを混入させない。debugではconsoleと上限付きin-memory historyを有効にする。
- Talker導入後に一度だけrelease buildのsize analysisと成果物を確認し、Talkerの到達可能codeやnative pluginが含まれないことを検証する。仕組みを確認した後はpackage構成や初期化条件を変更しない限り、毎回のCI gateにはしない。
- Store／Repositoryが契約どおり動作することはunit test／contract testで担保し、debug logをその代替にしない。全methodの引数と戻り値を一律にtraceするproxyや独自AOP generatorは設けない。実行時にしか得られない外部I/Oの成否、timeout、retry、cancel、非同期状態遷移は、Dio diagnosticsと型付き境界eventで要約して記録する。詳細payloadの診断が必要な場合も対象境界へ一時的かつ明示的に追加し、機密情報と巨大値を既定で出力しない。
- RiverpodはTalkerの`ProviderObserver`連携によりproviderの生成、更新、破棄、失敗とstate／errorの実値をdebugで自動記録する。既定では全providerを対象とし、実測でログ量または性能上の問題が確認された高頻度providerだけを例外的にfilterする。
- Routerは`NavigatorObserver`でpush／popを自動記録する。ログ対象は固定のroute ID／screen IDに限定し、route arguments、location、path parameter、query parameterを記録しない。
- debugのDioには`talker_dio_logger`を接続し、request／response／error、method、実URL、path、query、headers、body、redirect、status、所要時間を自動記録する。認証headerを含めマスクせず、ローカルでAPI挙動を再現・確認できる情報を優先する。
- 更新の送信開始／成功／失敗、認証遷移、動的route設定のvalidation等、業務上意味のある境界イベントだけはアプリ側で明示的に記録する。個々のViewに`print`やlogger呼び出しを散在させない。
- `print`／`debugPrint`の直接利用とlogging層以外からのTalker直接参照を禁止し、既存lintで検出できない規則はcustom lintまたはreview skillで補完する。
- 明示ログのevent名は`領域.対象.結果`を基本とする固定の技術識別子とし、operation IDと安定したworkflow IDを相関付ける。同時に1つのFlowを識別するためのinstance IDは、ログcontextやrelease telemetryにも設けない。文字列を各Viewへ散在させず、logging層の型または共通catalogで管理する。
- アプリが生成するbackground isolateは共通runner経由で起動し、operation名を付けて例外を親isolateのloggerへ転送してからrethrowする。SDKやpackageが内部生成するisolateはFuture／callbackへ返るerrorを各adapter境界で記録し、長寿命isolateを直接生成する場合はerror portも接続する。
- debugでは利用SDKが提供するnative loggingを有効にし、iOSはXcode Console／Console.app、AndroidはLogcatで確認可能にする。SDKがlog callbackを提供する場合はTalkerへ中継し、アプリ独自のSwift／Kotlin処理は共通MethodChannel／EventChannel adapterからlevel、category、messageを送る。OSや第三者SDKのnative log全体を無理に横取りせず、callbackを提供しないものはplatform consoleを一次情報とする。
- crash reportには、flavor、アプリversion／build number、Flutter version、OTA release／patch、route ID、screen ID、route config version、workflow ID、operation ID、error分類等の非機密contextをcustom key／breadcrumbとして付与する。
- debugのTalkerログは認証情報、API payload、画像認識値等を含み得る機密な開発データとして扱い、consoleとin-memory historyに限定する。ファイルexport、問い合わせ添付、外部ログサービスへ自動転送しない。CIではTalker自体を別flagで切り替えず、機密データを使用しないtest構成によってCI logへの流出を防ぐ。
- releaseのCrashlytics／platform telemetryにはtoken、認証情報、個人情報、画像認識値、raw image、API payload、任意のpath／query parameterを送らない。自動収集する例外messageやDio errorにもこれらが含まれ得るため、release adapterで送信対象のerror型、reason、custom keyを安全な値へ正規化する。識別子を付与する場合も個人を特定しない安定した技術識別子に限定する。
- releaseではすべてのdebug logを外部送信せず、重要な状態遷移、warning、error、crash解析に必要な直近breadcrumbだけを保持する。ログ量、重複、samplingを制御し、ログ送信失敗によって業務処理を失敗させない。
- CrashlyticsはflavorごとのFirebase project／設定ファイルを用意した時点で`AppLogger`のrelease adapterとして接続し、`FlutterError.onError`をfatal、`PlatformDispatcher.instance.onError`をfatal、捕捉済みの回復可能な例外をnon-fatalとして記録する。同一例外の重複送信を避け、初期化失敗時はNo-opへ縮退する。
- Firebase Analyticsによる自動breadcrumbは利用目的、収集データ、同意要件を確認してから追加し、Crashlytics導入の必須条件とはしない。初期実装ではアプリ固有loggerから必要最小限のbreadcrumbを明示的に記録する。
- CI／FastlaneでiOSのdSYMと、難読化／`--split-debug-info`を使用する場合のFlutter／Android debug symbolを対応するreleaseへアップロードし、各flavorのrelease buildでtest crashがsymbolicateされることを確認する。
- Datadogは本稼働アプリでの採用候補とするが、本PoCにはSDK、adapter、RUM、ログ送信、分散traceを導入しない。本PoCの観測性はCrashlyticsとplatform標準情報に限定する。
- WebはCrashlyticsの対象とせず、debug consoleとテスト結果による確認に限定する。

## 認証

- `auth0_flutter` を利用する。
- Auth0 への依存は `infrastructure/auth` の adapter に閉じ込め、ViewModel は `AuthenticationService` を利用する。認証操作と API 用のトークン取得を重複した契約へ分割しない。
- 認証情報の保存・必要時の更新は Auth0 SDK に任せる。アプリの state にトークンを保持せず、API リクエストごとに SDK から取得する。
- Native と Web の認証フローおよびストレージ差異を View へ漏らさない。

## ローカルデータ管理

- 業務画面の入力途中データは原則としてメモリ上のScreen／Business flow scopeにだけ保持し、画面またはflow終了時に破棄する。明示的な一時保存要件が追加された機能だけを例外とする。
- 画像認識結果は検出時点で業務処理へ渡し、結果そのものやraw image／camera frameは永続化しない。
- APIから取得した読み取りデータは、必要な最小scopeのViewModel／Storeだけに保持し、Repositoryへcacheせず、端末へ永続化しない。
- アプリ終了後の復元やオフライン表示が必要になった場合は、保存対象、TTL、容量、ユーザー分離、更新検知、整合性、削除条件、migrationを要件として定義してからStorageを導入する。

## オフライン対応

- 読み取りデータはメモリキャッシュに限定し、アプリ再起動後のオフライン表示は初期要件に含めない。
- 更新操作はオンライン実行だけを提供する。通信層によるADR 0073の有限回の自動再送後も失敗した場合、端末へ自動保存せず、接続復旧を契機とした自動再送も行わない。ViewModelはDraftを保持したまま型付きエラーを表示し、利用者の明示操作で再試行する。結果不明の操作はADR 0088・0089に従いキー・snapshotを保持し、新しい操作への置換を防ぐ。
- 同一操作を再試行する場合は同じoperation ID／idempotency keyを再利用し、二重更新をserver側でも防止する。
- server側の対象データが更新された場合はversion／ETag等で競合を検出し、自動的なlast-write-winsで上書きしない。最新データを取得した上で利用者が内容を再確認して再実行する。
- 永続的な読み取りcacheまたはオフライン更新が要件化された場合は、別のArchitecture Decisionとして再検討する。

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
- 現在の最低対応バージョンはiOS 15.0とする。採用中のAuth0／Firebase SPM productが要求する最低値を下回らないよう、Xcode project、全Flavorのbuild configuration、Flutter xcconfigを一致させる。
- SPM 非対応の Flutter plugin を採用する場合のみ CocoaPods の利用を個別に検討する。
- 新規 plugin の選定時に、SPM 対応、最低 iOS バージョン、Privacy Manifest、ライセンスを確認する。

## 依存関係管理／Architecture Decision

- Dependabotを依存更新botとし、毎週月曜日に既存のPub workspace、独立したAnalyzer Plugin、Bun project、Android Gradleの更新を検出する（ADR 0087）。設定は`.github/dependabot.yml`で管理し、更新PRはrepositoryのdefault branchへ向ける。
- GitHub Actions、Bundler、SwiftPMは、botが更新できる管理対象manifestの導入時に検出対象へ追加する。`mise`管理のtoolchainとXcode／Flutter生成物だけで管理されるSwiftPM依存は現状のDependabot設定の対象外とし、`mise`経由の更新とplatform検証を継続する。設定のdefault branch反映、GitHub側の実行結果とsecurity updates設定の確認をもって稼働確認とする。
- dependencyのmajor updateは自動mergeせず、migration note、最低OS、SPM、Privacy Manifest、権限、ライセンス、native binary／asset、release sizeへの影響を確認する。
- Flutter、Riverpod、go_router、Drift、認証、画像認識、audio、OTA等の基盤dependencyを更新した場合は、関連するarchitecture contract test、Web build、対象native buildを実行する。
- Semgrepは`mise`でversionを固定し、Dart AST／patternで判定できる単純なarchitecture違反をrule test付きで検査する。所有scope、同じ意味のstateの二重保持、Storeへのaction配置の妥当性等の意味判断はSemgrepへ委ねず、architecture testとreviewで補完する。
- Riverpod本体、`flutter_riverpod`、`riverpod_annotation`、`riverpod_generator`、`riverpod_lint`等、互換versionを揃える必要があるpackage群は個別更新せず、一組としてdependency解決とcode generationを検証する。
- dynamic routing、Provider lifecycle、debugでのsecret logging、SwiftPM only、OTA後付け等、一般的なdefaultから外れる重要判断は小さなArchitecture Decision Record（ADR）へ残す。
- ADRには背景、採用案、却下案、影響、検証方法、再評価条件を記載する。`docs/concept.md`は現在の全体方針、ADRは判断理由と変更履歴を担い、内容が変わった場合は双方を同じ変更で更新する。

## 開発補助プラットフォームとプラットフォーム依存

- Webはモバイル開発の補助環境とし、ネイティブ連携を伴わない範囲の画面確認、状態遷移、スタブによる業務フロー確認を主目的とする。desktop向けアプリのbuildや固有実装は維持しない。
- プラットフォーム固有機能は共通インターフェースと実装 package に分離する。
- `dart:io` と `dart:js_interop` の実装は conditional import／export で切り替える。
- `kIsWeb` による実行時分岐だけに依存せず、Web のコンパイル対象から `dart:io` を除外する。
- Native SDK の Web 実装には、実処理を模擬するスタブまたは Fake を使用する。
- カメラ、画像認識、音声、Haptic Feedback、secure storageやbackground処理等は、Webでモバイル相当の実装を作り込まず、no-op、stub、in-memory実装のいずれかでinterfaceと画面フローを確認可能にする。
- Web専用のoffline対応、browser storage、route復元、Deep Link、SEO、PWA、push通知、詳細なbrowser互換性対応は初期要件に含めない。
- browser reload／Back等は基本的なsmoke testに留め、モバイルと同等の画面・scope復元を保証しない。
- Web build を CI で実行し、プラットフォーム固有 import の混入を検出する。

## 音声再生

- 主用途は画像認識の読み取り確定時に鳴らす短い検出音とする。画像認識SDKが低遅延のsound／vibration feedbackを提供する場合はSDK adapterからその機能を優先して使用し、アプリ側プレイヤーとの二重再生を避ける。
- SDK非依存の検出音、スタブ、および低遅延比較検証には`flutter_soloud`を使用する。app scopeで一度初期化し、短い検出音は標準のwaveform APIで事前生成して再利用する。読み取りのたびにengine、player、音源を生成・破棄しない。
- AudioSessionは`audio_session`を介してapp scopeの単一policyとして管理する。画像認識SDKと音声engineの双方が設定を上書きし得るため、全native plugin初期化後に用途、silent mode、他音声とのmix／duck、割り込み復帰方針を適用し、featureから直接再設定しない。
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

## 振動／Haptic Feedback

- 初期実装は外部pluginを追加せず、Flutter SDKの `HapticFeedback` を使用する。selection、light／medium／heavy impact、success、warning、error等の意味ベースで利用し、任意の振動時間や波形をfeatureへ直接指定させない。
- UI層に `HapticFeedbackService` 等の抽象interfaceと意味を表すenumを定義し、Flutter SDKへの依存を実装側へ閉じ込める。ViewModelはplatform APIを直接呼ばず、必要な場合は型付き`UiEffect`として触覚フィードバックの意図をViewへ通知する。
- design systemのButtonや選択UIは共通の触覚token／policyを使用し、画像認識では認識途中のframeごとではなく、重複排除後に読み取りが確定した時点でsuccess／warning／errorを通知する。
- 短時間に同じ通知が連続しないようdebounce／rate limitを設け、音声再生や画面遷移と同時に発火する場合も不要な多重呼び出しを避ける。background中や画面破棄後には実行しない。
- Haptic Feedbackは補助的な表現とし、成功、警告、エラーを振動だけで伝えず、視覚表示および必要に応じて音声と組み合わせる。端末非対応、OS設定、platform差異、呼び出し失敗によって業務処理を失敗させない。
- Webではno-op実装を使用し、Nativeと同じinterfaceを維持する。unit／widget testではfakeを注入して意味と呼び出し回数を検証し、実際の振動有無と体感はiOS／Android実機で確認する。
- 精密なduration、amplitude、反復pattern、platform間で近似した複合patternが要件化した場合に限り、SPM対応、Android権限、最低OS、Web対応、保守状況を確認して `haptic_feedback` または `vibration` の採用を再評価する。
- 画像認識、音声再生、Haptic Feedbackを同時に使用する実機シナリオで、Flutter UI isolateとiOS main threadのframe drop／freezeを計測する。

## 画像認識

本番では、外部の画像認識 SDK が提供するカメラ機能を利用する。SDK がカメラの起動、プレビュー表示、フレーム解析を行い、読み取りに成功した値をアプリが受け取って業務処理へ渡す構成を想定する。具体的な SDK／製品名は本ドキュメントに記載しない。

- 本 PoC には本番用 SDK を組み込まず、同一インターフェースを実装するスタブを使用する。
- SDK 固有の型、コールバック、例外を ViewModel や業務ロジックへ公開しない。
- 認識結果はアプリ共通のモデルへ正規化してから所有する責務別Store／Screen ViewModelへ通知する。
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
