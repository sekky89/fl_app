# ADR 0008: iOS依存管理はSwift Package Managerを標準とする

- Status: Accepted
- Date: 2026-07-20
- Supersedes: なし

## 文脈

FlutterはSwift Package Manager対応を進めており、本projectの採用pluginはSPMで解決できる。CocoaPodsとSPMを常時併用すると、Ruby以外に
Pod repository、Podfile、lockfile、生成workspaceという別の依存経路が増える。RubyはFastlaneのため引き続き必要である。

## 決定

Flutter pluginを含むiOS依存はSwift Package Managerを標準経路とし、Podfile／CocoaPodsを常設しない。新規pluginはSPM対応、最低OS、
Privacy Manifest、license、binary／asset影響を採用前に確認する。現在の最低対応バージョンは、採用中のAuth0／Firebase SPM productを
満たすiOS 15.0とする。SPM非対応pluginが不可欠な場合だけ、影響範囲を別ADRで承認する。

## 却下案

- CocoaPodsを互換fallbackとして常設する案は、利用していない依存経路の同期と保守を要求する。
- Ruby自体を削除する案は、Fastlaneによるbuild／Store連携方針と両立しない。

## 帰結

- SPM非対応pluginは、代替選定またはCocoaPods例外判断が必要になる。
- iOS buildではFlutterのSPM integrationとPackage.resolvedの同期を確認する。
- Xcode project、全Flavorのbuild configuration、Flutter xcconfigでiOS deployment targetを一致させる。
- Ruby toolchainの存在はCocoaPods採用を意味しない。

## 検証

- Podfile／Pods依存がなく、dev／stg／prodのiOS buildがSPMだけで完了することを確認する。
- plugin更新時にPrivacy Manifest、最低OS、native artifact、release sizeを再確認する。

## 再評価条件

- 代替不能なSPM非対応SDKが必須になる、またはFlutterのSPM integrationにrelease blockerが確認された場合。
