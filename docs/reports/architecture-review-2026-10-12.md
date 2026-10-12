# 物流・伝票取り込みのアーキテクチャレビュー

対象日: 2026-10-12。対象は現在の物流画面、認証・セッション・動的ルーティングとの接続、APIクライアント、Workerの物流・CSV取り込み処理、現行DB定義。現行ツリーと未コミット差分の双方を確認した。履歴資料、汎用Design System、独立した未接続パッケージは廃止業務の実装と区別した。

## 評価

バックエンドの責務分離と保存境界、モバイルの依存方向・状態寿命について下記の修正と確認を行った。ただし、初回レビューではフローごとの独立性とユーザー指定の段階別画面遷移を十分に評価できていなかった。共用Hub／Work画面と万能Flow Storeについての判断を訂正し、2026-10-12の追加指示に沿って独立した8フロー・27段階画面へ是正した。分離後の構成と検証は末尾の「分離後の再レビュー」に記録する。

テストスイートとnative実機検証も未実施であり、静的な適合を画面の実行時品質やrelease可否の証明とは扱わない。

## 発見して修正した問題

この節の旧`ui/logistics`行位置は、一区切りのコミット`5b0f68c0`時点の証拠。分離後は各featureのStore／Screen ViewModelへ責務を移し、旧ディレクトリと万能Repository interfaceを削除している。

| 問題と影響 | 現行の対処・証拠 |
| --- | --- |
| 旧inventory・デモと旧操作API・診断用DBが残り、利用可能な契約と状態所有が曖昧だった | 旧画面、composition、repository、DTO、fixture、専用テスト設定を撤去。`backend/src/db/schema.ts`と単一baselineから`probe_records`・`operation_records`を除去。方針はADR 0080に記録 |
| 在庫・引当・棚卸の編集が同時に開き、共有数量が別操作へ渡り得た。再取得後にも古い選択オブジェクトと版が残った | 編集を排他的にし、選択IDから最新リストを参照する。`lib/ui/logistics/flow/logistics_flow_store.dart:59`、同ファイル94行以降 |
| 棚卸の未保存入力を変更しても保存済み数量で承認できた | 入力値が保存済み計数値と一致する場合のみ承認。`lib/ui/logistics/flow/logistics_flow_store.dart:668` |
| CSVの種別切替で編集中の割当が失われた。種別未選択の割当も作れた | 型付きの種別別draftを保持し、未選択時は入力とStore更新を抑止。`lib/ui/logistics/flow/logistics_flow_store.dart:27`、同ファイル70行以降 |
| 子画面への遷移が固定route IDに依存し、セッションの宣言とずれる可能性があった | readyセッションのstep2宣言からNavigation Intentを生成。未対応workflowはMenu表示前に拒否。`lib/ui/logistics/screens/logistics_view_models.dart:36`、`lib/domain/session/session_configuration_validator.dart:122` |
| 未知の例外を通常の通信失敗に変換し、原因が観測できなかった | 既知の通信・platform例外をServiceで型付けし、未知の例外はstack traceとともに記録して専用表示。`lib/ui/logistics/flow/logistics_flow_store.dart:834` |
| 在庫行でロット・状態が見えず、同じ商品・ロケーションの別在庫を区別しづらかった | ロット・在庫状態と行ごとのSemantics IDを表示。`lib/ui/logistics/screens/logistics_screen.dart:384` |
| 在庫の符号・引当移送の業務判断が保存処理に寄っていた | 純粋なdomain関数で効果を計画し、applicationからrepositoryへ渡す。`backend/src/domain/logistics_execution.ts:73`、`backend/src/application/logistics_actions.ts:33` |

## 適合を確認した境界

- ViewModelは画面契約を介してFlowへ接続し、repository・生成DTO・Dioへ直接依存しない。Provider・StateはRiverpod／Freezed生成を利用する。単一Flow Hostとauto-disposeが寿命を所有し、遅延応答はgenerationとmounted判定で抑止する。`lib/ui/logistics/flow/logistics_screen_flow_adapters.dart:10`、`lib/routing/business_screen_registry.dart:37`。
- メニューとルートはログインセッションの検証済みsnapshot。業務入力はFlow内で保持し、route extraや永続化した送信待ち要求へ移さない。
- モバイル更新の通信再試行は同じUUIDv7を維持し、100msから指数的に5回。業務エラーは自動再試行しない。ログアウト・認証世代変更で通信を取消する。`lib/infrastructure/api/runtime/api_update_retry_interceptor.dart:36`。
- domainは工程・入力・在庫効果の純粋な判断、applicationは受付と処理の調整、repositoryは最新状態の条件とatomic保存を担当する。実績、在庫差分、引当、確定応答は同一D1 batchへ保存する。`backend/src/infrastructure/logistics_repository.ts:101`。
- 冪等受付の所有tokenとleaseを使い、古い処理の再確定を防ぐ。CSV全体の業務保存と完了記録は一つのbatchで確定し、R2・Queueとの境界はジョブと定期復旧で調整する。`backend/src/infrastructure/request_admission_repository.ts:35`、`backend/src/infrastructure/voucher_import_processing_repository.ts:68`。

## 残る設計上の課題・意図的な保留

Hub画面の契約とFlow Storeを広い責任内のtradeoffとして許容した初回判断を訂正する。業務ごとの状態・データアクセス契約を独立させ、万能ownerを廃止した。Design System部品・通信基盤・同じ責務のstateless取得処理のコードは共用する。

荷姿変換、バーコード検品、プリンター固定選択、ラベル仕様の詳細は今回の実装・検証範囲外。未使用interfaceの存在で対応済みとは扱わない。独立した`packages/image_recognition`はアプリ依存から外しており、再接続には具体的な要求とadapter設計が必要。

## 検証と限界

OpenAPI構造検証、Worker／検証ツールの型検査、アーキテクチャの構造・import境界検査を実施。一時D1/R2の実際のAPI入口で、CSV全体保存、二重受付、所有権復旧、失敗時atomic性、DC引当移送・消費、TC2の工程・仕分先・在庫対応を確認した。

ローカル2テナントDBはSQLite backup後、現行36テーブルへ切替。各23行の現行データ、日時、採番状態、管理metadataを保持し、foreign_key_checkとintegrity_checkを確認。リモートDBは変更していない。適用済みリモートDBは単一baselineの置換だけでは更新されないため、将来の配備時にデータ移行工程を別途扱う。

ユーザーのテスト保留指示に従い、テストを含む`mise run architecture:validate`全体は実行せず、その構造検査と静的解析を実行した。新物流画面の継続的なwidget・lifecycle回帰テストは未整備であり、一時API確認はその代替ではない。

| 対象 | 証拠の位置付け | 未確認項目 |
| --- | --- | --- |
| ホスト静的解析・ローカルD1/R2 | 構造とAPI動作の確認 | remote配備・実運用負荷 |
| iOS実機・release | 未検証 | ファイル選択、印刷・取消、サイズ、画面離脱・再進入・logout・認証期限切れ |
| Android実機・release | 未検証 | ファイル選択、印刷・取消、サイズ、画面離脱・再進入・logout・認証期限切れ |

恒久方針はconceptとADR 0077〜0080に反映済み。最終の`mise run generate:dart:check`は終了コード0で生成物の同期を確認。全体の`dart analyze --fatal-infos`も終了コード0、No issues found。iOSのplist・project定義と最終`git diff --check`も成功した。

## 分離後の再レビュー

追加の恒久方針は[ADR 0081](../adr/0081-independent-business-flows-and-stage-screens.md)とconceptに反映。各業務のView・ViewModel・Screen State・最小画面契約、Flow State／Store、Repository interface／adapterを独立させた。画面は`ui/<feature>/screens/<stage>`、フロー所有者は`ui/<feature>/flow`、結線は`app/composition/<feature>`へ配置している。

| Feature | 独立した画面 | 数 |
| --- | --- | --- |
| receiving | 取引先、商品、入荷実績 | 3 |
| putaway | 商品、ロケーション、入庫実績 | 3 |
| picking | 取引先、事業所、商品、出庫実績 | 4 |
| labeling | 取引先、商品、印刷設定・ラベリング実績 | 3 |
| sorting | 取引先、商品、納品先、仕分実績 | 4 |
| shipping | 取引先、納品先、商品ごとの出荷検品・実績 | 3 |
| stock | 在庫一覧、選択在庫への操作、引当管理、棚卸管理 | 4 |
| imports | 組織・事業所、設定・列割当、ファイル受付・状態 | 3 |

セッションschema version 2の`steps`と27の登録済みscreenを対応させ、段階ID・screen・順序・親段階・scopeをMenu前に検証する。route IDとpathはsnapshotで可変、業務dataはroute引数に入れない。専用Hostが各Flow Storeを保持する。GoRouterの同じShell内へのpushはleafだけを追加する実装を確認し、フロー切替はgoで旧Hostを置換する。

在庫・引当・棚卸の編集数量は各Screen ViewModelが所有し、選択IDは別段階の操作で消さない。実績フォームは候補IDが変わった場合だけ初期化し、busy・進捗・マスタ更新では入力を維持する。未確定の更新キーを候補再選択で破棄せず、同じ論理更新の明示的な再試行では維持する。

CSVのscope・設定切替は未保存入力と選択済みファイル・ジョブの破棄を確認する。同じ設定を保存した場合は入力を維持し、設定versionを含む署名でファイル受付の論理操作を区別する。出荷は一つの明細ごとに検品確認し、在庫の次元と引当配分を照合する。コンテナ仕分planに対するラベル印刷・ラベリング実績登録を無効化し、印刷画面の終了を実績と混同しない。

共用`LogisticsApiGateway`はstatelessなページングとDTO変換のみ。各featureのRepository結線が別のgateway・接続・取消scopeを生成し、自分のprovider disposeで解放する。共用コードを理由に通信resourceの寿命まで別フローへ持ち越さない。

分離後の全体Dart解析、アーキテクチャ構造検査、OpenAPI検証、翻訳検証は成功。実際の一時D1/R2のAPI入口でschema version 2・8フロー・27段階、DCの引当移送・実績、TC2の仕分と出荷、CSVの全ファイルatomic保存・復旧を確認した。最終の`mise run generate:dart:check`は終了コード0でcurrentを確認、`FNOX_PROFILE=dev mise run build:web`も終了コード0で`build/web`を生成した。WebビルドにはCupertinoIconsのfont asset警告が残る。今回の業務画面が直接指定するiconはMaterialだが、画面実操作を含むruntimeへの影響は未検証。Webビルド成功をnative実機品質の証明とは扱わない。テストスイート、画面の実操作とnative実機の未確認項目は引き続き保留であり、静的解析やWebビルドで代替したとは扱わない。
