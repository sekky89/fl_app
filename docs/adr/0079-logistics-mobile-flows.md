# ADR 0079: 物流の業務画面とモバイル接続

- Status: Accepted
- Date: 2026-10-12
- Superseded in part by: ADR 0081（画面・Flow・Repository契約の分離、段階別ルート）

## 文脈

ユーザーは6業務の選択順を示し、取り込みと作業・在庫APIに画面を含めて実装するよう求めた。

## 決定

ログイン時のimmutable snapshotに入荷・入庫・出庫・仕分ラベル作成・仕分・出荷と、在庫・引当・棚卸、伝票取り込みの計8メニューを置く。登録済みlogistics_hubとlogistics_workの画面を共有し、型付きworkflowとNavigation Intentで遷移する。選択・未保存入力・更新キーは単一auto-dispose Flow Storeへ置き、画面ViewModelは最小の型付きFlow contractを使う。Repositoryはstateless、Serviceは生成APIと既存認証・通信再試行・取消の境界を使う。

取引先→商品、商品／ロケーション、取引先→事業所→商品、取引先→商品→印刷設定、取引先→商品→納品先、取引先→納品先→出荷検品の順に必要な選択を要求する。TC2は仕分方式と入荷側指示を明示選択し、出荷時は検品確認を要求する。業務エラーは呼出側で表示・再取得、通信エラーのみ共通層で同じUUIDv7キーを保って再送する。

CSV設定は種類と業務項目ごとに列番号を入力する。file_selectorでCSVを選択し、貼付け入力も用意する。文字コードを選び、ジョブ状態・完了件数を取得する。ファイルや未送信要求を端末へ永続化しない。

仕分ラベルはpdfで作成し、printingのOS印刷画面へ渡す。印刷画面の終了や取消を物理印刷完了と扱わず、ラベリング実績とは別操作にする。日本語フォントはPdfGoogleFontsからNoto Sans JPを取得し、ネットワーク障害は呼出側へ返す。

## 却下案

UIがDB行やDioへ直接依存する案、route extraへ入力を持つ案、logout後にも保持するApp状態、印刷ダイアログだけで物流実績を確定する案は採用しない。

## 影響

printingとfile_selectorを追加した。printingのSPM iOS最低要件は13.0、file_selector_iosも13.0で、後者はPrivacy Manifestを持つ。Android印刷はOS Print Frameworkと非公開FileProviderを使う。新しい常設storage権限は要求しない。PDF/font/印刷のbinary影響とiOS/Android実機の印刷・ファイル選択はrelease前に測定する。

## 検証方法

APIのD1/R2実行、Dart生成・構造検証・静的解析を行う。ユーザー指定でテストスイートは保留。iOS/Android実機での印刷取消・出力、ファイル選択取消、flow離脱・再進入・logout・認証期限切れは別のrelease-device証跡とする。ホスト解析だけで実機完了とは扱わない。

## 再評価条件

バーコード検品、プリンター固定選択、ラベル用紙・テンプレート、オフライン印刷、native plugin変更、業務画面の分割が必要になった場合。
