# ADR 0095: Auth0 Flutter 3系に合わせたAndroid API 26の最低対応

- Status: Accepted
- Date: 2026-11-01
- Supersedes: Androidの最低対応をFlutterの既定値へ委ねる設定

## 文脈

依存の最新版更新により、Auth0 Flutterを2.6.2から3.1.0へ更新する。
3.1.0に同梱された`V3_MIGRATION_GUIDE.md`と`android/build.gradle`はAndroidの最低値としてAPI 26（Android 8.0）を要求する。
アプリが参照していたFlutter 3.47.8の既定値はAPI 24であり、更新後のplugin要件を満たさない。

## 決定

`android/app/build.gradle.kts`の`defaultConfig.minSdk`を26へ明示的に設定し、すべてのFlavorへ適用する。
最低対応OSをAndroid 8.0へ変更し、Android 7系以前を対象外とする。
iOSの最低対応は既存の15.0を維持する。共通ガイドの方針には具体的なOS値を追加せず、適用文書へ記録する。

根拠は[Auth0 Flutter 3.1.0の公式配布package](https://pub.dev/api/archives/auth0_flutter-3.1.0.tar.gz)に含まれる移行ガイド、Android Gradle設定、Swift Package設定とする。
Swift Package設定のiOS最低値は15.0であり、既存のXcode設定と一致する。

## 却下案

- Flutterの既定値に委ねる案。現在の既定値ではpluginの最低要件を満たせない。
- manifestのoverrideで低いAPIへ強制的に対応させる案。pluginの対応範囲を下回る実行環境を保証できない。
- iOSの最低対応も同時に引き上げる案。既存の15.0が更新後の最低要件を満たすため、追加の引上げは行わない。

## 帰結

Android 7系以前の端末では更新後のアプリを利用できない。
Android 8.0以上への対応は、設定の一致に加えて認証のライフサイクルと対象端末での動作確認を必要とする。
iOSの対応範囲は維持し、macOS向けアプリは既存方針どおり対象に含めない。

## 検証

package内の最低OS設定、アプリの共通`minSdk`、既存Xcode設定の15.0を照合した。

### 確認済みの範囲

Android API 36のPixel 6エミュレータで、dev Flavorのdebugビルド、インストール、起動が成功した。
認証用Custom Tabの表示、閉じる操作による取消、アプリのSign in画面への復帰、再試行によるCustom Tabの再表示を確認した。
再取消後にホームへ移動し、アプリの正規Activityへ戻るとSign in画面が表示されることも確認した。
これはエミュレータのdebug環境での確認であり、実機やreleaseの検証には代えない。

### 残る検証

実際の認証ログイン、実機、releaseでの動作は未検証である。
SDK更新後の署名付き認証、資格情報の更新・消去、復帰・プロセス終了を対象端末で確認する。
権限、Privacy Manifest、native binaryとrelease sizeへの影響もnative環境で確認する。

iOSの2つの`Package.resolved`にはAuth0.swift 2.24.1とJWTDecode 3.3.0が残っている。
更新後のpluginが要求するAuth0.swift 3.2.0とJWTDecode 4.0.0に合わせ、macOSでSPM依存を再解決する必要がある。
Linux環境ではこの再解決とiOSのビルドを実施していない。

## 再評価条件

Auth0またはFlutterが最低対応OSを変更する、対象端末の要件が変わる、またはnative依存の解決・実機検証で互換性の問題が見つかった場合。
