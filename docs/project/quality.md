# 品質基盤と移行状況

この文書はこのリポジトリの採用設定と固有の制約を定める。共通の設計方針は[設計・開発ガイド](../guidelines/README.md)、文書全体の入口は[concept.md](../concept.md)を参照する。

## 採用方針と実装の差

画面独立性、責務別Storeの配置、Interface境界、共通通信の要求集約は採用済みの方針である。今回の文書再編ではアプリコードやlintを移行しておらず、実装適合性は未検証とする。

- `no_direct_repository_provider_read_in_screen`は旧方針に基づき、Screen ViewModelのRepositoryアクセスも禁止している。
- state owner配置のvalidatorは`stores/<responsibility>`をまだ許可していない。
- dart_code_linterの依存・設定と、採用ルールに対する既存違反の修正は未実施である。
- 新方針を実装する変更では、Viewの直接アクセス禁止を残してViewModel／Storeを許可し、配置検査とrule testを更新して`mise run architecture:validate`を通す。

既存チェックが成功しても、新方針の実装・検証が完了した証拠にはしない。ADR 0088〜0093は方針の変更履歴として保持する。

## テストと品質

テストの設計と静的解析の選定基準は[テスト・品質設計](../guidelines/quality.md)に従う。このプロジェクトはdart_code_linterを追加する方針を採用した。ルールは設計指針から定義し、既存違反は修正を基本とする。具体的な依存・設定の追加は未実施である（ADR 0093）。

- Widgetbookの代表Goldenは開発ホストOSごとに基準画像を分け、macOSとLinuxの双方で同じtest matrixを画素単位で比較する。基準画像がないOSでは明示的に失敗させる。更新taskは実行中のOSの画像だけを再生成し、Flutter更新時は各OSで差分を確認する。OS差を吸収するための一律の許容差やGoldenの黙示的なskipは設けない。
- Store、ViewModel、Repository の unit test
- 主要画面と状態遷移の widget test
- API、認証、画像認識スタブの contract test
- Flutter SDKの`integration_test`をE2E／integration testの基礎とし、app bootstrapとnative操作を必要としない主要smoke flowはFlutter標準toolingだけでも実行可能にする。
- Patrolは`integration_test`を補完するnative E2E層として使用し、iOS／Androidの権限、認証WebView、通知、background復帰、camera／audio割り込み等のネイティブ連携を検証する。Patrol固有Bindingと起動処理を業務app構築処理から分離する。
- 開発中の AI エージェントによる探索、smoke test、画面操作、スクリーンショット、ログ確認には Marionette／Marionette MCP を使用する。
- Patrol テストの実行、監視、スクリーンショット、native tree の確認を AI エージェントから行うため、Patrol MCP も利用する。
- `marionette_mcp` と `patrol_mcp` はアプリの依存へ含めず、利用する開発者が各自の環境へ global に導入し、使用する AI ツールへ MCP server として登録する。
- Marionette MCP の実行結果だけを品質ゲートとせず、継続的に保証する重要フローは Patrol のテストとしてコード化する。
- MarionetteBinding と Patrol／integration test の Binding は同一プロセスで併用せず、アプリ構築処理を共通化した上で起動経路を分離する。
- 主要画面に加え、動的な表示項目、入力項目、ボタン等のアクション項目の全要素へ、安定した Key と Semantics.identifier を明示的に付与する。lazy listの各row内に同種の項目が反復する場合も省略しない。Key から Semantics.identifier への自動変換は前提としない。
- Semantics.identifier は表示内容や状態によって変化させず、非局在化・非機密の固定値とする。個人情報、認証情報、画像認識結果などの動的な業務データを識別子へ含めない。
- 動的な表示内容は固定の Semantics.identifier と Semantics.label／value を組み合わせて表現する。checked、selected、enabled などの標準プロパティも使用し、画面読み上げと自動テストの双方から状態を確認できるようにする。
- Semantics.liveRegion は、画像認識完了やエラーなど利用者へ通知すべき意味のある状態遷移に限定する。音声の再生位置、タイマー、カメラ解析途中の値など、頻繁に更新される情報へ無条件には適用しない。
- 共有 Widget は必要に応じて automation ID を受け取り、内部で Key と Semantics.identifier の両方へ反映できる構成とする。標準 Widget が持つロール、操作、読み上げ情報を維持し、自動操作を表示文言や座標へ過度に依存させない。
- 装飾目的だけの要素と自動操作・状態観測の対象にならない固定文言には識別子を付与しない。widget testでは、各画面の動的表示、入力、アクションの識別子が網羅され、意図しない重複がないことを検証する。
- 自動テストから検証可能にする範囲は、すべての動的表示、入力、アクションに加え、現在の画面、非同期処理の状態、エラー状態を基本とする。細かなレイアウト、装飾、内部の途中計算値まで Semantics で公開しない。
- 主要画面には画面を一意に識別できる固定の識別子を設け、画面遷移、ダイアログの表示・終了、ローディング表示の終了、要素の非表示・非活性も検証可能にする。
- 非同期処理は固定時間の待機へ依存せず、idle、loading、processing、completed、failed、cancelled などの有限な状態を Semantics.value 等から待機・検証できる構成とする。
- バリデーション、通信失敗、認証期限切れ、権限拒否などのエラーは、ローカライズされた表示文言だけに依存せず、種類を安定して判別可能にする。
- 保存、送信、ログアウト、スキャン確定などの副作用は、画面上の結果に加えて unit test／integration test で Repository や API への要求を検証する。権限ダイアログ、WebView、background 復帰、カメラ、音声割り込みなどのネイティブ連携は Patrol で検証する。
- Semantics の付与漏れはレビューだけに依存せず、共有 Widget の API 制約、Analyzer Plugin、widget test の順で可能な限り機械的に検出する。
- 入力用、アクション用、動的表示用の共有 Widget は automation ID を必須引数とし、コンパイル時に指定漏れを防ぐ。識別子は型付きの共通カタログから選択し、画面ごとの文字列リテラルや業務値を含む動的生成を避ける。反復rowでは各項目instanceへidentifierを付与し、動的な内容はlabel／valueで表現する。
- Dart の公式 Analyzer Plugin をプロジェクト内で管理し、UI 層からの未許可な生の操作 Widget の使用、automation ID の欠落、識別子への文字列補間などを検出対象とする。例外を認める場合は ignore と理由をコード上へ明記する。
- `riverpod_lint`を新しい公式Analyzer Plugin形式で導入し、family parameter、scoped providerのdependencies、providerの誤用を`flutter analyze`とIDEで検出する。Riverpod本体、annotation、generator、lintの互換versionを一組として更新する。
- Analyzer だけでは判断できない識別子の重複、実際の Semantics tree への反映、重要な状態の存在は widget test で検証し、`flutter analyze` とテストを pre-push／CI の品質ゲートに含める。
- `mise run architecture:validate`を依存グラフ、repository構造、生成規約、公式Analyzer Pluginのrule test／workspace解析の統合入口とし、機械判定できる層越境とstate graphの複製入口をpre-push／CI相当の品質ゲートに含める。Dartの規約は`tools/architecture_lints`で解決済みASTと型・参照情報を使って検査し、IDEと`mise run analyze`にも同じ診断を表示する。`architecture:lints`はrule testと解析、`architecture:lints:test`はrule testだけの部分実行入口とする。repository全体の構造・依存グラフは既存validatorが所有し、scopeやstateの意味の妥当性はsemantic reviewと動作テストで確認する。
- Review Skill には、新規画面の画面識別子、主要操作、重要な表示値、非同期状態、エラー状態の網羅と、lint 抑制理由の妥当性を確認するチェックリストを持たせる。Review Skill は機械検査を補完するものとし、唯一の品質ゲートにはしない。
- Web build と主要画面の smoke test
- オフライン、復帰、認証期限切れ、強制更新、OTA patch 適用のシナリオテスト
- Flutter DevTools と実機プロファイルによるフレーム落ち、メモリ、起動時間の継続計測
- 性能検証はiOS／Androidごとに、対象端末区分、build mode、測定条件、合否への利用可否を定義する。Simulator／emulatorおよびdebug modeの結果は診断証拠として扱い、実機profile／releaseの合否基準を代替しない。
- 性能計測の成果物にはplatform、端末区分とID、OS version、build mode、flavor、revision、mock service、schema version、期待／取得sample数を記録する。実行processの成功終了と完全な成果物の検証をともに満たした場合だけ計測成功とし、部分成果物や必要metricが0件のsampleは失敗または判定不能として明示する。
- FrameTiming等のruntime metricは、測定window、callbackのdrain、idle／control条件を含めて妥当性を確認する。harnessの描画負荷やemulator固有負荷が支配的な場合は、HTTP処理等の対象処理へjankやblockを帰属させない。
