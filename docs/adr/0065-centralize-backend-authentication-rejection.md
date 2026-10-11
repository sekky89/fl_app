# ADR 0065: バックエンドの認証拒否を共通API clientで扱う

- Status: Accepted
- Date: 2026-10-11

## 文脈

バックエンドの401はどのAPI操作でも起こり得る。RepositoryごとにLogin session終了を実装すると、session設定取得と業務APIで挙動が分かれる。HTTP responseの業務error変換と、認証状態の終了も別の責務である。

## 決定

- アプリ用API clientの共通factoryに401検出を置く。Auth0 SDKの通常のtoken取得時に期限前更新を利用し、401後はSDKに強制更新を1回要求する。更新した要求だけ1回再送し、再び401となるか更新不能が確定した場合にAppの認証ownerの`authenticationExpired`へ通知する。旧認証世代の遅延401は新しいsessionへ作用させない。
- 403はLogin sessionを終了せず、各infrastructure adapterがその操作の権限不足として変換する。
- Auth0 SDKによるtoken管理は維持し、アプリstateにtokenを保存しない。現在のバックエンドはauthorizerが業務handlerの前に401を返し、401で業務更新が行われないため、更新系も401時に限って1回再送できる。この保証がないAPIへ同じ処理を拡張しない。
- 強制更新が一時的な通信障害で失敗した場合はLogin sessionを維持する。403は操作ごとの権限不足として扱う。
- 共通factoryはcomposition providerから結線し、infrastructureからApp Storeへ直接依存させない。

## 却下案

- 各Repositoryで401を検出して認証ownerを呼ぶ案は、APIごとに終了処理を重複させる。
- HTTP 5xxや通信失敗も同じように共通部で再送する案は、更新操作の重複実行を招き得る。
- 403でもLogin sessionを終了する案は、権限不足と認証失効を混同する。

## 帰結

更新後の再送でも401となるか更新不能と確定したとき、現在のLogin session、業務route graph、配下のFlow／Screen stateを終了する。同時の401通知は認証ownerの終了処理に集約される。更新時の一時的な通信失敗では操作errorを返してsessionを維持する。

## 検証

共通API clientで401後の強制更新・1回再送・再401、403および旧要求の遅延401を確認し、更新不能時のLogin session終了と一時的な更新障害時の維持をprovider testで確認する。

## 再評価条件

バックエンドが401と403以外の認証状態契約を導入した場合、または操作ごとの安全な再送保証を提供した場合に見直す。
