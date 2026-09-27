# ADR 0048: Frameを共通枠とLoadingに限定する

- Status: Accepted
- Date: 2026-09-27
- Clarifies: ADR 0046の失敗表示の所有者

## 文脈

AppScreenFrameがAppScreenBodyState／AppScreenFailureを解釈すると、共通枠に業務の失敗状態と本文差し替えの責務が集まる。一方、InventoryFlowStoreは未知の例外まで通常の取得失敗へ変換し、Counting Screenには商品取得失敗から再試行する表示がなかった。

## 決定

- AppScreenFrameはchildをマウントしたまま共通枠と任意のLoading overlayを表示する。本文状態のsealed classと汎用失敗への差し替えを持たない。
- 取得・送信の通常の失敗はRepository契約の型付きエラーとしてFlow Store／ViewModelが保持し、Screenが失敗表示と明示的な再試行を構成する。
- Countingの商品取得失敗は選択済みの棚を保持して表示し、同じ棚の取得を再試行できる。
- 未知の例外はcatch-allで通常エラーへ変換しない。途中のLoadingを解除して直前の有効な状態に戻し、元の例外とstackを上位の報告経路へ伝播する。更新の結果が不明な場合は、同じ論理更新のoperation ID／idempotency keyを維持する。
- Flutter frameworkのbuild error表示と、Future／callbackの未処理エラー報告は別の境界である。非同期エラーは既存のPlatformDispatcher報告へ渡し、build error境界が通信失敗を捕捉すると仮定しない。

## 却下案

- Frameへさらに通信エラー分類と再試行policyを追加する案は、画面固有の責任を共通枠へ移す。
- すべての例外を再試行可能な失敗にする案は、プログラム上の不具合を隠す。
- 非同期通信をbuild error fallbackだけに任せる案は、非同期失敗を捕捉せず操作中表示も解消できない。

## 帰結

Frameの利用側は通常本文と失敗表示を明示して構成する。共通枠を変更せずに、各Screenが読み取りと更新の再試行条件を決定できる。未知例外は通常の業務状態に吸収されず、既存の観測経路へ到達する。

## 検証

Loading中の本文Element維持、本文・AppBar・footer操作の遮断、解除後の操作、取得失敗表示と再試行成功、未知の例外の伝播とLoading解除を確認する。既存の送信失敗とidempotent retryの契約を維持する。

## 再評価条件

業務継続が不可能な未知の例外について専用の復旧操作が必要となった場合、上位fallbackの最小の責務として設計する。
