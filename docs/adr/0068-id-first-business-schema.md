# ADR 0068: 業務テーブルのID先行定義

- Status: Accepted
- Date: 2026-10-11

## 文脈

ユーザーは全テーブルへ`id`を付与し、属性を後から追加する方針を指定した。組織事業所の外部キーは`comp_id`ではなく`org_id`へ訂正された。物理的なゾーンをロケーション階層で表す提案が承認され、商品カテゴリとロケーショングループの専用マスタが追加指定された。

## 決定

DrizzleとOpenAPIに以下の最小定義を追加する。全テーブルの主キーは`id`で、ユーザー指定の自動採番を採用する。D1ではINTEGER PRIMARY KEY AUTOINCREMENTとし、DB登録時に採番して削除済み番号を再利用しない。指定された外部キーもINTEGERの必須参照とする。ロケーションとコード区分の親参照はルートを表すためNULLを許す。

| テーブル | 外部キー |
| --- | --- |
| m_orgs | — |
| m_org_offices | org_id → m_orgs.id |
| m_users | org_id → m_orgs.id |
| m_user_org_relations | org_id → m_orgs.id、user_id → m_users.id |
| m_code_types | parent_code_type_id → m_code_types.id（NULL可） |
| m_codes | code_type_id → m_code_types.id |
| m_quantity_units | — |
| m_items | item_category_id → m_item_categories.id |
| m_item_packages | item_id → m_items.id、package_unit_id/content_unit_id → m_quantity_units.id |
| m_item_variants | item_package_id → m_item_packages.id |
| m_item_categories | — |
| m_locations | parent_location_id → m_locations.id（NULL可） |
| m_location_groups | — |
| m_stock_statuses | — |
| m_logistics_stock_types | — |
| t_lots | — |
| t_transactions | — |
| t_vouchers | transaction_id → t_transactions.id、delivery_from_office_id/delivery_to_office_id/final_delivery_to_office_id → m_org_offices.id（事業所参照はNULL可） |
| t_voucher_details | voucher_id → t_vouchers.id、item_variant_id → m_item_variants.id、logistics_stock_type_id → m_logistics_stock_types.id |
| t_stock_movements | — |
| t_stock_movement_details | — |
| t_stock_balances | owner_org_id → m_orgs.id、item_variant_id → m_item_variants.id、location_id → m_locations.id、lot_id → t_lots.id、stock_status_id → m_stock_statuses.id |

`m_`系の全テーブルはcreated_at・updated_atをNOT NULL、deleted_atをNULL可で持つ。D1ではINTEGERのUTC Unix epochミリ秒として保存し、現在の15テーブルと今後追加するm_テーブルに適用する。deleted_atはNULLなら未削除、値があれば論理削除済みを表す。作成時はDBのDEFAULTで両日時を設定し、更新時はtriggerでupdated_atだけを更新する（ADR 0070）。既存データがある環境への適用には実際の日時によるbackfill設計が必要であり、生成migrationは今回適用しない。API公開やドメイン属性へ自動追加しない。削除済みマスタの新規利用、復元、親子への削除波及、コードの再利用、一意制約との関係は後続設計で決める。

`t_`系の全テーブルは`created_at`と`updated_at`をNOT NULLで持つ。D1ではINTEGERのUTC Unix epochミリ秒として保存し、現在の7テーブルと今後追加する`t_`テーブルに適用する。作成時はDBのDEFAULTで両日時を設定し、更新時はtriggerでupdated_atだけを更新する（ADR 0070）。既存データがある環境への適用には、元の日時を確認したbackfill設計を先に行う。APIへの公開項目やドメイン型の属性を自動追加する方針にはしない。

IDの一意性はテナントDB内に限定される。ドメインのBusinessIdはnumberを業務種別で区別する型とし、新APIのIDもintegerで表す。JavaScriptとJSONの受渡しは1〜9007199254740991の安全整数に限定し、repository実装時に範囲を検証する。操作ID・冪等性キーのUUIDv7方針は維持する。生成migrationは適用しない。旧文字列IDのデータが存在する場合は、主キー・外部キーを一緒に移す対応表を別途設計し、単純な型変換で移行しない。

APIモデルも共通の`id`を持つ。外部キーはAPIではcamelCaseとし、既存の`Location`モデルとの衝突を避けるため新ロケーションモデルを`LocationMaster`とする。HTTP操作は今回定義せず、CRUDのルート、権限、更新単位を先取りしない。

商品はm_items → m_item_packages → m_item_variantsの階層とする。ユーザーは産地・規格等のバリエーションを荷姿の配下に置く案を承認した。m_item_variantsは自動採番id、必須のitem_package_id、共通のマスタ日時列、NULL可のorigin（産地）・specification（規格）を定義する。ユーザーはvariantコードを不要とし、産地・規格を非正規化で保持する方針を指定した。両属性はTEXTで直接保持し、専用マスタやvariantコード・属性値の一意制約は追加しない。商品マスタの詳細設計はいったん区切る。新モデルの在庫・伝票明細はvariant単位で商品を識別する方針とし、実際の参照列は後続設計で追加する。同じ産地・規格でも荷姿が異なれば別variantとなり、荷姿変換時の対応は後続設計で定義する。

商品m_itemsにユーザー指定の商品コードcodeを必須TEXTとして追加する。ユーザー指定の商品カテゴリFKはitem_category_idとして必須INTEGERで追加し、m_item_categories.idを参照する。以前合意された範囲に従い、商品コードはテナントDB内で一意とし、論理削除済みレコードも含めて再利用しない。variantコードは追加しない。既存データがある環境では正しいコードのbackfillが必要で、今回migrationは適用しない。

ユーザーは数量単位の専用マスタと荷姿単位・内容数量単位を別々に参照する案を承認し、荷姿数量の小数を禁止した。m_quantity_unitsは自動採番id、code、name、共通日時列を持ち、codeはテナントDB内で一意とし、論理削除後も再利用しない。m_item_packagesはpackage_unit_id・content_unit_idを必須FK、package_quantityを必須INTEGERで持つ。SQLiteはINTEGER列にも小数を保存できるため、typeof(package_quantity) = integerのCHECKで小数を拒否する。数量の正負・ゼロの許可は未指定のため、現段階では下限の業務制約を追加しない。APIはJavaScriptの安全整数範囲に限定する。

m_items.weight_typeはfixed（定貫）／variable（不定貫）の必須区分とする。不定貫品の重量はマスタに保存せず、重量が規定された商品の重量は規格で表す。規格はvariantのspecificationへ文字列として保持し、独立した重量列は追加しない。重量換算は行わず、荷姿数量から重量を自動算出しない。既存データへの必須属性追加は実データを確認してbackfillする必要があり、migrationは今回適用しない。

ユーザーは荷姿へJAN・ITF・GTINを3列で直接保持する方針を指定した。m_item_packagesにjan_code・itf_code・gtinをNULL可のTEXTとして追加し、先頭ゼロを保持する。対応するdomainと初期APIモデルもjanCode・itfCode・gtinをnullable stringで持つ。3列を自動導出・同期せず、桁数・チェックデジット・列間整合性・一意性・スキャン解決の規則は後続設計で決める。識別子の子テーブルやvariantへの識別コード列は今回追加しない。

ユーザー指定のロットテーブルt_lotsを追加する。現段階では自動採番id、NULL可のname、created_at、updated_atを定義する。商品・荷姿・バリエーションのどの階層への所属か、ロット番号・期限等の属性、一意制約、伝票との参照は後続設計で決める。在庫残高からの必須参照は以下の在庫キー方針に従う。旧lotsの関連や属性は自動転記しない。既存のLot応答との衝突を避け、新しい初期APIモデルはLotRecordとする。

組織m_orgs、事業所m_org_offices、コード区分m_code_types、コードm_codesへ、ユーザー指定のcode・nameを必須TEXTとして追加する。コード区分にはNULL可のparent_code_type_idを自己参照FKとして追加し、ルートはNULLとする。コードの一意性範囲、空文字・桁数の制約、階層の自己参照・循環防止、削除時の親子への波及は未指定のため後続設計で決める。既存データがある場合は正しいコード・名称のbackfillが必要であり、生成migrationは今回適用しない。

コード区分とコードは分類のための専用マスタとする。商品、商品荷姿、ロケーションを汎用コードへ統合しない。区分ごとの参照制約は利用箇所が決まった段階で定義する。

在庫は異動・異動明細・残高の3テーブルを追加する。異動を正本、残高を異動から再構築できる照会用集計とする方針で、全テーブルにidと必須のcreated_at・updated_atを定義する。数量、実績との関連、確定・訂正処理は後続設計で定義する。既存の`StockBalance`応答とは別に、新モデルを`StockBalanceRecord`とする。

在庫キーは、ユーザー指定の荷主・商品variant・ロケーション・ロット・在庫状態とする。荷主の参照先m_orgs、在庫状態の専用マスタm_stock_statusesはユーザーの回答により確定した。t_stock_balancesには5つのNOT NULL外部キーを持たせ、同一キーの残高レコード重複をunique indexで防ぐ。m_stock_statusesは自動採番idと共通のマスタ日時列を持ち、具体的な状態値・属性は後から定義する。

m_locations.nameとt_lots.nameはNULLを許す。名前がない場合もロケーション／ロットのレコードを参照し、在庫キーのlocation_id・lot_idをNULLにしない。無名レコードをどの範囲で共有するか、初期作成や名称更新のルールは未定義であり、共通の既定レコードやseedを作らない。商品variantとロットの整合制約、異動明細での在庫キーの配置は後続設計とする。

既存の残高データがある環境への必須参照追加には、正しいキーのbackfillと重複の確認が必要となる。生成migrationは今回適用しない。

新伝票t_vouchersはtransaction_idとvoucher_typeを必須とし、planned_shipment_date・planned_receipt_date・planned_work_date、delivery_from_office_id・delivery_to_office_id・final_delivery_to_office_id、remarksをNULL可で持つ。予定日は時刻を含まないYYYY-MM-DDのTEXTとし、API・domainは日付文字列として日時のDateと区別する。初期APIモデルは日付の文字列patternを定義し、日付が実在するかの業務検証はHTTP操作実装時に行う。自動生成クライアントが時刻付きISO文字列を出力しないよう、format: dateで日時型への自動変換は行わない。納品元・納品先・最終納品先はm_org_officesの参照とする。予定日・事業所の種別ごとの必須条件と種別の具体的な値は未定義のため、現段階ではenumや条件付き必須制約を設けない。名称・住所の振り下ろしは行わない。

ユーザーは伝票番号を取引側で扱うと指定したため、伝票へ番号列を追加しない。取引t_transactionsへvoucher_numberを必須TEXTとして追加し、domainと初期APIモデルはvoucherNumberをstringで持つ。内部の自動採番idとは別の業務番号であり、自動発行の既定値は設けない。採番方法・一意性範囲・形式は未指定のため後続設計で決める。既存データには正しい番号のbackfillが必要となる。伝票状態は必要になったら追加するユーザー方針に従い、今回は定義しない。既存データへの必須参照追加はbackfill設計が必要であり、migrationは今回適用しない。

物流在庫区分はTC1・TC2・DCを表す専用マスタm_logistics_stock_typesとして定義する。ユーザーは在庫状態と無関係であると明示し、専用マスタ案を承認した。自動採番id、必須かつ一意のcode、必須name、共通マスタ日時を持つ。具体的な表示名称は未指定のためseedを作成せず、codeの固定enumも設けない。

伝票明細にはユーザー指定のvoucher_id・item_variant_id・package_quantity・loose_quantity・units_per_package・unit_weight・transaction_line_number・logistics_stock_type_idを追加する。FKは必須。提案した整数の予定数量として荷姿数量・バラ数量は0以上、入数・取引行番号は1以上とし、SQLiteの小数混入をCHECKで拒否する。単位重量はユーザー指定のNUMERICとしてNULL可で定義し、domain/APIはnumberを使用する。SQLite NUMERICは精度固定の十進型ではなく、KyselyはDrizzleのdriver値変換を実行しないため、repository実装時に値型と有限値を確認する。重量の単位・精度と計算方法は未定義であり重量換算は行わない。入数は明細値として保持し、マスタ変更で過去の値を変更しない。取引行番号の一意制約や別の明細行番号・明細備考は今回追加しない。必須列の既存データbackfillは別途必要で、migrationは今回適用しない。

## 却下案

- 商品・ロケーションまで汎用コードに統合する案は、固有の属性と参照関係を表しづらいため採用しない。
- 物理的な階層ごとに別テーブルを作る案は、今回合意された親子階層モデルと異なるため採用しない。

## 帰結

- 組織・事業所・コード区分・コード・数量単位のcode/name、ロケーション・ロットのNULL可name以外の名称・コード・有効状態等の属性、ロケーションとグループの関係は未指定のため追加しない。
- ユーザーの直接の組織参照と組織関連テーブルは、指定どおり両方を保持する。それぞれの意味と関連の重複制約は後続設計で決める。
- 商品荷姿の換算方法、伝票明細の取引行番号の一意性と単位重量の単位・精度は後続設計で決める。
- 新しい組織IDとAuth0の組織claimは同一視しない。既存のテナント接続先選択は変更しない。
- 旧テーブル群は最終的にすべて削除する。必要な役割は新モデル側で再定義し、旧テーブルの維持を最終設計の前提にしない。ADR 0070により新APIの実装を待たず旧業務APIと旧テーブルをまとめて廃止する。
- ロケーション階層の循環防止や所属範囲の検証は、更新APIを定義する際にDBと業務処理の責務を決める。

## 検証

ユーザーの指示によりテストは保留する。OpenAPIの構造検証、契約生成、Drizzleのmigration生成を行い、DB適用や既存データの移行は行わない。

## 再評価条件

- 属性、関連の多重度、分類区分ごとの参照制約が指定された場合。
- 既存API・在庫テーブルを新モデルへ移行する要件が決まった場合。
