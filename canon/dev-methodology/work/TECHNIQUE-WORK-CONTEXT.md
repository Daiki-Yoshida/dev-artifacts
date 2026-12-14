# WORK-CONTEXT技法

- updated_at: 2026-12-14-18-38-56

**WORK-CONTEXT技法は、WORK-DOCUMENTS技法の子技法であり、親の採用条件と採用依存を継承する。一件のWorkで判断に使う知識を主題ごとに整理し、元の会話を持たない担当者やAIが、必要なときに必要な範囲を取り出して使えるようにする。** Workの担当者は `documents/works/<work-type>/<work-name>/context/` をGitで管理する。複数の主体で作業するときは、共有する版を共同で維持する。WORK-DOCUMENTS技法（参照：`dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md`）

## 判断に必要な知識を残す

ある前提や判断が、そのWorkで次に行う設計・実装・検証に影響すると分かったら、その主題を扱う本文に書く。既存の本文の範囲に収まらない主題は、新たな本文にまとめ、その範囲を担う索引から案内する。何が分かっているか、どの条件で成り立つか、何を根拠にそう言えるかを、以前の会話を読んでいない相手にも分かる形で示す。採用した方針、観測で確かめた事実、まだ確かめる必要がある点は、それぞれの文意から読み分けられるようにする。

たとえばセーブスロットを追加するWorkで「並べ替えても選択対象を保つため、表示番号とは別に保存IDで対象を識別する」と決めたら、その理由と適用範囲を `context/` に書く。「選択のテストは完了し、上書き先の検証が残っている」という現在地は `STATE.md` に置く。根拠になったプロジェクト仕様や、合意したときの原文・検証出力が必要な場合は、その該当箇所への参照を添える。Workドキュメントの各部の役割（参照：`dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md#workドキュメントに書くこと`）

## 主題を分け、索引から選んで読む

`context/` の下に主題ごとのフォルダを設ける。名前、分割・統合の境界、階層の深さは、そのWorkで何を一緒に理解する必要があるかを踏まえ、主体がSERA哲学に従って決める。`context/INDEX.md` から主題をラベルで案内する。独立した入口を設けた主題では、その索引から内部を案内する。索引の運用とラベルの書式はAODに従う。AOD-NAVIGATION技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NAVIGATION.md`）・AOD-LABEL技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-LABEL.md`）

次は、このWorkの `context/INDEX.md` に置くラベルの例である。

```markdown
- [Slot selection](./slots/INDEX.md) — How selection and overwriting identify the displayed slot after reordering.
- [Save data](./save-data/INDEX.md) — How save IDs are assigned and where their uniqueness has been verified.
```

「並べ替えた後も同じセーブを選べるか」なら、まず選択を扱う本文を読む。「別の端末のスロット1も同じセーブか」なら、表示番号と保存IDの両方が関わる。必要な主題を選び、IDの一意性を確認したのが同一端末内までなら、その条件を保ったまま、端末間での識別は追加確認が必要だと判断する。索引だけで所在が分からないときは対象の用語で検索できる。判断の根拠とその限界が分かったところで読み終える。

## 共有された版から作業を再開する

1. **再開地点をつかむ。** 会話を切り替えたAIや別の担当者は、引き継ぐ版のWorkドキュメントを開く。`STATE.md` でどこまで確認できたかと次の作業を確かめ、判断に必要な前提や未決事項を `context/INDEX.md` から選んで読む。再開に十分な根拠が得られれば、そのまま作業に進める。共有する版と引継ぎ（参照：`dev-methodology/work/LIFECYCLE.md#担当が替わるときに引き継ぐ`）
2. **当時の発言や結果が判断を左右するときは、原記録と照合する。** 本文に出典への参照があれば該当箇所を直接開く。所在が分からなければ、Workドキュメントの `records/INDEX.md` から、ラベルを使って該当するthread、取り込み回、発言・資料・検証出力を選ぶ。以前のWorkから引き継いだ原記録が移管済みなら、管理用リポジトリの原記録の索引から、引継ぎ元のWork Identityに対応する移管先（参照：`dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md#終了後に作業文書を削除する`）を開く。当時の合意や観測の範囲を確かめ、それが現在の契約や対象の版にも当てはまるかを判断する。AOD-RECORDS技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md#保存と利用の関係`）
3. **後の判断に使う知識を同じ主題の本文に返す。** 照合で新たに分かったことや訂正、その適用条件と出典を `context/` の該当箇所に反映する。根拠が足りない点は未確認として残す。次の作業や残件も変わった場合は `STATE.md` を更新する。

たとえば引継ぎ時に「保存IDの一意性は確認済み」とだけ書かれ、次の担当AIが端末間同期を扱うとする。元のテスト出力を開き、確認対象が一台の端末内に限られていたと分かれば、保存IDの本文にその範囲と出力への参照を記す。次の担当者は、同一端末内の結果を利用し、端末をまたぐ場合の検証から再開できる。

## 前提や判断が変わったときに更新する

後の判断に影響する知識を得た主体は、その主題を扱う本文を開き、現在有効な結論・条件・根拠を更新する。他の担当者も同じ箇所を更新していたら、双方の根拠と適用範囲を照合して共有する版に反映する。たとえば別端末で生成した保存IDが衝突すると確認したら、IDを扱う本文に観測条件と結果を反映する。端末間の同期方式が未決なら、その点は未決として示す。主題を移動・分割したときや、本文で扱う範囲が変わったときは、親のラベルと関係する参照先も一緒に直す。

判断の変更がWorkの契約に及ぶ場合は、Work Identityと達成条件を確かめ、変更が及ぶ文書に現在の契約を反映する。WORK-ISSUE技法の適用時は専用Issueの本文も更新する。Work終了時にプロジェクト文書へ反映する知識は、終了手順2に従って選ぶ。Workにおける乖離と再定義の例（参照：`dev-methodology/work/DIVERGENCE.md`）・Workの終了手順（参照：`dev-methodology/work/LIFECYCLE.md#成果を確かめ仕事を終える`）
