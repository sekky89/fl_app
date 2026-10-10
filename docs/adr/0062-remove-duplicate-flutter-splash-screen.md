# ADR 0062: 専用のFlutter Splash画面を廃止する

- Status: Accepted
- Date: 2026-10-10
- Supersedes: ADR 0003とADR 0040の専用Splash画面・ルートに関する部分

## 文脈

`flutter_native_splash`がFlutterの最初のframeまで起動画面を表示する一方、アプリにも専用のSplash画面と固定の表示待機があった。起動処理には認証画面への移動や失敗時の再試行が必要だが、専用の装飾画面と待機はそのために必要ない。

## 決定

- `flutter_native_splash`によるNative Launch Screenは維持し、通常どおり最初のFlutter frameで終了する。
- Flutter側の初期ルートは既存の`/session-loading`とし、bootstrapと認証後のsession取得に同じ読み込み画面を使う。
- bootstrap失敗時だけ再試行・認証解除を備えた起動失敗画面を表示する。
- 専用のFlutter Splash画面、`/splash`ルート、表示時間を作る待機を削除する。

## 却下案

- 専用のFlutter Splash画面を維持すると、Native Launch Screenと重複する表示と固定待機が残る。
- 認証処理の間もNative Launch Screenを維持すると、再試行や認証解除を画面上で操作できない。

## 帰結

- 起動の進行は実際の非同期処理に従い、最低表示時間を持たない。
- Native Launch Screen終了後から認証画面またはMenuまでの間はFlutterの読み込み画面が表示される。
- 起動失敗時の操作と識別子は起動失敗画面の責務として維持する。

## 検証

- 起動成功、再試行可能な失敗、致命的な失敗、認証復元後の遷移をwidget・state testで確認する。
- 生成ルート、architecture validation、関連するFlutter testを実行する。

## 再評価条件

- 起動中に、読み込みと失敗時の操作以外の固有な表示要件が確定した場合。
