# ADR 0022: Flutter appの生成clientにswagger_parserを選択する

- Status: Accepted
- Date: 2026-08-23
- Updated: 2026-08-24
- Supersedes: ADR 0010
- Amended by: ADR 0029

## 文脈

ADR 0010では生成clientと手書きtransport runtimeを分離したが、生成器はOpenAPI
Generatorの`dart-dio`を使用していた。endpoint増加を見込み、Freezed 4との整合、生成sourceの
単純さ、Dio設定の注入、OpenAPI 3.1契約への対応を比較するため、swagger_parser clientを
side-by-sideで検証した。

現在の契約ではswagger_parserが3 client、5 request、36 data classを生成し、Freezed 4、
Retrofit、共有Dio、request単位cancel、raw response、Go strict mockとの実通信を満たした。

## 決定

Flutter appは`packages/api_client`を依存先とし、swagger_parserが生成する
`ApiClient`、tag別client、Freezed modelを使用する。比較期間の終了後はpackage名から
PoC suffixを除き、選定済みの唯一の生成clientであることを名前にも反映する。

OpenAPI Generator版は当初、同じOpenAPI 3.1契約から生成・testする比較対象として保持したが、
比較期間の終了に伴いADR 0029で削除した。

手書きの`api_runtime`は引き続きtimeout、cancel、Dio error正規化を所有する。生成clientが
Dioを公開しないため、app側の`ApiClientConnection`がDioと生成clientを束ねてclose lifecycleを
所有する。HTTP statusとbusiness errorのmappingはdata adapterに残す。

## 却下案

- 比較期間中にOpenAPI Generator版を即時削除する案は、比較結果とrollback検証材料を失うため当初は採用しなかった。比較完了後の削除判断はADR 0029で更新した。
- appから二つのclientを同時利用する案は、modelとerror処理を二重化する。
- 生成packageへDio getter等の手書きコードを追加する案は、再生成境界を壊す。

## 帰結

- app model構築はFreezedのnamed constructor、JSON変換は`json_serializable`へ統一される。
- tag別APIは`WorkflowsClient`等を使用し、root clientから取得する。
- arbitrary headerとCancelTokenは生成methodの`RequestOptions`へ渡す。
- 異なる200／202 response schemaは生成器で表現できないため、更新adapterは202をDio error境界で
  raw bodyとして受け、既存のpolling contractへ接続する。
- 生成packageと生成checkはswagger_parserの1系統だけを維持する。

## 検証

- appのanalyzeで`api_client`以外の生成clientへのruntime依存がないことを確認する。
- read、200 update、202 polling、error、cancel、timeoutのadapter testを通す。
- Go strict mockとの実通信testで大規模readとidempotent async replayを確認する。
- Dart clientの生成差分checkとarchitecture validationを通す。

## 再評価条件

- swagger_parserが必要なOpenAPI 3.1 keywordまたは複数success responseを正式対応した場合。
