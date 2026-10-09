# ADR 0061: immutableな値objectはFreezedを既定とする

- Status: Accepted
- Date: 2026-10-09
- Supersedes: ADR 0026のRepository契約に限定した適用範囲

## 文脈

ADR 0026はRepository契約のpure data carrierへFreezedを適用したが、起動設定、観測情報、画像認識結果、UI effectなど同じ性質の型には手書きclassが残った。適用層やfield数で判断すると、値等価性、`copyWith`、collectionの扱いが型ごとに分かれる。

## 決定

- immutableな値を保持・受け渡すobjectは、層やfield数を問わずFreezedを標準とし、型が小さいだけでは例外にしない。
- 検証、正規化、defensive copyはprivate constructorやfactoryで維持し、生成される`copyWith`も同じ条件を満たすことを確認する。
- Freezed化で明らかな不利益がある場合のみ手書き型を残す。resourceやmutable lifecycleの所有、callbackの実行責務、exception境界、発行元だけが生成できるtoken、公開`copyWith`による検証の迂回、大量collectionの不要な深い比較を例外とする。
- Flutterの`ThemeExtension`とOpenAPI生成modelなど、別の継承・生成契約がsource of truthである型はその契約を維持する。

## 却下案

- Repository契約だけを対象とする従来の範囲は、同じ値保持型に異なる実装基準を残す。
- すべてのclassをFreezed化する案は、resourceの寿命や例外の意味、tokenの発行権限を壊す。

## 帰結

- 新しい値保持型では手書きの等価性、hash、`copyWith`を原則追加しない。
- packageをまたぐ値型には、そのpackageのFreezed依存、生成task、生成差分検査が必要になる。
- collection snapshotのコピー責任とconstructorの検証責任は生成コードへ移らない。

## 検証

- 値型の生成差分とanalyzerを確認し、入力collectionの変更と`copyWith`からもsnapshotが保たれることを振る舞いのtestで確認する。
- `mise run generate:dart:check`、関連packageのtest、`mise run architecture:validate`を実行する。

## 再評価条件

- Freezedの生成APIまたは等価性が不変条件、発行権限、実測性能を損なう場合。
