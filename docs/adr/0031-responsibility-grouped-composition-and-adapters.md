# ADR 0031: compositionを責務別に整理し具象adapterをdataへ分離する

- Status: Accepted
- Date: 2026-08-24

## 文脈

`lib/app/providers`が環境設定、認証、inventory、outbox、検証用機能の結線に加え、mutable state owner、
Widget lifecycle bridge、外部SDK adapterまで受け入れ始めていた。単一ディレクトリではproviderがDIかstate ownerかを
配置から判別できず、session終了処理が具体的なfeature ViewModelを列挙する逆依存も生じていた。

また、音声／HapticとTalker／Flutter error handlerの具象実装が`app`にあり、composition rootと外部接続adapterの
変更理由が同じ境界へ混在していた。

## 決定

- Dependency providerは`lib/app/composition/<responsibility>`へ責務単位で配置する。
- featureのmutable state providerは対応する`ui/<feature>/view_models`、App固有stateは所有責務の`app`配下へ置く。
  feature内の寿命別配置は後続のADR 0034で`pages/<page>`と`flow`へ細分化する。
- SDK中立のFeedback／Observability契約とpure policyは`domain`、Flutter plugin／Talker等の具象adapterは`data`へ置く。
- `app/composition`は契約と具象実装の選択・結線だけを担当し、具象adapter本体を所有しない。
- 検証・性能確認用のUIは`ui/devtools/<responsibility>`へ責務単位で配置し、通常の業務featureと区別する。
- bootstrapのplatform configuration loaderは`bootstrap/platform_app_config_loader.dart`に配置する。
- logoutではroute treeからhostを外してauto-dispose familyを終了させる。compositionから具体的なfeature ViewModelを
  列挙してinvalidateせず、route外に所有されるsession cleanupだけを明示実行する。

## 却下案

- `app/providers`を維持して命名規約だけで分類する案は、state ownerとDIの混入および責務横断の肥大化を
  architecture reviewなしに再発させられるため採用しない。
- providerを各data実装へ一律に置く案は、実装選択がroot configurationや複数責務の結線を必要とする場合に、
  dataからapp stateへ逆依存させるため採用しない。
- FeedbackとLoggingを独立packageへ分割する案は、現時点では単一アプリ固有で独立した公開API・再利用境界を
  必要とせず、package管理コストが上回るため採用しない。

## 帰結

- provider import pathは変わるが、生成provider名と公開するruntime契約は維持する。
- `data` adapterは`domain`契約だけを実装し、`app`または`usecase`をimportしない。
- localeのWidgetsBinding bridgeとValidation Lab設定は、それぞれのstate所有場所から参照される。
- 責務を追加するときは既存のcomposition領域へ入れる理由を確認し、所有者不明の共通provider群を作らない。

## 検証

- `mise run architecture:validate`でdata／domain／usecaseの依存方向とディレクトリ契約を検査する。
- Feedback adapter contract test、logging test、session lifecycle testで移管前のobservable contractが維持されることを確認する。
- repository内に`lib/app/providers`、`lib/app/feedback`、`lib/app/logging`とそれらへのimportが残らないことを確認する。

## 再評価条件

- FeedbackまたはObservabilityが複数アプリで独立利用され、packageとしての公開APIとversioningが必要になった場合。
- composition領域が再び複数責務を横断するmutable stateまたはWidgetを所有し始めた場合。
