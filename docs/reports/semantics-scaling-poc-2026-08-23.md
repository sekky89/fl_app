# Semantics scaling PoC（2026-08-23）

## 結論

10,000件のlazy listでは、Semantics node数とidentifier数は総件数ではなく、viewport内でbuildされた行数に追従した。この条件では、行ごとのSemantics付与が10,000 nodeを常駐させる現象は確認されなかった。

主要な画面・状態だけにidentifierを付ける方式は、identifierなしの対照群に対して2 nodeの増加だった。表示中の全行へidentifierを付ける方式は、表示中11行に対応して11 identifierとなり、対照群より11 node増えた。したがって、原則は画面・主要操作・重要状態へ固定identifierを付け、行identifierは自動操作で行を直接扱う必要があるlistに限定する。

このPoCはFlutter widget testのdebug host診断であり、iOS／Android実機のframe、memory、VoiceOver／TalkBack性能を証明しない。

## 比較条件

- 対象: `ListView.builder`、10,000件、固定56 logical pixel、`cacheExtent: 0`
- viewport: test harness内で高さ600 logical pixel
- 初期表示後に2,800 logical pixel scroll
- 方式:
  - `none`: Material標準Semanticsのみで、明示的なautomation identifierは付与しない対照群
  - `viewportContract`: list viewportとready状態の2か所だけに固定identifierを付与
  - `everyBuiltRow`: 表示中の各行をSemantics containerにし、同一の固定row identifierと動的valueを付与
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
| `none` | 11 | 22 | 17 | 17 | 0 | 0 |
| `viewportContract` | 11 | 22 | 19 | 19 | 2 | 2 |
| `everyBuiltRow` | 11 | 22 | 28 | 28 | 11 | 11 |

- 3方式すべてで、初期buildは総件数の0.11%に留まった。
- scrollによって累積22行がbuildされたが、treeに存在するnode数は増えなかった。viewport外の行が保持されていないためである。
- `viewportContract`は対照群比で2 node、約11.8%増加した。
- `everyBuiltRow`は対照群比で11 node、約64.7%増加した。ただし絶対数は28で、総件数10,000には比例していない。

### 診断用elapsed time

単位はmicroseconds。`median [minimum–maximum]`で記載する。

| 方式 | 初期build | scroll update |
| --- | ---: | ---: |
| `none` | 49,296 [33,898–95,089] | 53,819 [35,080–133,561] |
| `viewportContract` | 62,688 [44,444–213,868] | 43,599 [37,960–64,772] |
| `everyBuiltRow` | 48,942 [45,523–67,232] | 53,134 [39,900–323,313] |

sample範囲が重なり、付与量とelapsed timeに一貫した順序はなく、大きな外れ値もある。このためhost上のelapsed timeから方式間の速度優劣は判断しない。行Semanticsの実行時間を判断材料にする場合はrelease実機で再計測する。

## アーキテクチャへの示唆

1. lazy builderを維持する限り、行Semanticsの常駐コストはデータ総件数よりviewportとcache範囲に支配される。
2. automation都合だけで全行を個別contractにする必要はない。画面、状態、主要操作を優先する。
3. 業務上、表示中の行を自動操作する必要がある場合は、localeや業務値をidentifierへ埋め込まず、固定row identifierとSemantics valueを組み合わせる。重複identifierを許容するlist操作では、可視範囲や順序を含むtest helper側の契約を明示する。
4. identifierなし方式は比較用であり、採用推奨ではない。自動操作と重要状態の観測契約を失うためである。
5. 高頻度にvalueが変わるrow、可変高、複数action、`cacheExtent`拡大、nested scrollでは結果が変わり得る。必要になった時点で別scenarioを追加する。

## 未検証

- iOS／Android release buildのframe timing、memory、battery
- VoiceOver／TalkBack有効時のscrollと読み上げ応答
- 実アプリの大量inventory formのような入力Widgetを含むrow
- Semantics valueを高頻度更新した場合の更新コスト
- 大画面やaccessibility text scaleによるviewport内build数の変化

これらを性能基準にする場合は、OS別のrelease実機scenario、端末class、sample数、受け入れ閾値を別途定義する。
