# ADR 0041: data層をinfrastructure層へ改称する

- Status: Accepted
- Date: 2026-09-27
- Supersedes: ADR 0031、ADR 0032、ADR 0033、ADR 0034の`data`層という名称

## 文脈

`lib/data`はRepository実装やAPI DTOだけでなく、Auth0、画像認識、Crashlytics、Feedbackなど外部SDKのadapterも所有していた。`data`という名称では永続化や通信だけを扱う層に見え、実際の責務である「domain契約を実装し、外部システムをアプリから隔離する境界」を十分に表せなかった。

## 決定

- `lib/data`を`lib/infrastructure`へ、対応する`test/data`を`test/infrastructure`へ改称する。
- Repository／Service interfaceとpure policyは引き続き`domain`が所有し、Repository実装、Service、Storage、API DTO、外部SDK adapter、fixture実装を`infrastructure`へ置く。
- 許可依存は`infrastructure → domain`とする。`app`と`bootstrap`はcompositionのためinfrastructure実装を参照できるが、`ui`、`usecase`、`domain`からinfrastructureへの依存は禁止する。
- 実装選択とproviderによる結線は引き続き`app/composition/<responsibility>`が所有する。

## 却下案

- `data`という名称を維持する案は、外部SDK adapterやplatform接続まで含む現在の責務を狭く見せるため採用しない。
- `data`と`infrastructure`を併設する案は、Repository実装や外部adapterの配置判断を二重化し、境界を曖昧にするため採用しない。
- `adapters`へ改称する案は役割を表せるが、Storage、API runtime、外部SDK設定を含む層全体の名称としては`infrastructure`の方が理解しやすいため採用しない。

## 帰結

- 外部I/OとSDK依存の実装場所が名称から判別できる。
- import path、構造検証、変更影響分析、Semgrep、テスト配置を同時に移行する必要がある。
- Flutter公式例の`data`という名称とは異なるが、RepositoryとServiceの責務および依存方向は変更しない。

## 検証

- 判断当時のパスを保存する過去ADRを除き、現行コード、テスト、tool、運用文書に`lib/data`、`test/data`、旧package importが残っていないことを確認する。
- architecture validatorの許可依存グラフとrule testで`infrastructure → domain`および禁止edgeを検証する。
- 静的解析、コード生成差分検査、対象テストとbusiness app全体のテストを実行する。

## 再評価条件

外部adapterが独立packageへ分割される、複数アプリで共有される、またはinfrastructure内に異なる依存方向とライフサイクルを持つ責務が増えた場合。
