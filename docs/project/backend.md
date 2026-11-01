# プロダクト・バックエンド仕様

この文書はこのリポジトリの採用設定と固有の制約を定める。共通の設計方針は[設計・開発ガイド](../guidelines/README.md)、文書全体の入口は[concept.md](../concept.md)を参照する。

業務要件とデータ構造はこの文書および参照先で管理し、共通ガイドの前提には含めない。

## 目的

中〜大規模の Flutter 業務アプリを想定し、保守性、テスト容易性、オフライン動作、パフォーマンス、ネイティブ SDK 連携を検証する。

本アプリは、実案件へ転用可能なアーキテクチャと開発手法の検証を目的とする。本番で利用予定の画像認識 SDK は組み込まず、同一インターフェースを実装するスタブへ置き換える。

## バックエンドとDB契約

- CSVのR2アップロード・Queue処理・受付所有tokenの復旧・全ファイルatomic保存はADR 0077に従う。UTF-8／Shift_JIS、2MiB、200レコードの上限を明示する。物流画面・列割当・印刷の外部連携はADR 0079、業務別の分離と段階別遷移はADR 0081、画面独立性と状態所有はADR 0089に従う。業務入力・取得・更新は各画面のScreen ViewModel／Storeへ置き、独立したロード・保持や継続操作が必要な場合だけ責務別Storeを設ける。

- 物流実行では伝票明細単位の作業指示と順序付き工程、部分実績、在庫引当、在庫キー単位の棚卸を独立した記録として保存する。在庫残高には非負の整数数量と引当数量を持ち、引当数量は残高を超えない。実績・異動・条件付き在庫加減算・確定応答を一つのatomic保存境界で確定し、0行更新を成功扱いしない。棚卸の未計数と明示的ゼロを区別し、承認と差分計上を一括保存する。重量換算・新たなCASCADEは導入しない。詳細はADR 0078に従う。
- 新しい業務テーブルはすべて`id`をINTEGER PRIMARY KEY AUTOINCREMENTの主キーとして持つ。IDはDB登録時に採番し、削除済み番号を再利用しない。外部キーもINTEGERとし、ドメインと新APIのIDはJavaScriptの安全整数範囲のnumberで扱う。新規記録のドメイン案はIDを持たず、repositoryで保存後に採番結果を取得する。IDの一意性はテナントのDB内に限定され、操作ID・冪等性キーのUUIDv7とは分ける。関連テーブルも同じ方針とし、属性は個別要件に応じて後から定義する。合意済みの初期モデルは`m_orgs`、`m_org_offices`、`m_users`、`m_user_org_relations`、`m_code_types`、`m_codes`、`m_quantity_units`、`m_items`、`m_item_packages`、`m_item_variants`、`m_item_categories`、`m_locations`、`m_location_groups`、`m_stock_statuses`、`m_logistics_stock_types`、`t_lots`、`t_transactions`、`t_vouchers`、`t_voucher_details`、`t_stock_movements`、`t_stock_movement_details`、`t_stock_balances`とする。商品は`m_items` → `m_item_packages` → `m_item_variants`の階層とし、バリエーションは必須の`item_package_id`で荷姿へ所属する。variantにはコードを設けず、産地origin・規格specificationをNULL可の文字列で直接保持する。産地・規格の専用マスタへは正規化せず、商品マスタの詳細設計はいったん区切る。新モデルの在庫・伝票明細の商品識別はvariant単位とする方針だが、参照列の追加は関連属性の設計時に行う。荷姿変換では変換元・先のvariantの対応を定義する。ロットは`t_lots`に定義し、現段階ではid、NULL可のname、必須のcreated_at・updated_atを持つ。商品のどの階層に属するか、ロット番号・期限等の属性、在庫や伝票との参照は後続設計で決める。物理的なゾーンは`m_locations`の親子階層で表現する。旧テーブル群は最終的にすべて削除し、必要な役割を新モデル側で再定義する。新APIの実装を待たず、旧業務APIと旧テーブルをまとめて廃止する。認証・セッション設定・操作記録の基盤は保持し、廃止時の空メニューをADR 0079の6業務・在庫・取り込みの8メニューと登録済み物流ルートで置き換えた。詳細はADR 0070に従う。詳細はADR 0068に従う。
- 物理削除時のCASCADEはm_items → m_item_packages → m_item_variantsと、t_transactions → t_vouchers → t_voucher_detailsの親子関係に限定する。マスタのdeleted_at更新による論理削除はCASCADEを発動しない。在庫・伝票明細などからvariantへの参照はNO ACTIONを維持し、参照が残る商品の物理削除は拒否する。詳細はADR 0071に従う。
- 伝票CSVの登録はPOST /v1/voucher-imports/{voucherType}/jobs、照会はGET /v1/voucher-import-jobs/{jobId}。CSV設定IDを選び、伝票種類はファイル全体のパス・ジョブ属性として持つ。CSV列に種類を持たせず、列の値で種類を判定しない。R2キーはテナント・設定の組織／事業所・種類を含むサーバー発行パスとし、処理時にジョブの期待キーと照合する。設定はs_csv_import_settings（組織必須・事業所任意）、s_csv_import_mappings（設定ごとの伝票種類）、s_csv_import_mapping_columns（1始まりの列番号と許可項目）の3段階。設定を受付時にsnapshot保存し、後の設定編集で待機中のファイルの解釈が変わらない。組織共通／事業所専用は明示的に設定IDを選び、優先順位・自動継承はまだ設けない。詳細はADR 0075に従う。
- CSV設定の登録・一覧・詳細・全置換は/v1/csv-import-settingsで公開する。編集はexpectedVersion一致を要求し、設定本体・種類マッピング・列・確定応答を同じD1 batchで保存する。所属は編集せず、版競合は409。更新操作の所有キーと有効な受付記録で子更新を制限する。障害時は自分の未確定受付だけを解放し、確定済み応答は保持して同じキーの再送で返す。組織共通と指定事業所の一覧は候補として返し、自動継承は行わない。詳細はADR 0076に従う。
- 設定はs_orgs（org_id）、s_org_offices（org_office_id）、s_users（user_id）に分け、対応するマスタへの必須FK、auto-incrementのid、必須TEXTのcode・value、created_at・updated_atを持つ。日時はm_・t_と同じDB自動設定を使う。valueは現段階の保持型を文字列とし、設定コードの一意性、型付け、継承・優先順位、API操作は後続設計で決める。詳細はADR 0070に従う。
- 組織m_orgs・事業所m_org_offices・コード区分m_code_types・コードm_codesに必須のcodeとnameを持たせる。コード区分はNULL可のparent_code_type_idで同テーブルの親を参照し、ルートはNULLとする。コードの一意性範囲、空文字・桁数、階層の循環防止や削除波及は後続設計で決める。詳細はADR 0068に従う。
- 新伝票t_vouchersは取引FK・伝票種別を必須、出荷予定日・入荷予定日・作業予定日・納品元／納品先／最終納品先の事業所FK・備考をNULL可で持つ。伝票番号は取引t_transactionsの必須TEXT列voucher_numberで保持し、伝票には持たせない。採番方法・一意性範囲・形式は後続設計で決める。状態は必要になった時点で追加し、現段階では定義しない。予定日は時刻・タイムゾーンのないYYYY-MM-DDの日付文字列とし、日時のDateとは区別する。名称・住所の振り下ろしは行わない。伝票種別の値と種別ごとの必須条件は後続設計で決める。詳細はADR 0068に従う。
- 物流在庫区分は在庫状態とは独立した専用マスタm_logistics_stock_typesで管理する。id・必須かつ一意のcode・必須name・共通マスタ日時を持ち、TC1・TC2・DCを表す。伝票明細は伝票FK・商品variant FK・荷姿数量・バラ数量・入数・取引行番号・物流在庫区分FKを必須、単位重量をNULL可のNUMERICで持つ。数量は整数で荷姿数量・バラ数量は0以上、入数・取引行番号は1以上とする。単位重量の単位・精度は後続設計で決め、重量換算は行わない。詳細はADR 0068に従う。
- 新モデルの在庫キーは荷主（m_orgs）、商品variant、ロケーション、ロット、在庫状態（専用m_stock_statuses）の5項目とする。t_stock_balancesの各参照はNOT NULLで、5項目の組み合わせを一意にする。ロケーションとロットのnameはNULL可だが、名前がない場合もレコードと必須参照を持つ。無名レコードの作成・共有範囲やロットの所属、状態の具体値は後続設計で決める。数量と異動明細への残高参照はADR 0078に従う。詳細はADR 0068に従う。
- バックエンドのドメイン日時はJavaScript標準のDateで扱い、日時操作はdate-fnsを使う。ライブラリ固有の日時型をモデルへ持ち込まず、DBの整数ミリ秒とはrepository境界で変換する。Dateのmutableな性質に対しては受渡し時のコピーと非破壊的な操作で対応する。詳細はADR 0069に従う。
- `m_`系の全テーブルにはcreated_at・updated_atをNOT NULL、deleted_atをNULL可で持たせる。保存形式はINTEGERのUTC Unix epochミリ秒とし、deleted_atがNULLなら未削除、値があれば論理削除済みを表す。作成時にはDBのDEFAULTでcreated_at・updated_atを自動設定し、更新時にはtriggerでupdated_atだけを自動設定する。created_atは更新しない。参照履歴を残し、削除済みマスタの新規利用・復元・親子への削除波及は操作ごとに後続設計で決める。API・ドメインへの日時属性の公開は別途定義する。詳細はADR 0068に従う。
- 商品m_itemsには必須のcodeとitem_category_idを持たせ、item_category_idはm_item_categories.idを参照する。商品コードはテナントDB内で一意とし、論理削除後も再利用しない。variantにはコードを設けない。詳細はADR 0068に従う。
- 数量単位は専用マスタm_quantity_units（id、code、name、共通日時）で管理し、codeはテナントDB内で論理削除後も一意とする。荷姿はpackage_unit_id（荷姿単位）、package_quantity（1荷姿の内容数量、整数のみ）、content_unit_id（内容数量単位）を必須で持つ。2つの単位は同じ単位マスタを参照する。定貫・不定貫はm_items.weight_typeのfixed／variableで区別する。不定貫品の重量はマスタへ保存せず、規定重量は規格で表す。重量換算を行わず、荷姿数量を使った重量の自動算出も行わない。数量の正負・ゼロの許可は後続設計で決める。規格はvariantのspecificationへ文字列で保持する。詳細はADR 0068に従う。
- 荷姿の識別コードはm_item_packagesへjan_code・itf_code・gtinの3列で直接保持する。すべてNULL可のTEXTで、先頭ゼロを保持する。各列の自動導出・同期は行わず、桁数・チェックデジット・列間整合性・一意性・スキャン解決の規則は後続設計で決める。詳細はADR 0068に従う。
- 商品ドメインはItem・ItemPackage・ItemVariantの3集約とする。商品を単独登録し、既存商品へ荷姿、既存荷姿へvariantを追加する。属性更新は集約ごとに行い、荷姿・variantの所属変更は原則禁止する。使用済みvariantの産地・規格・荷姿等の意味変更は新規variantで表し、既存variantは利用停止とする。名称の誤字修正は同じIDで更新する。複数集約にまたがる業務判断はドメインサービス、取得・保存・一括確定はapplication／repositoryが担当する。利用停止と論理削除の同一視、例外条件、具体的な属性・サービス入出力・APIは後続設計で決める。詳細はADR 0069に従う。
- `t_`系の全テーブルには`created_at`・`updated_at`をNOT NULLで持たせる。保存形式はINTEGERのUTC Unix epochミリ秒とし、DBのDEFAULTで作成時に両方を自動設定し、更新triggerはupdated_atだけを更新する。APIへの公開は操作ごとに別途定義する。詳細はADR 0068に従う。
- バックエンドはHonoをHTTP経路・middlewareに使うTypeScript製のCloudflare Workerとし、構造化データをD1、オブジェクトをR2へ保存する。既存のFlutterアプリはOpenAPIで定義したHTTP契約を介して接続する。OpenAPIからWorkerの経路一覧と契約型、Flutterのclientを生成し、生成差分を品質ゲートで拒否する。
- 開発・契約検証にも同じCloudflare Workerを使用し、Go製mock APIは維持しない。`mise run backend:dev`でローカルD1と接続し、`mise run backend:check`で生成同期、入力・応答契約、認証・組織分離、D1統合とWorkerビルドを検証する。Flutter adapterのunit testは引き続きadapter境界の振る舞いを確認する。
- WorkerのHTTP handlerは認証済み要求の構文検証と応答変換を担当し、複数の業務記録を一括確定する範囲はapplication use caseが決める。domain model／serviceはHTTPやDBへ依存しない規則を持ち、repositoryはDrizzle由来の型を使うKysely照会とD1の原子的な永続化を担当する。Flutterアプリ側のUseCase層を置かない方針とは境界を分ける。詳細はADR 0059に従う。
- 新業務モデルのdomainにはreadonlyの具体的な業務モデルと型付きID、物流工程計画・伝票条件・CSV変換の純粋な規則を置く。現行のモデル・処理と一致しない未使用の初期サービスinterfaceは保持しない。業務操作のapplicationとrepositoryの保存境界を区別する。詳細はADR 0080と`docs/business_domain_contracts.md`に従う。
- 旧在庫・伝票・作業APIとその商品系列・赤黒勘定モデルは履歴資料（ADR 0057・0058）として扱い、現行API・DBへ混在させない。現行在庫はvariantを含む5項目のキーと符号付き異動明細、再構築可能な残高で扱う。実績と異動・引当・冪等性応答は現行repositoryの同じD1 batchで確定する。旧モデルの勘定区分・荷姿変換・伝票発行状態を暗黙に引き継がない。詳細はADR 0078・0080に従う。
- 更新APIはモバイルが発行したUUIDv7のIdempotency-Keyを使い、同じ論理操作の再試行ではキーを維持する。発行時刻から1時間を期限とし、APIで即時失効判定、5分ごとのWorkerで期限切れ応答を削除する。期限切れキーは記録削除後も再実行せず410を返す。受付時にテナントDBのUNIQUE制約で処理権を獲得してから業務処理へ進む。同じキー・同じ内容は処理中なら重複実行を抑止し、完了済みなら同じ結果を返す。同じキー・異なる内容は409とする。指紋には認証主体・HTTP操作・対象・意味上の入力を含める。KVのTTL・eventual consistencyを排他の根拠にしない。在庫異動などの業務事実と監査用操作IDは保持期限とは独立して残す。詳細はADR 0072に従う。
- 更新系はatomicを原則とし、業務上ひとまとまりの更新と冪等性の確定結果を同じDBの原子的な処理で保存する。HTTP・R2・印刷をDBトランザクションへ含めず、外部処理はジョブ等で調整する。受付記録の獲得は業務確定に先行する別の原子的な操作であり、実績確定とは区別する。
- 排他制御は必要な箇所だけ楽観ロックを使う。加算可能な在庫差分はquantity = quantity + deltaでDB側の値を更新し、二重適用は冪等性と業務対象の一意性で抑止する。版の一致を全在庫更新に要求しない。非負在庫・引当可能残数・作業上限等の条件はDB内の条件付き更新・制約で同じ原子的処理に含め、0行更新を成功として確定しない。差分の加算が可換でも、過不足等の条件付き受理まで順序非依存とはみなさない。読み取った状態に依存する所属・設定・状態遷移等では必要に応じてversionによる楽観ロックを行う。詳細はADR 0072に従う。
- `openapi/openapi.yaml`をHTTP request／responseのsource of truthとし、Worker側の契約型も同じ定義から生成する。APIは業務操作と利用目的に適した形を独立して定義し、DB行型・ドメインモデル・ドメインサービスの入出力をそのまま公開しない。applicationがAPI入力と取得した正本からドメインサービスの入力を組み立て、判断後の一括確定結果をHTTP境界でAPI応答へ明示的に変換する。型生成に加え、実行時の入力検証と契約testを行う。
- 設計中のmigration履歴は0000_initial_schema.sqlの1本に統合する。既存DBへの基準切替はバックアップ・データ保持を伴う別作業とし、リモートDBへそのまま追加適用しない。D1はCOMMENT ONをサポートしないため、テーブル説明はDrizzleとSQLのコメントに記載する。詳細はADR 0070に従う。
- D1のスキーマはDrizzleのTypeScript定義をsource of truthとする。Drizzle KitでSQL migrationを生成し、内容をレビューしたうえでWranglerのD1 migration履歴を使って適用する。運用環境へスキーマを直接pushしない。
- Workerの通常クエリはKyselyで記述する。Kyselyのtable／column型はDrizzle定義から`Kyselify`で導出し、同じ列定義を手書きで重複させない。table名とDrizzleの実テーブル名の一致もTypeScriptの型制約で検査する。D1 bindingへ接続するdialectは実装時に互換性と保守状態を検証して選び、transaction、batch、SQLite値変換の差異をrepository境界に閉じ込める。
- テナントごとにD1 databaseを分離する。単一WorkerへテナントごとのD1 bindingを宣言し、WorkerはAuth0のAPI向けaccess tokenを検証して、Auth0 Organizationsの`org_id`をサーバー管理の登録情報へ照合して接続先bindingを選ぶ。claimにCloudflareのdatabase IDやbinding名を指定させず、未登録／無効なテナントは接続しない。組織を指定したログインから発行されたaccess tokenを使い、`org_id`がないtokenは拒否する。新規テナント追加時はD1作成、migration、binding登録、Worker再デプロイを行う。
- Auth0の設定は検証段階ではFreeプランと公式Auth0 Deploy CLIを使う。検証用Auth0テナントを共有し、このFlutterアプリには別のAuth0 Native Applicationと新しいバックエンド用APIを用意する。設定値はこのリポジトリと選択した`fnox` profileへ複製して独立管理し、他リポジトリの設定ファイルやsecretを参照しない。既存アプリのclient ID、API audience、Post Login Action／trigger設定は流用・上書きしない。リポジトリで管理する静的な設定の範囲を先に決め、適用前にdry-runの差分を確認する。Deploy CLIの資格情報は`fnox`で注入し、削除を許可しない。検証用の固定組織と接続設定をYAMLで管理し、利用者の所属は別途管理する。Freeプランの組織数などの上限内で検証し、`dev`／`stg`／`prod`を分離したAuth0環境の運用可否は本番化前に再評価する。
- 検証用Auth0テナント内で新規作成するこのアプリのNative Application名は`fl-camel`とする。
- 検証用Worker APIのAuth0 audienceは`urn:com:h4cca:camel:api:dev`とし、Native Applicationとは別のresource serverとして管理する。
- Drizzle、Drizzle Kit、Kysely、D1 dialectの互換versionを固定する。生成差分、Kysely型検査、local D1へのmigration再生、実際のD1 bindingを使う代表クエリを品質ゲートで検証する。開発者向け操作は`mise` taskを入口とし、CloudflareのWorker開発・ビルドには`cf` CLIを使用する。環境依存値は選択した`fnox` profileから解決する。現行の`cf` betaでローカルD1操作が正常終了しない環境では、migrationとseedに限りWranglerを使用して適用結果を検証する。
- devアプリはCloudflareのdev Workerを接続先とする。`backend:plan:dev`／`backend:deploy:dev`は`dev,cloudflare-dev`のfnox profileから認証とリソース識別子を解決し、実D1のmigrationとWorker公開を行う。ローカルWorkerは`dev,backend-local`で起動し、公開dev環境とは分離する。R2とQueueのbinding、Queue consumer、定期処理を同じWorker設定で管理する。詳細はADR 0082に従う。

## 非目標

- 本番用画像認識 SDK の性能・精度評価
- すべての画面・業務機能の実装
- 計測根拠のない全面的な isolate 化
- Native／asset 変更を含む OTA patch
- Deep Link／Universal Link／App Link による業務画面への直接遷移
- クライアント側で完結する詳細な業務認可モデル
- Datadog SDK／RUM／分散traceの導入
