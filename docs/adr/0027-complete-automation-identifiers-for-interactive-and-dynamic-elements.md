# ADR 0027: 動的表示・入力・アクションの全要素をautomation contractにする

- Status: Accepted
- Date: 2026-08-23
- Supersedes: なし

## 文脈

従来の方針は「主要操作」「重要な表示」を対象としており、画面ごとの判断差や、lazy listのrow内にある動的表示項目の付与漏れを許し得た。担当者やAIエージェントが変わっても同じ自動操作可能性を得るには、重要度の主観ではなく要素の役割で対象を決める必要がある。

10,000件のlazy listによるPoCでは、各rowのSemantics nodeは全データ件数ではなくviewport内でbuildされたrow数に束縛された。したがって、lazy constructionを維持する限り、全row内の必要項目へidentifierを付けても10,000件分のnodeが常駐する根拠はない。

## 決定

- 各画面の動的表示項目、入力項目、アクション項目の全要素へKeyと`Semantics.identifier`を付与する。
- lazy list、table、grid等の反復row内も例外にしない。
- identifierは非局在化・非機密の固定catalog値とし、表示値や個人情報を埋め込まない。動的内容と状態は`label`、`value`、`checked`、`selected`、`enabled`等で表現する。
- 装飾要素と、自動操作・状態観測の対象でない固定文言は対象外とする。
- 共有Widgetの必須引数、Analyzer Plugin、widget testを組み合わせ、付与漏れを機械的に検出する。

## 帰結

- 「主要かどうか」という実装者ごとの判断差を減らせる。
- 反復rowでは同種identifierが複数instanceに現れ得るため、test helperは祖先row、可視範囲、順序、Semantics valueを組み合わせて対象を特定する。
- 動的な業務IDをidentifierへ埋め込まないため、識別子だけで任意の非表示rowを直接検索する契約にはしない。
- 可変高row、nested scroll、VoiceOver／TalkBack有効時、release実機の性能は別途検証する。

## 検証

- Semantics scaling PoCで全データ件数ではなくviewport内要素数へ束縛されることを継続確認する。
- 代表画面のwidget testで動的表示、入力、アクションのidentifier網羅とSemantics valueを確認する。
- Analyzer Pluginで未許可の生Widgetとautomation ID欠落を検出する。
