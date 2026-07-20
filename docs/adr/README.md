# Architecture Decision Records

`docs/adr`には、`docs/concept.md`の現在方針だけでは失われる判断理由と変更履歴を保存する。

- 採用時は`template.md`を複製し、`NNNN-kebab-case.md`の連番で追加する。
- Statusは`Proposed`、`Accepted`、`Superseded`、`Rejected`のいずれかとする。
- 方針変更時は既存ADRを書き換えて履歴を消さず、新しいADRから置換対象を参照する。
- `docs/concept.md`の方針も変わる場合は、ADRと同じ変更で更新する。
- ADRは仕様の複製ではなく、文脈、選択理由、帰結、検証方法、再評価条件を中心に記録する。

