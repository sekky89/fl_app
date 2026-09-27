# Auth0 Flutter 2.6.2 の native 設定確認

## 対応状況（2026-09-23）

iOS Runner のすべての flavor／build configuration に `Runner.entitlements` を適用し、`webcredentials:$(AUTH0_DOMAIN)` を追加した。以下の「設定は確認できず」は調査時点の記録である。`xcodebuild -showBuildSettings` では、`fnox` と同じく process environment にある `AUTH0_DOMAIN` を Xcode build setting の参照から展開できることを確認した。署名済みアプリでの entitlement とログイン動作は未検証。

## 一次資料

- このリポジトリの `pubspec.lock` は `auth0_flutter` 2.6.2 を固定している。同梱の [公式 README](https://pub.dev/packages/auth0_flutter/versions/2.6.2)（ローカル: `/Users/sekky/.pub-cache/hosted/pub.dev/auth0_flutter-2.6.2/README.md`）を参照した。以下の行番号はローカルの同梱 README に対するもの。
- プラグイン同梱の `android/src/main/AndroidManifest.xml`（ローカル: `/Users/sekky/.pub-cache/hosted/pub.dev/auth0_flutter-2.6.2/android/src/main/AndroidManifest.xml`）。

## 結論と現状

| 項目 | 公式の要件 | リポジトリの現状 |
| --- | --- | --- |
| Android `auth0Domain` / `auth0Scheme` | Web 認証のリダイレクト用。README 176–200 行は `defaultConfig` の manifest placeholders を指定。プラグイン Manifest 8–18 行の `RedirectActivity` が `${auth0Domain}`・`${auth0Scheme}`・`${applicationId}` を URL マッチに使用する。Web 認証を使わなくても activity を除去しなければ値が必要（README 204–208 行）。 | `android/app/build.gradle.kts` 64–67 行で `AUTH0_DOMAIN` と `https` を設定している。`AUTH0_DOMAIN` は 7–11 行で環境変数から取得。`Auth0Client` は Web 認証の login/logout を使用しており、この native 設定は必要。 |
| Android HTTPS App Links | README 234–237 行は `auth0Scheme: "https"` には Android App Links の有効化が必要と記載。flavor ごとに異なる placeholder が必要な場合がある（241 行）。 | `https` を選択。対象ドメインの Digital Asset Links と Auth0 許可 URL を含めた実機 end-to-end 動作は今回未検証。 |
| iOS HTTPS callback | README 247–280 行は Universal Links を使う場合に Auth0 側 Team ID / App ID と Runner の Associated Domains `webcredentials:YOUR_AUTH0_DOMAIN` を設定し、Apple Team で署名する手順を示す。custom URL scheme を使うならこの手順をスキップできる（249–250 行）。 | `Auth0Configuration.useHttpsCallback` は既定で `true`（`lib/infrastructure/auth/auth0_configuration.dart` 15 行）で、login/logout とも `useHTTPS` に渡す（`lib/infrastructure/auth/auth0_authentication_service_factory_native.dart` 39–45 行）。`ios/` に Associated Domains entitlement は見つからない。従って現在の HTTPS 選択に必要な iOS 設定は確認できず、iOS 認証の実機動作は未検証。 |

Android の placeholder は Dart へ設定値を引き渡す仕組みではなく、プラグインが登録する native リダイレクト Activity の URL マッチに使う別の設定である。iOS に Android と同じ `AUTH0_DOMAIN` plist 項目を追加することは、公式 README の手順では要求されていない。
