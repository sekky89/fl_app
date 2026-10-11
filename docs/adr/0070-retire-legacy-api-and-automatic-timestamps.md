# ADR 0070: 旧業務API廃止と設定・自動日時

- Status: Accepted
- Date: 2026-10-12

## 背景

ユーザーは旧業務APIと旧テーブルをまとめて廃止することを承認し、組織・事業所・ユーザーの設定テーブルとcreated_at・updated_atの自動設定を要求した。

## 決定

旧マスタ・伝票・作業・在庫・棚卸・workflow APIと20旧業務テーブルを廃止する。新APIの完成を廃止条件にしない。認証、セッション設定、probe_records、operation_recordsとその保持処理は残す。セッションのworkflows・routesは空を返し、Flutterの旧業務adapterは既存の型付き利用不可エラーを返す。

s_orgs、s_org_offices、s_usersは対応するマスタへの必須FK（org_id、org_office_id、user_id）、auto-incrementのid、必須TEXTのcode・value、created_at・updated_atを持つ。値はひとまず文字列で保持する。設定コードの一意性・継承・優先順位やHTTP操作は未定義とする。

m_・t_・s_のcreated_at・updated_atはINTEGERのUTC Unix epochミリ秒で保持し、DBのDEFAULTで作成時に両方を設定する。AFTER UPDATE triggerでupdated_atだけを設定し、created_atは変更しない。明示した更新日時が従来値から変わっている場合はその値を保持する。同じミリ秒内の更新ではupdated_atが同値になりうる。trigger内の更新が再帰しない条件を設ける。API・ドメインに日時を自動公開しない。

## 影響と検証

新業務APIの設計・実装までは旧業務操作を提供しない。ユーザーの追加指示により設計中のmigration履歴を0000_initial_schema.sqlの1本へ統合する。旧業務テーブルを作成せず、現行の新テーブル・基盤テーブル・自動日時triggerを初期作成する。適用済みDBへ単純に追加適用する履歴ではない。ローカルではバックアップから新テーブルの既存日時と自動採番の高水位を保持して基準を切り替える。既存リモートDBの切替は別途設計する。テーブルの説明はDrizzleとSQLのコメントへ記載し、D1のDBメタデータとしては保存されない。ローカルD1は適用前にバックアップし、両テナントへ適用してマスタseedを検証する。リモートDBは変更しない。業務テストはユーザー指示により保留し、型検査・生成同期・OpenAPI構造検証・日時のローカルDB動作確認を行う。

## 却下案

日時を各書込み処理で手動設定する案は、自動設定を要求するユーザー指示に合わない。旧APIの保持を新API完成の条件とする案も、まとめて廃止する指示に合わない。

## 検証方法

OpenAPI構造検証、WorkerとFlutterの生成同期・型検査、構造検証、ローカルD1への初期migration再生、両テナントのマスタseed、DEFAULTと更新triggerの実動作を確認する。業務テストは保留する。

## 再評価条件

新業務APIを定義する時、設定の値型・継承が必要になる時、PostgreSQLへ移行する時、適用済みリモートDBの履歴切替が必要になる時に再評価する。
