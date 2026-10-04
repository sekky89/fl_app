# ADR 0052: fnox をビルド設定値の入口に統一する

- Status: Accepted
- Date: 2026-10-04
- Supersedes: ADR 0038

## 文脈

ADR 0038 では `fnox` の値を `--dart-define` に変換し、アプリ識別子と表示名は Android／iOS の flavor 設定に固定していた。利用者はアプリ識別子と表示名も `fnox` で管理し、Dart 側のビルド設定値には `envied` の難読化を適用することを要求した。

## 決定

- `mise` をビルド・実行の公開入口とし、選択した `FNOX_PROFILE` に対する `fnox exec` の子プロセスで全ての環境依存値を解決する。
- Android product flavor と iOS Scheme／Build Configuration は `dev`、`stg`、`prod` のネイティブ構成、アイコン、Flutter の `appFlavor` の選択に残す。アプリ識別子と表示名は選択した `fnox` profile から供給する。
- Android application IDとiOS bundle identifierは両方とも本番`com.h4cca.camel`、開発`com.h4cca.camel.dev`、ステージング`com.h4cca.camel.stg`とする。`com.h4cca.camel.local`は予約し、現時点では`local` flavorを作らない。表示名は順に`Camel`、`Camel Dev`、`Camel Staging`とする。
- ビルド入口で必要な値、識別子の形式、flavor と profile の対応を長いビルドの前に検証する。Android Gradle と iOS Xcode は同じ子プロセスの環境変数を読む。
- Dart が必要とする API／認証の値は `envied` がビルド時の環境変数から生成する。`--dart-define` は使わない。生成前に build_runner のキャッシュを破棄し、別 profile の生成値を流用しない。値を含む生成ファイルは Git の管理対象にしない。
- `envied` の `obfuscate` は XOR による難読化として使う。復元用の情報もアプリへ含まれ、埋め込んだ値の秘匿は保証しない。
- Android の認証 callback 用 manifest と iOS の Associated Domains entitlement に必要な `AUTH0_DOMAIN` は引き続きネイティブビルドへ渡す。
- 開発版iOSの署名Team IDは`dev`の`fnox` profileに置き、Xcodeの`Debug-dev`／`Profile-dev`／`Release-dev`で同じ`APPLE_TEAM_ID`を参照する。iOS build入口はTeam IDの形式を生成・ビルド前に検証する。

## 却下案

- アプリ識別子と表示名を flavor 定義に固定する案は、値の管理元を `fnox` に統一できないため採用しない。
- `--dart-define` を併用する案は、Dart 設定値に二つの注入経路が生じるため採用しない。

## 帰結

profile の値は Dart のコード生成とネイティブビルドの両方に同じビルド入口から届く。生成結果は環境依存のローカル成果物となり、profile を切り替えるたびに再生成が必要である。Store 配布物からの単純な文字列抽出は難しくなるが、アプリ内で使用する値は解析可能である。

## 検証

flavor 契約、環境変数の欠落・不正値、生成結果の profile 切り替え、Android／iOS の最終的なアプリ識別子・表示名を検証する。実機での署名、Auth0 callback、Store の配布先との対応は各 flavor のリリース検証に含める。

## 再評価条件

アプリ内での実行時設定切替、または端末で直接扱う固定資格情報の要件が確定した場合に、埋め込み値と生成物の管理方針を見直す。
