# ADR 0026: Repository契約のpure data carrierをFreezedへ統一する

- Status: Accepted
- Date: 2026-08-23
- Supersedes: Repository契約modelを個別判断で手書きする方針

## 文脈

Repository interfaceはdomainが所有し、data実装が生成API DTOやStorage rowを契約modelへ変換している。
一方、同じ性質のimmutableなrequest、result、snapshot、itemが手書きclassとFreezed classに分かれると、
値等価性、`copyWith`、collection不変性、ログ表現の実装方法が型ごとに異なり、選択基準が曖昧になる。

Freezedの採用はRepositoryの抽象性や依存性逆転とは独立した実装手段である。生成具象classはdomain modelの
private実装であり、OpenAPI生成DTOやdata Repository実装をdomainへ公開するものではない。

## 決定

- Repositoryのpublic signatureから到達するpure data carrierはFreezedを標準とする。
- pure data carrierは、immutableな値を受け渡すことが責務であるrequest、result、snapshot、itemと定義する。
- Repository interfaceとpublic modelはdomainが所有し、生成API DTO／Storage rowはdata内部に限定する。
- data Repository実装が生成型とdomain modelを明示的に変換する。自動mapperへの追加依存は導入しない。
- 強い不変条件や状態遷移を所有するDomain Entity／Value Object、mutable lifecycleを持つresource、
  cancellation、subscription、controller、exception／error境界は一律Freezed化の対象外とする。
- convenience getterやpureな導出methodだけを持つdata carrierは、private constructorを併用してFreezed化できる。
- mutable collectionから独立したsnapshotが必要な型は、public factoryでdefensive copyしてからprivateな
  Freezed生成constructorへ渡す。生成されるunmodifiable viewだけをcopyの代替にしない。

## 却下案

- Repository契約modelをすべて手書きする案は、同種のdata carrierで値等価性と更新方法が統一されない。
- Repository契約に現れる型を無条件ですべてFreezed化する案は、resource lifecycleや不変条件を公開`copyWith`で
  破壊できる型までdata carrierとして扱ってしまう。
- OpenAPI生成DTOをRepository interfaceから直接返す案は、domainをtransport schemaとgeneratorへ依存させ、
  data実装の差し替え境界を失う。
- mapper generatorを追加する案は、現状のfield数と変換数に対して依存と生成経路が増え、明示変換より複雑になる。

## 帰結

- 同種のRepository契約modelは値等価性、`copyWith`、`toString`、collection viewの規約が揃う。
- Repositoryとdata実装の依存方向は変わらず、生成されたprivate具象modelもdomain library内に留まる。
- API schemaとdomain modelの差異、default、失敗正規化は引き続きdata adapterの明示コードでreviewできる。
- collection snapshotでは生成コードとは別にdefensive copyの責任が残る。

## 検証

- architecture validationでdomainからdata実装、OpenAPI生成package、Storage実装へのimportがないことを確認する。
- Repository adapter testで生成API modelからdomain modelへの変換と失敗正規化を確認する。
- model testで値等価性、`copyWith`、元collection変更後のsnapshot不変性を確認する。
- `generate:dart:check`とanalyzerでFreezed生成物とpublic contractの整合性を確認する。

## 再評価条件

- 同じ変換が複数adapterで反復し、明示mapperの保守コストが実測で問題になった場合。
- Freezedのcollection semanticsまたは生成APIが変更され、snapshot不変性を維持できなくなった場合。
- Repository契約modelが強いbusiness invariantや状態遷移を所有するDomain Entityへ発展した場合。
