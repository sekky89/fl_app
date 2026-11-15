# Gauge 日本語シナリオ PoC

Gauge の日本語ステップから、既存の Flutter widget test を実行する最小構成。
自由文を AI が解釈する方式ではなく、`tests/startup.ts` に登録した文が実行対象となる。
各ステップは独立した一連の操作・検証であり、別ステップと画面状態を共有しない。

## 実行

リポジトリの通常の Flutter 依存解決・生成を済ませ、ルートから実行する。

```text
mise install
mise run install:gauge
mise run test:gauge
```

ステップと補助処理は TypeScript で管理する。Gauge の `ts` plugin と npm の
`gauge-ts` はともに 0.5.1 に固定し、`manifest.json` の `Language` は `ts` とする。
`gauge-ts` / `ts-node` が TypeScript ソースを読み込み、`@Step` と各 hook の
デコレーターを実行する。JavaScript の事前生成は不要。
`gauge-ts` が対応する TypeScript 5.9.3 と ts-node 10.9.2 を固定して使用する。

`mise run check:gauge` で strict な型チェックを行う。
`test:gauge`、`test:gauge:appium`、`install:appium` は実行前にこのチェックを行う。
`env/default/ts.properties` は `STEP_IMPL_DIR = tests`、device 環境は
`STEP_IMPL_DIR = device-tests` を指定し、ホスト実行時に Appium の hook を読み込まない。
ランナーの起動にはプロジェクト内の依存を `GAUGE_TS_PACKAGE_RUNNER = bun` で使う。
plugin はリポジトリ内の無視対象 `.mise/gauge` に配置する。
シナリオは `specs/startup.spec`、既存の操作・画面検証は
`test/ui/startup/startup_failure_test.dart` にある。
Flutter の終了コードと machine reporter の対象テスト完了・非 skip・全体完了を確認し、
未実行、失敗、タイムアウト、部分出力を成功にしない。

## 画面キャプチャ

`mise run test:gauge` は `build/gauge/evidence/run-*/` に実行ごとの証跡を保存する。
`index.html` で画像と結果を一覧でき、`manifest.json` に開始・終了日時、実行環境、
Git revision、dirty 状態、tracked diff の SHA-256 を記録する。
差分ハッシュは未追跡ファイルの内容を含まないため、完全なソースのアーカイブではない。

- 一時エラー画面、再試行後のログイン画面、不正設定のエラー画面を PNG 保存する。
- 検証処理が例外を投げたときは、その時点の画面を `failure.png` の接尾辞で追加保存する。
- 各シナリオに Flutter の実行ログを保存し、失敗時も一覧とメタデータを残す。
- 成功には期待枚数、PNG のチャンク・CRC・圧縮データの検証を必要とする。

撮影は Gauge が明示した出力先があるときだけ有効。通常の widget test では画像を保存しない。
描画前のクラッシュ、撮影自体の失敗、プロセス強制終了では失敗画面を取得できない場合がある。
ホスト上の Flutter 描画を撮影しており、OS の権限ダイアログや動画は対象外。

## Appium / iOS Simulator

ホスト版とは別に、実アプリを Appium XCUITest で操作する任意の PoC を提供する。
既存の integration_test / Patrol の品質ゲートを置き換えない。

```text
mise install
mise run install:gauge
mise run install:appium
FNOX_PROFILE=dev mise run build:ios --simulator --debug
```

macOS / Xcode が必要。`Gauge Appium` で始まる名前の専用 Simulator を作成・起動し、
`FNOX_PROFILE=dev`、`GAUGE_IOS_UDID`、`GAUGE_IOS_APP` を実行環境に設定して
`mise run test:gauge:appium` を実行する。
`GAUGE_IOS_APP` は上記ビルドで生成した `.app` の絶対パス。
既存の `mise → fnox dev → native 値検証 → Envied → Flutter build` を使用し、
アプリの起動処理や認証サービスは差し替えない。Simulator debug ビルドは署名不要だが、
既存の dev 構成検証では `APPLE_TEAM_ID` が必要。

シナリオは認証キャンセル、識別子 `screen.login` / `login.submit` の確認、
ログイン開始、再度キャンセル、ログイン画面の再確認を同じ Appium セッションで行う。
新しい専用 Simulator を使い、保存された資格情報のない状態を前提とする。
OS 認証ダイアログは Auth0 の許可であることを確認して承認し、ブラウザの閉じる操作と分ける。
パスワード入力、業務データ更新は行わない。

`build/gauge/appium/run-*/` に各ステップの PNG、accessibility XML、全体の MP4、
実行ログ、一覧 HTML と manifest を保存する。動画は FFprobe のフレーム取得と
FFmpeg の全体デコードが成功した場合だけ有効とする。Appium はローカルの実行固有 URL で
起動・識別し、この実行が所有するセッションとサーバーだけ終了する。
動画取得には Simulator 標準の `simctl io recordVideo` を使用する。
Appium の `startRecordingScreen` はこの環境で MJPEG 取得がタイムアウトしたため使用しない。
端末認証画面が表示されたことが Simulator から認証先へ到達した証拠となる。
画面・ログ・XML は開発用データとしてローカルで管理し、外部へ自動送信しない。

## プラットフォーム別の検証区分

| 対象 | 端末区分 | mode | 用途 |
| --- | --- | --- | --- |
| 今回の PoC | 開発ホストの widget test | flutter_tester / debug | シナリオ連携と画面の復旧動作の診断 |
| iOS | iPhone 17 Simulator / iOS 27.0 | debug / dev | Appium の認証往復・識別子操作・PNG・動画を診断検証。実機品質の判定には使用不可 |
| Android | emulator | debug | 未実装・未検証 |
| iOS | 実機 | profile / release | 未実装・未検証。リリース判定には使用不可 |
| Android | 実機 | profile / release | 未実装・未検証。リリース判定には使用不可 |

ホスト版は fixture で起動設定を差し替えるため flavor、fnox、実サーバー、端末は使用しない。
Appium 版は dev ビルドと実際の Auth0 画面を使用する。Android と実機は未検証。

## 検証記録（2026-11-01）

- Appium 3.9.0 / XCUITest 12.22.8 / WebdriverIO 10.1.0 / Xcode 27.2。
- 初回は Appium 接続後の MJPEG 録画開始でタイムアウト。失敗として保存。
- Simulator 標準録画へ切替後、OS の要素名「閉じる」とラベル「キャンセル」の相違により
  キャンセル操作が失敗。PNG・XML・約 63 秒の動画を保存し、原因を特定。
- ラベルによる選択に修正し、同一セッションの 5 ステップが成功。
  実行全体は約 39 秒（初回ビルド・依存導入を含まない）。PNG 5 枚と動画を保存・検証。
- 再実行時に前回のログイン画面が残り、起動時の認証待ちが失敗したため、
  シナリオ開始前だけアプリを終了・再起動するよう修正。
  修正後は 5 ステップ、PNG 5 枚、動画の検証が約 24 秒で成功。
- 繰り返し時に OS の許可ダイアログとブラウザの「キャンセル」が競合し復帰確認が失敗。
  自動承認を廃止し、Auth0 許可と `TopBrowserBar` 内のキャンセルを別々に扱い、
  キャンセル後のログイン画面表示も待つよう修正。修正後は約 34 秒で成功。
  続く再実行も約 26 秒で成功し、2 回連続の成功と各回の PNG 5 枚・動画を確認。
- 業務ログイン、データ更新、Android、物理端末、profile / release は対象外。

## TypeScript 移行の検証（2026-11-01）

- ホスト・Appium のステップと補助処理を TypeScript 化。日本語 `.spec` は維持。
- `mise run check:gauge` の型チェック成功。
- gauge-ts 0.5.1 で `mise run test:gauge` が 2 シナリオ成功、skip なし。
  Linux / host widget test / debug / fixture の診断証拠として、3 枚の PNG と完了 manifest を確認。
- device 環境の `gauge validate` で Appium シナリオのステップ解決成功。
  端末操作や hook の実行を確認するものではない。
- iOS Simulator / Appium と実機は未検証。
  上記の Simulator 成功記録は移行前の JavaScript 版に対するもの。
