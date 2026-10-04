# ADR 0059: OpenAPI起点のHono経路とWorkerのユースケース境界

- Status: Accepted
- Date: 2026-10-05
- Supersedes: なし

## 文脈

HTTP契約はOpenAPIを正本としていたが、Workerの経路分岐と入力検証は手書きで、API追加時にOpenAPIと別々に更新する必要があった。更新ハンドラには業務判定とD1の`batch()`構築が混在し、ドメイン規則とトランザクション境界を見分けにくかった。Drizzle schemaはDBの正本だが、Kysely用の表名一覧を別に手書きしていた。

## 決定

- Cloudflare WorkerのHTTP経路とCORS・認証middlewareにはHonoを使う。経路のメソッド、パス、operation ID、タグはOpenAPIから生成し、生成差分をバックエンドの品質ゲートで検出する。要求・応答の契約型とFlutter clientも同じOpenAPIから生成する。
- Honoのhandlerは認証済み要求の構文検証、権限確認、application結果のHTTP応答への変換に限定する。ドメインモデルと純粋なドメインサービスはHTTP・D1へ依存しない。複数の記録を一つの業務操作として確定する範囲と手順はWorkerのapplication use caseが決め、repositoryがその原子的なD1書込みを実行する。
- DB schemaの正本は引き続きDrizzleとし、通常クエリはKyselyで手書きする。Kyselyの行型をDrizzle table定義から`Kyselify`で導き、表名と実テーブル名の一致をコンパイル時に検証する。業務上のRepository実装をschemaから機械生成することはしない。
- Flutterアプリには独立したUseCase層を追加しない。Worker内の書込みユースケースは、サーバーで複数の永続記録を確定する境界として別に扱う。

## 却下案

- Honoのcatch-all経路から従来の手書き経路一覧だけへ委譲する案は、OpenAPIを変更してもWorkerの経路登録漏れを検出できない。
- schemaから汎用CRUD Repositoryを生成する案は、伝票発行、実績計上、棚卸承認の業務規則や原子性を表せない。
- HTTP handlerがD1の書込みstatementを直接組み立てる案は、業務操作の原子範囲と永続化方法をHTTP層へ混ぜる。

## 帰結

- OpenAPIの変更時は生成された経路・契約型・Flutter clientを更新し、変更後のhandlerと契約テストを確認する。OpenAPIが経路と契約の正本でも、業務処理の実装とDB migrationまで自動生成されるわけではない。
- application use caseはDB実装の詳細を持たず、Repositoryの原子的な操作を通して更新する。D1固有の失敗や値変換はinfrastructureで閉じる。
- backendの層構造とimport方向を品質ゲートで検査する。

## 検証

- Hono経路一覧の生成差分、Worker型検査、OpenAPI構造検証、Flutter client生成差分を確認する。
- 認証、CORS、経路、冪等性、DBの原子的な複数行確定をD1 bindingで確認する。
- Drizzle table名とKyselyのtable keyに不一致を作る型テストを維持する。

## 再評価条件

- OpenAPIから生成する経路・契約型だけではWorkerの契約逸脱を十分に検出できず、runtime request／response検証が必要になった場合。
- KyselyのD1 dialectが必要なtransaction機能を提供できない場合。
