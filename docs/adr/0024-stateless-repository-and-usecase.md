# ADR 0024: RepositoryとUseCaseをstatelessな境界にする

- Status: Accepted
- Date: 2026-08-23
- Supersedes: Repositoryをapplication dataのsource of truthとする方針

## 文脈

stale read dataを多く扱うMVVMアプリで、Repository内部のcacheとViewModelの表示用dataを個別に
更新すると、同じ業務上の事実に複数のmutableな正本が生まれる。更新順序、invalidate、logout、
画面破棄の責任が分散し、Riverpod providerの数よりもstate ownershipの重複が複雑性の原因になる。

Repositoryはdata accessを抽象化する境界として必要だが、その境界自身がcacheやsession stateを
所有する必然はない。UseCaseも業務判断／orchestrationを表すもので、処理結果を保持する必要はない。

## 決定

- Repositoryはruntime stateを持たない。cache、購読中snapshot、session state、処理状態をfieldへ
  保持せず、Service／Storageへの操作を抽象化して値またはstreamを返す。
- メモリ上のstale read dataは、要件を満たす最小寿命のPage／Business flow／Login session
  ViewModelまたは明示的なStoreが唯一のsource of truthとして保持する。
- 永続状態とtransactionはStorage／DBが所有する。RepositoryはStorageを隠蔽するが所有者にはならない。
- 表示用dataは正本から導出し、独立したmutable copyとして保持しない。未保存入力、楽観更新差分、
  処理開始時snapshot等、意味または寿命が異なるstateだけを別に保持できる。
- UseCaseはplain Dartのstatelessなclassまたはfunctionとする。依存はconstructor injectionし、`Ref`や
  providerをUseCaseへ渡さない。Riverpodが必要な場合はcomposition側で生成するだけに限定する。
- UseCaseは`lib/application/<business_domain>/use_cases`、業務model／policy／Repository interfaceは
  `lib/domain/<business_domain>`へ分離する。依存方向はapplicationからdomainへの一方向とする。
- ViewModel／Controllerからbusiness Repository providerを直接read／watchせず、data accessを伴う
  application action／queryはUseCaseを介する。Repository実装とUseCaseの結線はcomposition側だけが行う。
- Riverpod providerは、stateless objectを生成するDependency providerと、mutable stateを所有する
  ViewModel／明示的なStore providerに分類する。RiverpodによるDIは許容するが、state ownerは必要な
  最小scopeへ限定する。
- 業務dataを返す`FutureProvider`／`StreamProvider`をRepository代替として増やさず、非同期の業務stateは
  所有するViewModel／Storeの状態遷移として公開する。

## 却下案

- Repository cacheを正本、ViewModel stateを表示用copyとする案は、同期とinvalidateの責任を二重化する。
- RepositoryとViewModelの両方を同じstreamへ追従させる案は、同じ値を再保持する限り正本を一意にしない。
- UseCaseをNotifier／provider stateとして実装する案は、業務処理とstate lifetimeを不必要に結合する。
- すべての表示projectionをfieldへ保存する案は、正本更新時の同期漏れを生む。

## 帰結

- stale dataを複数画面で共有する場合、各Page ViewModelへcopyせず、`flowInstanceId`等でkey付けした
  一つのFlow ViewModel／Storeを親scopeが所有する。
- Repository instanceは依存参照やimmutable設定をconstructor injectionできるが、実行中に変化する
  application dataは保持できない。
- Repository／UseCaseのprovider化はoverrideと依存graphの構成に利用するが、UseCaseは利用者の
  action／query単位で責務を表し、Repository methodを機械的に包むだけの不明瞭なclassを量産しない。
- 既存のstatefulなRepository実装は、stateless Repositoryと状態を所有するStorage／Storeへ段階的に
  分離する必要がある。名称だけでRepositoryに見えるin-memory storageも所有責務を明確にする。
- stateの意味的な重複はSemgrepだけでは安全に判定できないため、architecture reviewと状態遷移testを要する。

## 検証

- ViewModel testでRepositoryからのloadがscope内で必要回数だけ行われ、複数actionが同じViewModel所有の
  snapshotを利用することを確認する。
- logout、flow exit、page popで所有scopeが破棄され、再生成時に前scopeのstale dataを引き継がないことを
  provider lifecycle testで確認する。
- Repository reviewではmutable field、cache、controller、subscriptionと明示的な破棄処理がないことを確認する。
- UseCase unit testはProviderContainerなしのplain Dart testとして実行できることを確認する。

## 再評価条件

- 複数process／isolate間で共有する読み取りmodelやoffline-first同期が必要になった場合。この場合も
  source of truthをStorage／同期Storeとして明示し、Repositoryそのものへstateを移さない。
- framework制約によりRepository境界がsubscription lifecycleを所有せざるを得ない場合。
