# Flutterコード最適化パターン

## 目的

コード量の短縮そのものではなく、責務、型安全性、変更容易性、局所rebuild、
test可能性を改善する。runtime性能は別途計測し、短いコードを高速なコードと
みなさない。

## 現行評価

| パターン | 方針 | 現行への対応 |
| --- | --- | --- |
| Design system／Widgetbook | 採用 | `apps/design_system_catalog`で公開primitiveを独立表示する。 |
| 命名済みsmall Widget | 条件付き採用 | lifecycle、Semantics、局所rebuild、test、再利用の境界がある場合に抽出する。 |
| Widget extension | 原則不採用 | globalな`padding`、`center`等はlayout所有者とWidget treeを隠す。 |
| BuildContext extension | 限定採用 | Theme／design tokenのUI-only accessorだけを許容する。 |
| Widget factory | 限定採用 | Dialog等の明確な表示primitiveは許容し、万能な`AppWidgets` bagは作らない。 |
| record | 限定採用 | private／localな一時的組だけに使い、公開契約には命名済み型を使う。 |
| sealed class＋switch expression | 採用済み | data／behaviorの異なる状態をexhaustiveに処理する。 |
| const | 継続 | 不変Widget、token、fixtureへ適用する。 |
| generator | 採用済み | Freezed、Riverpod、routing、serializationの構造契約に使用する。 |
| ViewModelへ非同期制御を集約 | 採用済み | Viewは型付きmethodを呼び、状態と`UiEffect`を描画・実行する。 |

## ModelとRepository

- transport／DB DTOはinfrastructure層へ閉じ、RepositoryはDomain Modelまたは
  Application／Query Modelを返す。
- 複数Entityの表示用集合は、業務不変条件を持たない限りDomain Entityへ押し込まず、
  命名済みのApplication／Query Modelとする。
- キャッシュ由来、保存時刻、stale等の技術情報を戻り値へ混ぜず、必要な操作を
  `load`／`refresh`等の契約で表す。
- RepositoryのlifecycleはRiverpodが所有するが、Repository自身はRiverpodへ
  依存しない。
- flow内の読み取りsnapshotは、同時に1つのFlow Storeが所有する。寿命専用IDを設けず、
  route hostとauto-disposeでlogout／認証期限切れ／flow exit時に破棄する。
  保持期間、再取得契機、進行中処理のcancelと遅延結果の無効化を定義する。
- filter、sort、paging、locale等のquery次元が反復・増加した時だけtyped immutable
  query modelを導入する。現行の単純な棚卸取得へ汎用query frameworkを先行導入しない。

## Stateと時間軸

- 単発処理は型付きresult、継続状態は`Stream<DomainState>`、途中経過は
  `Stream<DomainEvent>`等の時間軸を持つ契約で表す。
- Business LogicやServiceからUIを直接操作しない。ViewModelがdomain state／eventを
  ViewStateへ変換し、一度限りの画面操作は`UiEffect`として公開する。
- 認証前後の共有actionは別々のApp／Login session Store、複数画面をまたぐ業務actionは
  Flow Storeが所有する。Screen ViewModelは画面に必要な最小限の型付き契約を通じて共有業務stateを利用し、
  Repositoryへのpass-through classや独立したUseCase層を追加しない。

## 導入しない一括変換

- 既存`Padding`／`Center`を一律にWidget extensionへ変換しない。
- `Theme.of(context)`を目的なくBuildContext extensionへ一括変換しない。
- すべての戻り値をrecord化、またはすべてのmodelをFreezed化しない。
- code generation依存を、生成されるproduction contractなしで追加しない。
- Widgetbook use caseをcomponent behavior testや実機accessibility evidenceとして
  扱わない。
