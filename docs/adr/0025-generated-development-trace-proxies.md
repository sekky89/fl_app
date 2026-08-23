# ADR 0025: 生成proxyでRepositoryとUseCaseの開発traceを行う

- Status: Superseded
- Date: 2026-08-23
- Supersedes: なし
- Superseded by: ADR 0027

## 文脈

複雑な業務処理では、ViewModelからUseCase、Repositoryへ渡る入力、結果、失敗、所要時間を開発中に
追跡できる必要がある。一方で、各methodへlogger呼び出しを手書きすると業務処理へ観測責務が混入し、
記録漏れと実装差が生じる。TalkerはRiverpod stateやDioを観測できるが、任意のDart methodを
annotationだけでinterceptする機能は提供しない。

開発時の診断だけを目的とするため、profile／releaseの実行経路や成果物へTalker連携を残さず、
観測処理の失敗によって業務処理の戻り値や例外を変えないことも必要である。

## 決定

- `@DevelopmentTrace()`をpublicなabstract Repository／UseCase interfaceのclassまたはmethodへ付与する。
- workspace内の小さなsource_gen packageが、対象interfaceを実装してdelegateするdecorator proxyを生成する。
- class annotationは全public method、method annotationは選択したmethodだけをtraceする。
- trace runtimeは開始、正常終了、失敗、引数、戻り値、経過時間をvendor非依存のeventとしてsinkへ渡す。
- Talkerへのserializeと記録はapp logging層のadapterが担当し、domain／applicationはTalkerへ依存しない。
- composition providerは`kDebugMode`のときだけproxyを構築し、profile／releaseでは元のRepository／UseCaseを
  直接返す。bootstrapもdebug以外ではTalker sinkを提供しない。
- sinkの例外はtrace runtime内で破棄し、観測対象の処理結果と例外を保存する。
- binary／typed dataは内容を展開せず型名とbyte数だけを記録する。文字列、collection、mapは固定上限で
  打ち切る。循環参照は常に検出して停止するが、Hasura relation等の正規な深いgraphを欠落させないため
  再帰深度は既定で制限せず、必要な呼び出し元だけ明示的に上限を構成する。業務型固有の省略はrendererへ
  注入するredactorで安全なsummaryへ変換する。
- Repository interfaceはdomainが所有し、data実装は生成API DTO／Storage rowをdomain契約modelへ変換する。
  trace proxyも同じinterfaceを実装するだけで、data実装または生成DTOをdomainへ公開しない。

## 却下案

- 各Repository／UseCase methodへTalker呼び出しを手書きする案は、横断的関心を業務実装へ混入させ、
  記録形式と対象methodの一貫性を保ちにくい。
- runtime mirrorや`noSuchMethod`による動的interceptionは、AOT制約、型安全性、tree shakingとの相性が悪い。
- `flutter_aop`等の外部AOP frameworkは、現在のanalyzer／generator構成との互換性と必要な機能に対して
  依存が大きい。
- Riverpod observerだけを利用する案はprovider stateの変化は見えるが、plain DartのRepository／UseCase
  methodごとの入出力を捕捉できない。

## 帰結

- 業務classはvendor固有loggerを知らず、annotationの有無だけで一貫した開発traceを選択できる。
- proxy生成対象は実装可能なpublic abstract interfaceに限定し、private実装詳細のproxy化は行わない。
- 新しいsignature形状を使用するときはgenerator testを追加し、生成コードの型安全性を確認する。
- 引数と戻り値を原則すべて出力するため、debug logは機密な開発データとして扱う。
- binary payloadと巨大値を省略するため、byte列そのものの再現には元のfixtureや別の診断成果物を使用する。
- generator、annotation、composition条件を変えた場合はprofile／releaseへの到達可能性を再検証する。

## 検証

- generator testでclass単位とmethod単位の選択、引数転送、Future／同期method、戻り値と例外の生成を確認する。
- runtime unit testでevent順序、戻り値、例外、sink失敗時の業務挙動を確認する。
- composition testでUseCaseとRepositoryのnested trace順序を確認する。
- architecture validationでdomain／applicationからTalker、data実装、生成API packageへの依存がないことを確認する。
- profile／release buildのsize analysisでdebug adapterとTalker連携が到達不能であることを確認する。

## 再評価条件

- Streamの各event、isolateを跨ぐ相関、field単位の選択的mask等が複数の実利用箇所で必要になった場合。
- Dart macro等の標準的な仕組みがAOT対応の型安全なmethod decoratorを提供した場合。
- profile環境でも同じtraceを明示的に必要とする性能調査要件が生じた場合。
