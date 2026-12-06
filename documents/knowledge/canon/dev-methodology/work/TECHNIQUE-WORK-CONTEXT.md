# WORK-CONTEXT開発技法

- updated_at: 2026-12-06-15-05-36

**WORK-CONTEXTは、WORK-DOCUMENTSの子技法である。一件のWorkで判断に使う知識を主題ごとに整理し、元の会話を持たない担当者やAIが、必要なときに必要な範囲を取り出して使えるようにする。** 適用先は `documents/works/<work-type>/<work-name>/context/` である。[WORK-DOCUMENTS開発技法](TECHNIQUE-WORK-DOCUMENTS.md)

## 判断に必要な知識を残す

ある前提や判断が、そのWorkで次に行う設計・実装・検証に影響すると分かったら、その主題を扱う本文に書く。既存の本文の範囲に収まらない主題は、新たな本文にまとめ、親の索引から案内する。何が分かっているか、どの条件で成り立つか、何を根拠にそう言えるかを、以前の会話を読んでいない相手にも分かる形で示す。採用した方針、観測で確かめた事実、まだ確かめる必要がある点は、それぞれの文意から読み分けられるようにする。

たとえばセーブスロットを追加するWorkで「並べ替えても選択対象を保つため、表示番号とは別に保存IDで対象を識別する」と決めたら、その理由と適用範囲を `context/` に書く。「選択のテストは完了し、上書き先の検証が残っている」という現在地は `STATE.md` に置く。根拠になったプロジェクト仕様や、合意したときの原文・検証出力が必要な場合は、その該当箇所への参照を添える。[Workドキュメントの各部の役割](TECHNIQUE-WORK-DOCUMENTS.md#workドキュメントに書くこと)

## 主題を分け、索引から選んで読む

`context/` の下に主題ごとのフォルダを設ける。名前、分割・統合の境界、階層の深さは、そのWorkで何を一緒に理解する必要があるかを踏まえ、主体がSERA哲学に従って決める。`context/` と各文書フォルダの `INDEX.md` には、直下の対象を案内するラベルを置く。索引の運用とラベルの書式はAODに従う。[NAVIGATION技法](../ai-oriented-documentation/TECHNIQUE-NAVIGATION.md)・[Label技法](../ai-oriented-documentation/TECHNIQUE-LABEL.md)

次は、このWorkの `context/INDEX.md` に置くラベルの例である。

```markdown
- [Slot selection](slots/INDEX.md) — How selection and overwriting identify the displayed slot after reordering.
- [Save data](save-data/INDEX.md) — How save IDs are assigned and where their uniqueness has been verified.
```

「並べ替えた後も同じセーブを選べるか」なら、まず選択を扱う本文を読む。「別の端末のスロット1も同じセーブか」なら、表示番号と保存IDの両方が関わる。必要な主題を選び、IDの一意性を確認したのが同一端末内までなら、その条件を保ったまま、端末間での識別は追加確認が必要だと判断する。索引だけで所在が分からないときは対象の用語で検索できる。判断の根拠とその限界が分かったところで読み終える。

## 前提や判断が変わったときに更新する

新しい根拠が得られたら、それまでの前提や判断を記した本文を開き、現在有効な結論・条件・根拠に更新する。たとえば別端末で生成した保存IDが衝突すると確認したら、IDを扱う本文に観測条件と結果を反映する。端末間の同期方式が未決なら、その点は未決として示す。主題を移動・分割したときや、本文で扱う範囲が変わったときは、親のラベルと関係する参照先も一緒に直す。

判断の変更がWorkの契約に及ぶ場合は、Work IdentityとWork Issueの扱いを確認する。Work終了時にプロジェクト文書へ反映する知識は、終了手順2に従って選ぶ。[乖離が見えたとき](DIVERGENCE.md)・[Workの終了手順](LIFECYCLE.md#成果を確かめ仕事を終える)
