# ADR 0081: 業務ごとの独立Flowと段階別画面

- Status: Accepted
- Date: 2026-10-12
- Supersedes: ADR 0079の共用Hub／Work画面と汎用Flow Store

## 文脈

ユーザーは入荷・入庫・出庫・仕分ラベル作成・仕分・出荷について、段階別の画面遷移を指定した。初期実装はこれらを共通の選択画面と作業画面、万能Flow Storeへまとめていた。各業務は選択・入力・データアクセス・状態遷移が異なるため、ユーザーはフローごとの独立性とすべての画面の実装を改めて要求した。

## 決定

入荷・入庫・出庫・ラベル作成・仕分・出荷・在庫管理・CSV取り込みを独立したfeatureとする。各featureは固有のFlow State／Store、Repository契約とadapterを持つ。各段階は固有の画面と最小screen-facing契約を持ち、画面固有のmutable stateやNavigation Intentがある場合は段階配下の生成ViewModel／Freezed Stateが所有する。

| Flow | 画面の順序 |
| --- | --- |
| 入荷 | 取引先 → 商品 → 入荷実績 |
| 入庫 | 商品 → ロケーション → 入庫実績 |
| 出庫 | 取引先 → 事業所 → 商品 → 出庫実績 |
| 仕分ラベル作成 | 取引先 → 商品 → 印刷設定・印刷／ラベリング実績 |
| 仕分 | 取引先 → 商品 → 納品先 → 仕分実績 |
| 出荷 | 取引先 → 納品先 → 商品ごとの出荷検品・実績 |
| 在庫管理 | 在庫一覧 → 在庫選択操作／引当管理／棚卸管理 |
| CSV取り込み | 組織・事業所 → 設定選択・列割当 → ファイル受付・ジョブ状態 |

同時にactiveなBusiness flowは一つ。専用Flow Hostがroute subtreeの間だけgenerated auto-dispose Storeを保持する。子画面popでは選択を保持し、Flow終了・logout・認証失効では解放する。非同期応答は世代・mounted判定で新しいFlowや離脱後のstateへ書き込まない。

セッションschema versionを2へ進め、WorkflowDefinition.stepsがstepId・screenId・routeId・titleを宣言する。各rootと親子ルートを登録済み画面・workflow所有者と照合してからMenuを表示する。ViewModelはこのimmutable snapshotから遷移先を解決して型付きNavigation Intentを発行し、Viewが実行する。業務選択値はFlow内で保持し、pathやextra、Navigator resultへ渡さない。

Design System primitiveとMaterial Theme、通信・取消・冪等再試行、statelessなAPIページングとDTO変換は下層で共用できる。業務Storeは専用Repository interfaceのみを参照する。共用API gatewayは状態・cache・画面操作を持たず、別Flowの機能をStoreへ公開する万能Repositoryの代わりにはしない。

既存のDC／TC1／TC2工程条件、引当移送・消費、棚卸承認、CSV割当draft、UUIDv7キー維持を引き継ぐ。R2・DB・APIの業務保存境界は画面分離を理由に変更しない。

## 却下案

- 業務名だけ異なるwrapper画面から共通の万能Storeを利用する案。業務責任が分離されず、選択・入力の混在が残る。
- flow ID keyed familyで同一Storeの寿命を表す案。専用Hostとauto-disposeで所有できるため採用しない。
- Design Systemへ商品選択・実績登録・Repository依存を移す案。業務判断と遷移はfeatureが所有する。
- 全業務でAPI通信やDTO変換を複製する案。責務が同じstateless基盤は共有する。

## 検証

全段階のroute登録とgraph整合、Provider生成、Dart解析、OpenAPI生成同期、既存API動作との整合を確認する。ユーザーのテストスイート保留指示を維持する。画面の子pop・終了・再進入・logout・認証失効、iOS／Android release実機のファイル選択・印刷は継続保証と実機品質の別の未確認項目として報告する。

## 影響

画面と契約の数は増えるが、各業務の変更範囲と状態所有者が明確になる。APIクライアント、ログイン時の変換・検証、設定fixtureはschema version 2へ同時に同期する。旧共用画面と万能Storeは保持しない。利用者は取引先・事業所・商品等を一段階ずつ選択し、戻って修正できる。

## 再評価条件

新しい業務Flowや業務段階、並行Flow、業務データを含むdeep link、オフライン保持、複数伝票の一括検品、固定プリンター・テンプレートの要求が追加された場合。
