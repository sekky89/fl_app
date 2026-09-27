# ADR 0044: 設定と起動時の結線をapp配下に置く

- Status: Accepted
- Date: 2026-09-27

## 文脈

トップレベルの`lib/config`は`AppConfig`と`AppFlavor`だけを持ち、独立した状態や外部接続を所有しない。`lib/bootstrap`も`main.dart`から一度呼ばれる起動時の結線と設定ローダーだけである。いずれも専用の最上位層を維持する理由がない。

## 決定

`AppConfig`、`AppFlavor`、platform設定ローダーを`lib/app/config`に置く。起動時のbinding初期化、SDK初期化、root `ProviderScope`の結線は`lib/app/bootstrap.dart`に置き、`main.dart`はそれを呼ぶ薄い入口とする。トップレベルの`lib/config`と`lib/bootstrap`を廃止する。起動順と失敗時の振る舞いは変更しない。

## 却下案

- `lib/config`を維持する案は、一つの設定型のために独立層を増やす。
- `lib/bootstrap`を維持する案は、アプリ専用のcomposition rootを独立層として扱い続ける。
- 起動時の結線をすべて`main.dart`に置く案は、入口にSDK・Repository等の結線詳細を集める。
- `domain`に置く案は、flavorや外部接続先というアプリ環境の関心を業務モデルへ持ち込む。

## 帰結

設定型と起動処理のimport、architecture validatorを新しい配置へ更新する。`app/config`は設定型と読み込みを所有し、SDK初期化は`app/bootstrap.dart`が担う。将来、複数の独立packageが同じ設定契約を共有する必要が実際に生じた場合にだけ、境界を再検討する。

## 検証

- 設定値の解析と必須値の検証テストを移動後も実行する。
- 静的解析、architecture validator、関連する起動・認証テストを実行する。

## 再評価条件

複数の独立packageが設定契約を実際に共有する必要が生じた場合に、配置を再評価する。
