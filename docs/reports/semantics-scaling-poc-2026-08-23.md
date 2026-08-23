# Semantics scaling PoC（2026-08-23）

## 結論

10,000件のlazy listでは、Semantics node数とidentifier数は総件数ではなく、viewport内でbuildされた行数に追従した。この条件では、行ごとのSemantics付与が10,000 nodeを常駐させる現象は確認されなかった。

viewportと状態だけにidentifierを付ける方式は、identifierなしの対照群に対して2 nodeの増加だった。各row内の動的表示2項目、入力1項目、アクション1項目のすべてへidentifierを付ける方式は、表示中11行に対応して44 identifier、72 nodeとなった。対照群より44 node増えたが、総件数10,000には比例しない。したがって、動的表示・入力・アクションの全要素をautomation contractにする方針は、lazy constructionを維持する限り実用的である。

このPoCはFlutter widget testのdebug host診断であり、iOS／Android実機のframe、memory、VoiceOver／TalkBack性能を証明しない。

## 比較条件

- 対象: `ListView.builder`、10,000件、固定56 logical pixel、`cacheExtent: 0`
- viewport: test harness内で高さ600 logical pixel
- 初期表示後に2,800 logical pixel scroll
- 方式:
  - `none`: Material標準Semanticsのみで、明示的なautomation identifierは付与しない対照群
  - `viewportContract`: list viewportとready状態の2か所だけに固定identifierを付与
  - `everyRequiredRowElement`: 表示中の各rowで、動的なname／status、入力checkbox、open actionの4要素すべてへ固定identifierを付与
- 環境: macOS 26.6.2 arm64、Flutter 3.47.1、widget test debug host
- elapsed time: framework warm-up後、方式順をroundごとにrotateして各5 sampleを採取

実装と再実行コマンド:

```sh
mise exec -- flutter test test/measurement/semantics_scaling_poc_test.dart --reporter expanded
```

テストは`SEMANTICS_SCALING_POC`から始まるschema付きJSONを出力する。構造的な回帰判定はnode／identifier／build行数に限定し、elapsed timeには閾値を設けない。

## 結果

### 安定して判定する代理指標

| 方式 | 初期build行 | scroll後までにbuildした一意行 | 初期Semantics node | scroll後node | 初期identifier | scroll後identifier |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `none` | 11 | 22 | 28 | 28 | 0 | 0 |
| `viewportContract` | 11 | 22 | 30 | 30 | 2 | 2 |
| `everyRequiredRowElement` | 11 | 22 | 72 | 72 | 44 | 44 |

- 3方式すべてで、初期buildは総件数の0.11%に留まった。
- scrollによって累積22行がbuildされたが、treeに存在するnode数は増えなかった。viewport外の行が保持されていないためである。
- `viewportContract`は対照群比で2 node、約7.1%増加した。
- `everyRequiredRowElement`は対照群比で44 node、約157.1%増加した。ただし絶対数は72で、総件数10,000には比例していない。

### 診断用elapsed time

単位はmicroseconds。`median [minimum–maximum]`で記載する。

| 方式 | 初期build | scroll update |
| --- | ---: | ---: |
| `none` | 128,076 [83,351–214,138] | 126,691 [83,669–144,088] |
| `viewportContract` | 142,639 [87,656–251,742] | 96,366 [60,739–236,311] |
| `everyRequiredRowElement` | 125,327 [76,387–171,301] | 123,530 [75,729–172,469] |

sample範囲が重なり、付与量とelapsed timeに一貫した順序はなく、大きな外れ値もある。このためhost上のelapsed timeから方式間の速度優劣は判断しない。行Semanticsの実行時間を判断材料にする場合はrelease実機で再計測する。

## アーキテクチャへの示唆

1. lazy builderを維持する限り、行Semanticsの常駐コストはデータ総件数よりviewportとcache範囲に支配される。
2. 各row内を含む動的表示、入力、アクションの全要素へidentifierを付与する。重要度の主観で対象を削らない。
3. localeや業務値をidentifierへ埋め込まず、項目種別ごとの固定identifierとSemantics valueを組み合わせる。反復するidentifierを扱うlist操作では、祖先row、可視範囲、順序、valueを含むtest helper側の契約を明示する。
4. identifierなし方式は比較用であり、採用推奨ではない。自動操作と重要状態の観測契約を失うためである。
5. 高頻度にvalueが変わるrow、可変高、複数action、`cacheExtent`拡大、nested scrollでは結果が変わり得る。必要になった時点で別scenarioを追加する。

## 未検証

- iOS／Android release buildのframe timing、memory、battery
- VoiceOver／TalkBack有効時のscrollと読み上げ応答
- 実アプリの大量inventory formにあるTextField、validation、focus移動を含むrow
- Semantics valueを高頻度更新した場合の更新コスト
- 大画面やaccessibility text scaleによるviewport内build数の変化

これらを性能基準にする場合は、OS別のrelease実機scenario、端末class、sample数、受け入れ閾値を別途定義する。
