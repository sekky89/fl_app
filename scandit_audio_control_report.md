# Scandit スキャン中の音声制御とフリーズ対策レポート

作成日: 2026-07-19  
対象: Flutter（iOS／Android）、Scandit Smart Data Capture SDK、短い効果音・読み上げ・業務音声

> 本資料は論点整理のための初版である。性能、信頼性、監視、端末範囲などの非機能要件は候補を記録するに留め、目標値、優先度、計測環境、合否判定は別途詳細設計で確定する。

## 1. 結論

Scandit によるカメラ解析と音声再生を同時に行うこと自体は、直ちに iOS の hang や Android の ANR を引き起こすものではない。

主なリスクは、認識コールバックを起点として以下が集中し、Flutter UI isolate または各 OS のメインスレッドを占有することである。

- 音声プレイヤーの初期化・破棄
- 音源の読み込み・デコード・初回バッファ生成
- iOS の `AVAudioSession` 設定・有効化・出力経路変更
- 同じ認識結果に対する音声の多重再生
- ViewModel の状態更新、画面遷移、API 呼び出し
- スキャン SDK と音声処理の間で発生する platform channel／ネイティブ呼び出し

iOS で観測されている約 250 ms のメインスレッド停止は、ユーザーが認識できる明確な hang／hitch である。Apple は、単発操作に対する同期メインスレッド処理を概ね 100 ms 未満、連続操作中は1画面更新周期（60 Hz なら約16.7 ms、120 Hz なら約8.3 ms）未満にする目安を示している。

Android の入力イベント ANR は標準で約5秒が目安であるため、250 msの単発停止だけで通常はANRにならない。ただし60 Hzで約15フレームを失うため、深刻なjankとして知覚される。短い停止でも連続・累積すればANRリスクを高める。

## 2. 対象範囲

本レポートは、次の2種類の音声を区別して扱う。

1. 読み取り成功・失敗を知らせる短いビープ音／振動
2. 読み上げ、ガイダンス、動画音声など、再生時間の長い業務音声

短いフィードバックには Scandit SDK の `Feedback`／各 Capture Mode の feedback 設定を第一候補とする。長い音声、キュー制御、読み上げ、バックグラウンド再生などはアプリ側の音声サービスで管理する。

Scandit の API 名や挙動は採用バージョンと Capture Mode によって異なるため、実装時には固定した SDK バージョンのドキュメントで再確認する。

## 3. OSの検出基準との関係

### 3.1 iOS

- 100 msを超えるメインスレッド停止は、操作遅延として認識されやすい。
- Instruments の Hangs／Time Profiler／Hitchesで、開発中の短い停止も調査できる。
- Xcode OrganizerやMetricKitなど、本番環境の収集条件は開発ツールや監視SDKの判定条件と同一ではない。
- したがって「OSの重大なhang reportに載らない」ことは「性能上問題がない」ことを意味しない。
- Sentry、New Relicなどの監視製品では独自のfreeze閾値を持つため、250 msでもイベント化される可能性がある。

### 3.2 Android

- foregroundのinput dispatch ANRは、標準ではメインスレッドが入力へ約5秒応答できない場合に発生する。
- 250 msの停止は通常ANRではないが、フレーム落ちと入力遅延になる。
- 音声初期化、Binder呼び出し、ロック待ち、GC、画面更新が重なると停止時間が延びる可能性がある。
- 端末メーカー、OSバージョン、負荷状況による差を考慮し、低性能端末を含む実機で評価する。

## 4. 想定される障害シナリオ

### 4.1 連続認識による多重再生

Scanditのセッション更新は継続的なフレーム処理に伴って通知される。認識値を受け取るたびに音声再生すると、同じコードに対して再生要求が連続する可能性がある。

結果として、プレイヤー生成、音源ロード、ViewModel更新が短時間に積み上がる。読み取りが確定した時点でCapture Modeを無効化するか、重複排除・debounce・状態ガードを適用する。

### 4.2 初回再生だけ遅い

初回の `play()` に以下が集中すると、初回だけ大きな停止が発生する。

- plugin登録後の初回platform channel呼び出し
- 音声エンジン／プレイヤーの生成
- `AVAudioSession` の設定と有効化
- asset読み込み
- 圧縮音源のデコード
- Bluetoothなど音声出力経路の確定

この場合、再生の直前ではなく、スキャン画面の準備段階で安全に初期化・preloadする。

### 4.3 毎回の破棄と再生成

ビープ音のたびに `stop()`、`dispose()`、新規プレイヤー生成を行うと、準備済み状態が失われる。短い効果音ではプレイヤーまたはサウンドプールを画面・セッション単位で再利用する。

### 4.4 AudioSessionの競合

スキャン中に別機能の読み上げ、通話、動画、録音が動作すると、iOSのAudioSession category／mode／optionsの変更やactivate／deactivateが競合し得る。

AudioSessionの所有権を単一サービスへ集約し、各画面やpluginが個別に設定しない。割り込み、route change、Bluetooth、マナーモード、他アプリ音声とのmix方針を要件化する。

### 4.5 UI更新との同時実行

認識直後に大規模な状態更新、画面遷移、リスト構築、APIレスポンスのデコードを同時に開始すると、音声だけが原因に見えても実際には複合負荷になり得る。

認識コールバックでは結果の正規化とイベント通知に留め、重い業務処理を分離する。Dart isolateへ移しても、音声pluginのiOS側処理がmain threadで同期実行されていれば解消しない。

## 5. 推奨制御モデル

スキャンと音声の調停をWidgetへ直接実装せず、ViewModelから利用する専用Coordinatorへ集約する。

```text
Scandit listener
    -> ScanCoordinator（重複排除・状態遷移・Capture停止）
        -> ViewModel（業務状態の更新）
        -> ScanFeedbackPort（短い成功音・振動）
        -> AudioPlaybackPort（読み上げ・長い音声）
```

推奨する状態は以下とする。

- `initializing`: カメラ、Capture Mode、フィードバックの準備中
- `scanning`: 認識を受け付ける
- `handlingResult`: 読み取り確定後。追加認識を受け付けない
- `playingGuidance`: 必要な場合のみ長い音声を再生中
- `paused`: 画面非表示、割り込み、権限問題などで一時停止
- `disposed`: リスナー、カメラ、音声資源を解放済み

`scanning` 以外で到着した認識結果は原則破棄する。読み取り確定時の基本順序は次とする。

1. 原子的な状態ガードで最初の有効な結果だけを受理する。
2. Capture Modeを無効化し、追加認識を停止する。
3. 認識値を正規化してViewModelへ通知する。
4. 成功フィードバックを一度だけ発行する。
5. 必要な業務処理を開始する。
6. 業務要件に応じて、明示操作または一定条件でスキャンを再開する。

カメラ自体の停止は再開コストが大きい可能性があるため、短い結果処理ではまずCapture Modeの無効化を検討し、画面離脱・background移行・長時間停止時にCameraを停止する。採用するScanditモードの推奨ライフサイクルに従う。

## 6. 音声方式の選択

| 用途 | 第一候補 | 理由・注意点 |
|---|---|---|
| 標準的な成功音・振動 | Scanditの組み込みfeedback | スキャン用途として提供される。Capture Modeによって自動／手動発行が異なる |
| 独自の短い効果音 | 事前ロード可能な軽量プレイヤー／sound pool | インスタンスを再利用し、同時発音数を制限する |
| 読み上げ・ガイダンス | アプリ共通Audio Service | キュー、キャンセル、割り込み、優先順位を一元管理する |
| バックグラウンド音声 | OSのメディア機能に対応したプレイヤー | 通知、ロック画面、AudioSession、foreground service等が必要になる |
| 無音環境でも必要な通知 | 振動・haptics・画面表示との併用 | 音量、マナーモード、端末能力により音や振動が出ない場合を考慮する |

ScanditのFlutter SDKは、音と振動をまとめた `Feedback`、既定のビープ音、既定の振動を提供する。また一部Capture Modeには成功時feedbackの設定がある。たとえばLabel Captureでは、業務上有効な結果と判断した後にCaptureを無効化し、`Feedback.defaultFeedback.emit()`を呼ぶ例が公式資料に示されている。

組み込みfeedbackの利用だけで性能問題が必ず解消するとは限らない。現在の外部音声pluginと同一条件で比較計測し、メインスレッド時間、初回遅延、連続実行時の挙動を確認して選定する。

## 7. 実装上のルール

- 成功音は「認識通知」ではなく「業務上の読み取り確定」に対して一度だけ鳴らす。
- 認識値、symbology、セッションIDなどを用いて重複を排除する。
- 音声の多重再生方針を `drop`、`restart`、`queue` のいずれかとして用途ごとに明示する。
- 短い成功音の既定方針は `drop` とし、再生中の同一音を重ねない。
- プレイヤー、音源、AudioSessionは事前準備し、再生直前に初期化を集中させない。
- `AVAudioSession` はアプリ共通サービスで設定し、再生ごとのactivate／deactivateを避ける。
- 音源はローカルassetを基本とし、短い効果音にネットワーク取得を使わない。
- 音源形式は実機比較で決める。ファイルサイズだけでなく、初回デコード時間とメモリ使用量を評価する。
- 画面離脱・background移行時にはCaptureと不要な音声を停止し、リスナーを解除する。
- foreground復帰時は権限、カメラ状態、AudioSession、Coordinator状態を確認してから再開する。
- raw camera frameをDart側へ継続転送せず、原則として認識結果だけを扱う。
- pluginやSDKの非同期APIであっても、内部のネイティブmain thread処理が非同期とは限らないものとして計測する。

## 8. 計測・切り分け手順

### 8.1 計測点

最低限、以下へ同じ相関IDを持つ計測点を入れる。

- Scandit listenerの開始・終了
- 重複判定の開始・終了
- Capture無効化要求の開始・完了
- ViewModelへのイベント通知
- 音声再生API呼び出しの開始・戻り
- iOSネイティブ側のAudioSession設定、player準備、再生開始
- Androidネイティブ側のplayer準備、再生開始
- 次のFlutter frame描画完了

Dart側はTimeline event、iOS側は`os_signpost`、Android側はsystem traceで対応付ける。ログ時刻だけではスレッド占有時間と非同期待機を区別しにくいため、トレースを優先する。

### 8.2 iOS

- Release／Profile相当の実機buildで再現する。
- InstrumentsのHangs、Time Profiler、Hitchesを使用する。
- 250 ms区間のmain thread call treeを確認する。
- `AVAudioSession.setCategory`、`setActive`、player生成、asset読み込み、デコード、platform channel待ちを分離して測る。
- 初回とwarm状態、speakerとBluetooth、マナーモード、他アプリ音声との共存を比較する。
- 必要に応じてMetricKit／Xcode Organizerと監視SDKの本番データを併用する。

### 8.3 Android

- Android Studio Profiler／Perfetto、Play ConsoleのAndroid vitalsを使用する。
- main thread、Binder待ち、GC、player初期化、Flutter frame時間を確認する。
- ANR traceでは、ANR発生時点だけでなく直前の負荷と他スレッドが保持するlockを確認する。
- 低性能端末、メーカー差、Bluetooth接続状態を含めて比較する。

### 8.4 比較ケース

1. スキャンのみ
2. スキャン＋Scandit既定feedback
3. スキャン＋現在の音声plugin（cold）
4. スキャン＋現在の音声plugin（preload／warm）
5. 音声のみ
6. スキャン＋音声＋ViewModel更新／画面遷移
7. 高頻度の重複認識

各ケースは同一端末、同一音源、同一build modeで複数回測定し、平均値だけでなくp95／p99と最大値を残す。

## 9. 非機能要件の候補（詳細は別途検討）

PoCまたは既存アプリで検討対象となる項目を以下に記録する。現時点では合格基準ではなく、数値も比較・検証を始めるための候補値とする。

- 読み取り確定からfeedback要求まで、同期処理を最小化する。
- iOSの読み取り・音声開始に伴うmain threadの連続占有を100 ms未満にし、可能なら1 frame予算へ近づける。
- Flutter UI isolateで16.7 msを超えるframeを継続的に発生させない。
- 同一結果の重複feedbackを発生させない。
- 連続100回のスキャン・feedback試験でクラッシュ、デッドロック、資源増加、多重再生を発生させない。
- background／foreground、画面往復、権限変更、音声割り込み後に正しい状態へ復帰する。
- AndroidでANRを発生させず、Play Consoleの過剰なANR率・slow frame指標を悪化させない。

別途、対象端末、最低OS、測定回数、パーセンタイル、監視SDKの判定閾値、許容する音声遅延、バッテリー・発熱・メモリの扱いを決定する。

## 10. 既存の250 ms停止に対する調査優先順位

1. 250 msがDart UI isolateかiOS main threadかをトレースで確定する。
2. 音声を無効化したスキャンと、スキャンを無効化した音声を比較する。
3. cold再生と2回目以降を比較する。
4. プレイヤーを事前生成・preloadした場合を比較する。
5. `AVAudioSession` 設定・有効化を再生経路から外して比較する。
6. Scandit組み込みfeedbackと現在の音声pluginを比較する。
7. 認識直後のViewModel更新・画面遷移・API処理を一時的に外して比較する。
8. 端末、OS、出力経路、音源形式を変えて再現範囲を確定する。

最初に音声ライブラリを置き換えるのではなく、250 ms区間のcall stackを特定してから対策を選ぶ。原因がAudioSessionや出力経路変更にある場合、ライブラリを変更しても同じOS処理を通り再発する可能性がある。

## 11. 参考資料

- [Scandit Flutter SDK: Feedback API](https://docs.scandit.com/data-capture-sdk/flutter/core/api/feedback.html)
- [Scandit Flutter SDK: Label Capture Get Started（Capture停止とfeedbackの例）](https://docs.scandit.com/sdks/flutter/label-capture/get-started/)
- [Apple: Improving app responsiveness](https://developer.apple.com/documentation/xcode/improving-app-responsiveness)
- [Apple: Getting started with hang analysis](https://developer.apple.com/tutorials/Instruments/getting-started-with-hang-analysis)
- [Apple: MXAppResponsivenessMetric](https://developer.apple.com/documentation/metrickit/mxappresponsivenessmetric)
- [Android Developers: Diagnose and fix ANRs](https://developer.android.com/topic/performance/anrs/diagnose-and-fix-anrs)

## 12. 留意事項

本レポートの閾値はOS公式資料に基づく設計・調査上の目安であり、すべてのOSバージョン、端末、監視SDKに共通する固定判定値ではない。採用するScandit SDK、Flutter plugin、iOS／Androidのバージョンを固定したうえで、実機計測により最終判断する。
