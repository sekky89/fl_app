# 品質基盤と移行状況

この文書はこのリポジトリの採用設定と固有の制約を定める。共通の設計方針は[設計・開発ガイド](../guidelines/README.md)、文書全体の入口は[concept.md](../concept.md)を参照する。

## 採用方針と実装の差

画面独立性、責務別Storeの配置、Interface境界、共通通信の要求集約はコードへ反映済みである。
8業務の必須Flow Storeを廃止し、画面単位の取得・更新と型付きルーティング引数へ移行した。
重いロードや継続操作は責務別Storeへ分離した。
実装の適合性は変更に対応する解析・動作テスト・契約テストの結果から判断する。

- ViewのRepository直接利用を禁止し、Screen ViewModel／Storeの型付きRepository利用を許可する。
- state owner配置のvalidatorは`stores/<responsibility>`を許可する。
- dart_code_linterの採用ルールを設定し、検出・失敗終了とIDE／CLIの一致を検証する。
- 統合した品質確認は`mise run architecture:validate`を使用する。端末固有の動作は対象端末で別途検証する。

既存チェックが成功しても、新方針の実装・検証が完了した証拠にはしない。ADR 0088〜0093は方針の変更履歴として保持する。

## テストと品質

テストの設計と静的解析の選定基準は[テスト・品質設計](../guidelines/quality.md)に従う。このプロジェクトはdart_code_linter 4.4.4を使用する。ルールは設計指針から定義し、既存違反は修正を基本とする（ADR 0093）。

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
- バリデーション、通信失敗、認証期限切れ、権限拒否などのエラーはローカライズされた表示文言だけに依存せず、種類を安定して判別可能にする。
- 保存、送信、ログアウト、スキャン確定などの副作用は、画面上の結果に加えて unit test／integration test で Repository や API への要求を検証する。権限ダイアログ、WebView、background 復帰、カメラ、音声割り込みなどのネイティブ連携は Patrol で検証する。
- Semantics の付与漏れはレビューだけに依存せず、共有 Widget の API 制約、Analyzer Plugin、widget test の順で可能な限り機械的に検出する。
- 入力用、アクション用、動的表示用の共有 Widget は automation ID を必須引数とし、コンパイル時に指定漏れを防ぐ。識別子は型付きの共通カタログから選択し、画面ごとの文字列リテラルや業務値を含む動的生成を避ける。反復rowでは各項目instanceへidentifierを付与し、動的な内容はlabel／valueで表現する。
- Dart の公式 Analyzer Plugin をプロジェクト内で管理し、UI 層からの未許可な生の操作 Widget の使用、automation ID の欠落、識別子への文字列補間などを検出対象とする。例外を認める場合は ignore と理由をコード上へ明記する。
- `riverpod_lint`を新しい公式Analyzer Plugin形式で導入し、family parameter、scoped providerのdependencies、providerの誤用を`flutter analyze`とIDEで検出する。Riverpod本体、annotation、generator、lintの互換versionを一組として更新する。
- Analyzer だけでは判断できない識別子の重複、実際の Semantics tree への反映、重要な状態の存在は widget test で検証し、`flutter analyze` とテストを pre-push／CI の品質ゲートに含める。
- `mise run architecture:validate`を依存グラフ、repository構造、生成規約、公式Analyzer Pluginのrule test／workspace解析の統合コマンドとし、機械判定できる層越境とstate graphを複製する処理の検査をpre-push／CI相当の品質ゲートに含める。Dartの規約は`tools/architecture_lints`で解決済みASTと型・参照情報を使って検査し、IDEと`mise run analyze`にも同じ診断を表示する。`architecture:lints`はrule testと解析、`architecture:lints:test`はrule testだけの部分実行コマンドとする。repository全体の構造・依存グラフは既存validatorが所有し、scopeやstateの意味の妥当性はsemantic reviewと動作テストで確認する。
- Review Skill には新規画面の画面識別子、主要操作、重要な表示値、非同期状態、エラー状態の網羅と、lint 抑制理由の妥当性を確認するチェックリストを持たせる。Review Skill は機械検査を補完するものとし、唯一の品質ゲートにはしない。
- Web build と主要画面の smoke test
- オフライン、復帰、認証期限切れ、強制更新、OTA patch 適用のシナリオテスト
- Flutter DevTools と実機プロファイルによるフレーム落ち、メモリ、起動時間の継続計測
- 性能検証はiOS／Androidごとに、対象端末区分、build mode、測定条件、合否への利用可否を定義する。Simulator／emulatorおよびdebug modeの結果は診断証拠として扱い、実機profile／releaseの合否基準を代替しない。
- 性能計測の成果物にはplatform、端末区分とID、OS version、build mode、flavor、revision、mock service、schema version、期待／取得sample数を記録する。実行processの成功終了と完全な成果物の検証をともに満たした場合だけ計測成功とし、部分成果物や必要metricが0件のsampleは失敗または判定不能として明示する。
- FrameTiming等のruntime metricは、測定window、callbackのdrain、idle／control条件を含めて妥当性を確認する。harnessの描画負荷やemulator固有負荷が支配的な場合は、HTTP処理等の対象処理へjankやblockを帰属させない。

## Dart Code Linterの採用設定

DCLはVery Good Analysis、Dart formatter、Riverpod lint、独自architecture lintを補完する。
依存とAnalysis Server pluginを同じバージョンへ固定する。
採用時の依存解決ではAnalyzer 13.3.0を使用し、DCLの対応範囲である10以上15未満に収める。
SDKやpluginの更新時は、共存するpluginも含めて互換性を再確認する。

| 設計上の要求 | 採用ルール |
| --- | --- |
| 型付きの責務境界 | `avoid-dynamic`、`avoid-unrelated-type-assertions` |
| 独立した状態と網羅的な状態判断 | `avoid-global-state`、`avoid-missing-enum-constant-in-map`、`avoid-non-exhaustive-switch-on-sealed-classes` |
| 非同期完了と条件分岐の正しさ | `avoid-passing-async-when-sync-expected`、`avoid-cascade-after-if-null`、`no-equal-then-else` |
| 検証と例外の根拠 | `missing-test-assertion`、`prefer-commenting-analyzer-ignores` |
| 参照経路の一貫性 | `avoid-double-slash-imports` |
| Widgetのライフサイクル | `always-remove-listener`、`avoid-unnecessary-setstate`、`use-setstate-synchronously`、`avoid-non-configurable-callbacks-in-init-state` |
| 描画更新とリストの負荷 | `check-for-equals-in-render-object-setters`、`consistent-update-render-object`、`avoid-shrink-wrap-in-lists` |

同じ18ルールを`plugins.dart_code_linter.diagnostics`と`dart_code_linter.rules`へ記載し、重大度はすべてwarningとする。
`mise run analyze:dcl`はworkspaceの手書きDartソースを解析し、設定差異と違反のどちらでも失敗終了する。
`mise run analyze`は公式Analyzer pluginによる解析、DCL CLI、DCLの検出契約を順に検証する。
IDEは同じAnalysis Server plugin設定を使用する。設定変更後はAnalysis Serverを再起動する。

生成コードは既存のAnalyzer除外とDCLの`rules-exclude`へ同じ対象を指定する。
CLIの未使用コード解析は導入しない。生成コードからの参照、公開契約、外部からの利用を別途検証せず削除を判断しない。
複雑度の数値による強制上限は設けず、責務とテスト境界のレビューで分割を判断する。

| 採用しないルール群 | 理由と代替 |
| --- | --- |
| 整形、命名、単純な不要構文 | Dart formatterとVery Good Analysisが担当する。二重の書式基準を追加しない |
| collectionの無関係な型、未完了Future、例外の基本規約 | 既存AnalyzerとVery Good Analysisが担当する |
| Riverpodの利用、provider境界、層の越境 | Riverpod lintと独自architecture lintが担当する |
| 戻り値を無視する処理の一律禁止 | 変更系APIの補助的な戻り値やfluent APIも禁止してしまう。非同期完了は既存Future lint、業務結果の扱いは型付き契約と状態遷移テストで確認する |
| null assertionやlateの一律禁止、Widgetを返す関数の一律禁止 | 不変条件やライフサイクル、責務境界を一律の構文禁止へ置き換えない |
| 特定の未採用framework向けルール | 適用対象がないため有効化しない |

部分的なenum mapなど、契約上正しい例外には対象行と理由を明記する。
違反件数を減らすための全体除外やbaselineは設けない。
Interfaceが十分に狭いか、Fakeと本番実装が同じ契約を満たすかは、レビューと契約テストで確認する。

`mise run analyze:dcl:verify`は一時的な独立packageへ故意違反を作る。
CLIとAnalysis Serverの両方が同じ違反を検出して失敗終了し、生成ファイルを除外することを確認する。
結果はプロセスの終了値と完全な診断成果物から判断し、解析の起動だけを成功として扱わない。

設定の根拠は[DCLの公式package説明](https://pub.dev/packages/dart_code_linter)、
[公式ルール一覧](https://dcl.apps.bancolombia.com/docs/rules/)、
[公式CLI仕様](https://dcl.apps.bancolombia.com/docs/cli/analyze/)、
[DartのAnalyzer plugin仕様](https://dart.dev/tools/analyzer-plugins)を参照する。
