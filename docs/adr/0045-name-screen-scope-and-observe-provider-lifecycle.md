# ADR 0045: 画面寿命をScreenと呼び、Riverpodの破棄を直接確認する

- Status: Accepted
- Partially superseded by: ADR 0047（instance ID必須の決定）
- Date: 2026-09-27
- Clarifies: ADR 0043のPageという画面寿命の呼称

## 文脈

画面単位の寿命をPageと呼ぶ一方で、設計上はScreen Store／ViewModelを単位としている。Flutter／go_routerの`Page`型とも混同しやすい。また、フロー・画面の破棄時に呼ぶ独自のobserverは本番ではno-opで、テストでも実際のRiverpod providerの破棄ではなく通知を確認していた。

## 決定

アプリ固有の画面Widget、状態所有者、instance ID、ディレクトリ、寿命の呼称をScreenに統一する。Flutter／go_routerのAPI名は変更しない。フローと画面の終了はroute hostのlistener解除とRiverpodのauto-disposeで管理し、独自の破棄通知observerを置かない。型付きFlow／Screen instance IDは異なるroute instanceを分離するfamily keyとして維持する。

## 却下案

- Pageという呼称を残す案は、画面寿命の用語とframeworkの型を混在させる。
- 本番no-opの破棄observerを残す案は、実際のproviderの生存・破棄を保証しないテスト専用の経路を維持する。
- instance IDまで削除する案は、同じ画面を再訪・並行表示するときのprovider familyの分離を失う。

## 帰結

画面のimport、生成コード、routing、テスト、architecture validatorを改名する。テストは破棄通知の順序ではなく、画面pop・flow終了・logout・認証期限切れ後に実providerが存在しないことを確認する。

## 検証

- 生成コード、静的解析、architecture validator、business appとWidgetbookの関連テストを実行する。
- 画面を閉じたときにScreen providerだけ、フローを閉じたときにFlow／Screen providerが破棄されることを確認する。

## 再評価条件

Riverpodのprovider破棄以外に観測すべき実際のリソース寿命が現れた場合は、その所有者と検証方法を個別に設計する。
