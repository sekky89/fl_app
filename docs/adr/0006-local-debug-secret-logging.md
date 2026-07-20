# ADR 0006: Debugログでは機密値をローカル表示可能とする

- Status: Accepted
- Date: 2026-07-20
- Supersedes: なし

## 文脈

認証、HTTP payload、画像認識値を含む実挙動の診断には、過度なmaskが原因調査を妨げる。一方、同じ情報をCI成果物やrelease telemetryへ
送ると漏洩になるため、build modeと送信先の境界を曖昧にできない。

## 決定

Talkerは`kDebugMode`だけで有効化し、認証headerを含む詳細をconsoleと上限付きin-memory historyへ記録できるものとする。
exportと外部転送は行わない。profile／releaseはTalkerを無効化し、Crashlytics adapterへ渡すerror、context、breadcrumbを
非機密な型付き情報へ正規化する。CI debug testはstubと非機密fixtureを使用する。

## 却下案

- debugでも一律maskする案は、ローカルAPI診断の要求を満たさない。
- 追加のruntime logging flagは、`kDebugMode`との組み合わせとrelease混入経路を増やす。

## 帰結

- 開発端末のconsole／memoryは機密データとして扱い、共有・添付しない運用が必要になる。
- Viewへlogger呼び出しを散在させず、HTTP、Provider、Routerと意味のある境界イベントを共通層で収集する。
- releaseでは詳細payloadを失う代わりに、分類、技術ID、flavor、version等で追跡する。

## 検証

- debugで必要なHTTP／Provider／Router／isolate情報が出ることをtestまたは診断実行で確認する。
- 初回導入時と依存・初期化変更時にrelease成果物とtelemetry payloadを検査する。

## 再評価条件

- 開発データに個人情報が含まれる、ログexportが必要になる、remote debug loggingを導入する場合。

