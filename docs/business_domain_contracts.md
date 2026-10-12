# 新業務モデルのドメイン抽象

## 対象と実装段階

ユーザーが指定した「全テーブルにid、属性は後から追加」の方針に従い、新モデルのidentityと合意済みのマスタ参照を先に定義する。作業・棚卸・在庫引当も会話で合意した業務概念として型を追加するが、この変更ではテーブルやHTTP操作を追加しない。

抽象の配置先はバックエンドの`backend/src/domain`。DB行型・OpenAPI生成型から独立した、readonlyのTypeScript interfaceとする。IDはDBが自動採番するテナントDB内の数値を業務モデルごとに区別する型であり、domainでは採番や受信IDの検証を行わない。

日時属性の型はJavaScript標準のDateとし、日時操作にはdate-fnsを使用する。DB行ではUTC Unix epochミリ秒のnumberを保持し、repositoryがnew Date(ms)／date.getTime()で変換する。モデルにdate-fns固有型を持ち込まない。Dateの変更可能性はreadonlyでは防げないため、受渡し時のコピーと入力を変更しない操作を実装時に保証する。属性追加とライブラリ依存の導入は実際の利用箇所を実装する際に行う。

現時点のモデルには在庫キーと在庫状態の参照を持つが、数量、具体的な状態値・遷移、換算率、基準時点がない。サービスの入出力は初期の契約骨格であり、この型だけで業務計算や妥当性判定が可能になったことを意味しない。属性設計後に入力の充足性と結果の表現を再確認する。

## モデル

| 分類 | 型 | 現段階の参照 |
| --- | --- | --- |
| 組織 | Org、OrgOffice | code/name、OrgOffice.orgId |
| ユーザー | User、UserOrgRelation | User.orgId、UserOrgRelation.orgId/userId |
| 分類コード | CodeType、Code | code/name、CodeType.parentCodeTypeId（ルートはnull）、Code.codeTypeId |
| 数量単位 | QuantityUnit | code、name |
| 商品 | Item、ItemPackage、ItemVariant、ItemCategory | Item.code/weightType/itemCategoryId、ItemPackage.itemId/packageUnitId/contentUnitId/packageQuantity、ItemVariant.itemPackageId/origin/specification |
| 場所 | Location、LocationGroup | Location.parentLocationId（ルートはnull）、Location.name（null可） |
| 物流在庫区分 | LogisticsStockType | code、name（TC1・TC2・DC、在庫状態と独立） |
| 在庫状態 | StockStatus | 属性は後続設計 |
| ロット | Lot | Lot.name（null可）、所属は後続設計 |
| 予定 | Transaction、Voucher、VoucherDetail | Transaction.voucherNumber、Voucher.transactionId、伝票種別・予定日・事業所参照・備考 |
| 作業 | WorkOrder、WorkOrderDetail、WorkResult、WorkAllocation | 後続設計 |
| 棚卸 | InventoryCount、InventoryCountDetail | 後続設計 |
| 在庫引当 | StockReservation、StockReservationDetail | 後続設計 |
| 在庫 | StockMovement、StockMovementDetail、StockBalance、StockKey | StockBalanceの必須StockKey、異動の参照は後続設計 |

商品はItem → ItemPackage → ItemVariantの階層とする。バリエーションにコードは設けず、origin（産地）・specification（規格）をNULL可の文字列で直接保持する。専用マスタへ正規化せず、商品マスタの詳細設計はいったん区切る。新モデルの在庫・伝票明細の商品識別はvariant単位とする方針で、参照属性と荷姿変換時のvariant対応は後続設計で定義する。

すべてのモデルに型付き`id`を持たせる。WorkAllocationは伝票明細と作業指示明細の割当を表すドメイン概念であり、永続化の形は未定義。既存の在庫モデルと同名の概念があっても、旧DB行やAPI DTOを暗黙に代入しない。

StockKeyはownerOrgId、itemVariantId、locationId、lotId、stockStatusIdの必須参照からなる。荷主はOrg、在庫状態はStockStatusを参照する。Location／LotのnameがnullでもIDは存在する。同じStockKeyの残高は一つとする。ロットの所属整合性、無名レコードの共有範囲、異動・引当へのキー配置は後続設計で決める。

QuantityUnitを荷姿単位と内容数量単位の両方から参照する。ItemPackage.packageQuantityは1荷姿の内容数量で、小数を許さない。例えば10個入りケースは荷姿単位=ケース、荷姿数量=10、内容数量単位=個となる。整数であることと安全整数範囲の検証はAPI／repository境界で実施する契約とし、正負・ゼロの可否は後続設計とする。Item.weightTypeはfixed／variableで定貫・不定貫を表す。不定貫品の重量をマスタへ持ち込まず、規定重量は規格で表す。重量換算は行わない。

## 商品ドメインの操作方針

Item、ItemPackage、ItemVariantは別の集約として扱う。Item.codeは必須の商品コードで、テナントDB内で一意とし、論理削除後も再利用しない。variantコードは設けない。商品を単独登録し、既存商品へ荷姿、既存荷姿へvariantを追加する。属性変更は各集約で行い、荷姿の商品変更・variantの荷姿変更は原則禁止する。使用済みvariantの産地・規格・荷姿の意味が変わる場合は新規variantを作り、既存variantは利用停止とする。名称の誤字修正は同じIDで更新する。これはユーザーが概ね承認した設計方針であり、例外条件や属性の分類は後続設計で具体化する。

複数集約にまたがる整合性の判断はドメインサービスが担当し、取得・保存・トランザクションはapplication／repositoryが担当する。単一集約内の変更をすべてドメインサービス経由にする方針ではない。ItemPackageはjanCode・itfCode・gtinをNULL可の文字列で持つ。荷姿に直接3列を保持するユーザー指定に従い、先頭ゼロを保持し、自動導出・同期は行わない。識別コードの検証、一意性、列間整合性、variantのスキャン判定は後続設計で決める。名称・コード・有効状態と一意性が未確定のため、商品サービスの具体的な入出力やHTTP操作は今回追加しない。

マスタのcreated_at・updated_at・deleted_atはDBへ定義し、日時属性のdomainやAPIへの公開は操作の要件に応じて別途決める。deleted_atがNULLなら未削除、値があれば論理削除済みを表す。業務上の利用停止と論理削除の関係、削除済みマスタへの新規参照・復元・親子への削除波及は未定義である。

Voucherは取引FK・伝票種別を必須とし、出荷予定日・入荷予定日・作業予定日、納品元・納品先・最終納品先の事業所参照、備考をnullableで持つ。予定日はYYYY-MM-DDの日付文字列で、時点を表すDateと区別する。状態は必要になったら追加し、名称・住所の振り下ろしは行わない。伝票番号はTransaction.voucherNumberとして必須文字列で持つ。採番方法・一意性範囲・形式は後続設計で決める。種別の具体的な値と項目の必須条件は後続設計とする。

VoucherDetailにはvoucherId・itemVariantId・logisticsStockTypeIdの必須参照と、packageQuantity・looseQuantity・unitsPerPackage・transactionLineNumberの整数値を持たせる。荷姿数量・バラ数量は0以上、入数・取引行番号は1以上。unitWeightはユーザー指定のNUMERICに対応するnullable numberとし、重量単位・精度・計算は後続設計とする。入数は明細に保持し、数量の解釈は荷姿数量×入数＋バラ数量という提案を実装時に具体化する。物流在庫区分は専用マスタを参照し、StockStatusとは関連付けない。

## サービス

| Interface | 操作 | 入力と出力の境界 |
| --- | --- | --- |
| WorkAllocationService | plan | 伝票明細・指示明細・既存割当・割当案 → 作業割当案 |
| WorkExecutionService | plan | 指示・割当・既存実績・今回の実績案 → 実績と指示の更新案 |
| StockMovementService | plan | 指示・実績・異動案 → 在庫異動案 |
| PackageConversionService | plan | 変換元・変換先の荷姿と異動案 → 荷姿変換案 |
| InventoryCountService | plan | 棚卸・基準在庫・現在在庫・後続異動・調整案 → 棚卸調整案 |
| StockReservationService | reserve/change/release/consume | 対象予定・在庫・既存引当・変更案・実績 → 引当更新案 |

同期処理として定義し、HTTP、DB、repository、clock、ID generatorを呼ばない。新規記録の案はBusinessDraftでIDを持たず、repositoryがDB登録時に採番結果を取得する。既存記録の変更・解除・消化の案は現在のIDを保持する。新規の在庫引当にはStockReservationDraftPlan、登録済みの引当にはStockReservationPlanを使う。異動・引当消化の判断では保存前の実績案も受け取れるようにし、ID取得のために実績だけを先に確定しない。親子の新規記録を原子的に保存する際の採番結果の受渡しは、関連属性とrepositoryを実装する時に定義する。配列もreadonlyとして、入力snapshotを変更しない契約とする。入力collectionの防御的コピーや実行時のimmutable化は実装時に確認する。

結果は`DomainDecision`のaccepted/rejectedで区別する。acceptedは純粋な判断結果であり、業務の確定・DBへの保存成功ではない。rejectedは型付きの対象参照を一つ以上持つ。業務エラーの理由・分類は属性と条件が決まってから追加し、現段階では任意文字列やunknownのpayloadで代用しない。

## APIとの境界

APIのrequest/responseは業務操作と利用側の目的に合わせて設計する。テーブル、ドメインモデル、サービスのInput/Plan、DomainDecisionをそのままHTTP契約にしない。画面や操作に必要な情報だけを送受信し、内部モデルの変更をAPIへ自動的に波及させない。

バックエンドの処理経路は次とする。

1. HTTP handlerが認証済み要求の構文を検証する。
2. applicationがAPI requestを操作の入力へ変換し、repositoryから対象の状態・在庫・マスタを取得する。
3. applicationが必要なsnapshotと案を構築し、ドメインサービスで業務判断を行う。クライアントから送られた残高や内部の異動案を正本としない。
4. applicationとrepositoryが競合を確認し、実績・異動・引当等を必要な単位で一括確定する。
5. HTTP境界で確定結果または拒否理由を、操作固有のAPI responseとHTTP errorへ変換する。DomainDecisionのacceptedを、そのまま保存成功の応答にしない。

例えば実績確定APIでは、利用側が伝える実績の入力と、サーバーが組み立てる在庫異動を分ける。引当APIでも、利用側の引当要求と、既存引当・残高を用いたバックエンドの判断入力を分ける。具体的な項目、URL、権限、応答形は業務属性の設計に合わせて定義する。

現在OpenAPIにある新テーブルのID中心モデルはHTTP操作から参照されていない初期定義であり、最終APIの形を決めるものではない。操作ごとの契約を定義する際に見直す。

## 後続設計で満たす契約

- 作業割当と在庫引当を分ける。指示の割当だけで在庫を確保したことにしない。
- 引当は現物在庫を増減させない。出庫・出荷が同じ荷物を扱う場合は、工程間で論理的な引当identityを維持し、二重引当や出荷待ち在庫の早期解放を防ぐ。consumeを呼ぶ工程と変更後の状態は、属性設計で確定する。
- 実績と在庫異動は一括確定する。仕分で分類だけを変更した場合の実績から、在庫増減を生成しない。StockMovementServiceの入力でその区別を表せるようにする。
- 棚卸は未計数とゼロ計数を区別する。基準在庫のidentity・cutoffと、その後の異動を照合できる型を追加する。時点を比較できない差異は承認しない。入出庫停止か異動照合かの業務方針は未決定。
- 荷姿変換は確定時の換算関係を在庫異動に保存し、後のマスタ変更で履歴を再解釈しない。PackageConversionPlanにそのsnapshotを追加するまでは計上処理に使用しない。
- 予定超過、マイナス在庫、部分引当、在庫の選定順、取消・訂正の詳細は未確定。現在のinterfaceはこれらの規則を実装していない。
- 残高は異動から再構築できる集計とする。残数・過剰引当・二重確定・snapshotの競合はDBで最終保証する。

## 既存経路との関係

旧マスタ・伝票・作業・在庫・棚卸・workflow業務APIと旧テーブルは、新APIの実装を待たず廃止する（ADR 0070）。認証・セッション設定・操作記録は保持する。新interfaceは未接続の抽象であり、今後、業務操作ごとのAPIとadapterを定義する。Flutterの旧業務adapterは既存の型付きエラーで利用不可を返す。

設定ドメインはOrgSetting・OrgOfficeSetting・UserSettingを定義し、対応するマスタの必須参照とcode・valueを持つ。値は現段階では文字列で保持する。継承・優先順位や操作は未定義である。

m_・t_・s_のcreated_at・updated_atはDBのDEFAULTで作成時に自動設定する。更新triggerはupdated_atだけを更新し、created_atは変更しない。保存形式はUTC Unix epochミリ秒。移行時は既存日時を保持する。日時のdomain・APIへの公開は別途設計する。

## 検証範囲

テストはユーザーの方針に従って保留する。バックエンドの型検査、構造検証、差分確認を行う。型が成立しても業務動作の検証にはならず、サービス実装・新業務API接続は未実施。ローカルD1にはマイグレーションとマスタseedを適用し、リモート環境には適用しない。

## 更新確定・冪等性・競合制御

更新APIの受付はモバイル発行UUIDv7のIdempotency-Keyと、認証主体・HTTP操作・対象・意味上の入力を含む指紋で行う。テナントDBのUNIQUE制約で先に処理権を取得し、同じキーの同時処理を抑止する。発行から1時間でAPI上失効させ、5分ごとに期限切れの応答記録を削除する。キー時刻がサーバーより5分を超えて未来なら拒否する。期限切れは記録がなくても410。異なる内容の同じキーは409。処理中の同じ内容は再実行せず、確定後は保存済み結果を返す。

ドメインサービスは冪等性記録・排他・保存を担当しない。application／repositoryが業務更新と結果記録を同じDBのatomic処理で確定する。受付claimと業務の確定を分け、結果不明時にclaimを削除して無条件に再実行しない。処理中・失敗からの回復規則は新更新APIの実装時に具体化する。

在庫の加算可能な差分はDBの加算式で更新し、全更新へのversion一致は要求しない。非負・引当可能残数等を保証する条件はDBの同じ原子的処理内で検査し、0行更新を成功にしない。所属・設定・状態の変更等、読取状態に依存する競合が必要な箇所に楽観ロックを使う。R2・Queue・印刷との処理はDBのatomic境界外とする。

取り込みジョブ登録APIはapi_request_recordsを受付claimに使い、ジョブ作成と201応答保存をD1 batchでatomicに確定する。DC・TC1・TC2の計画と伝票事業所の検証は純粋なサービスとして実装済みだが、実作業・在庫更新APIへの接続はこれから行う（ADR 0074）。

## 実装済みの最初のサービス

LogisticsFlowServiceはplanDcReceipt／planDcShipment／planTc1／planTc2で明細単位の作業順序を返す。明細FKと解決済み物流在庫区分マスタの一致を検証する。TC2の方式選択は呼び出し側から渡す。

VoucherValidationServiceは入荷先・出荷元が指定されている場合の自事業所整合と、独立入出庫の元先必須を検証する。入出荷の元先必須は未確定なのでNULLを新たに拒否するルールは追加しない。VoucherImportServiceは取り込みメタデータからアップロード待ちのジョブ案を作る。これをapplicationがAPI受付・保存と組み合わせる。
