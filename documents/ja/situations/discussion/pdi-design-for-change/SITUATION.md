# PDIにおける拡張性・変更容易性・保守性

- updated_at: 2026-12-20-08-55-09

```yaml
importance: 2
```

創案者は、SOLIDの各原則をSERAに照らして検討する中で、拡張性・変更容易性・保守性についてPDIにどこまで具体的な実践方法を追加するかの判断を保留した。

[PDI](../../../../../canon/dev-methodology/programming-design-and-implementation/PDI.md#技法の適用)では、適用される契約を履行する範囲で、主体が既存の設計知識を使って実現方法を選ぶ。[SCBの分割判断](../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d5-4)に基づき、[現行の技法](../../../../../canon/dev-methodology/programming-design-and-implementation/INDEX.md)では責務の分割と統合、継承先が維持する保証、インターフェイスの範囲、独立した契約への依存を扱う。

再検討の際は、ゲーム側が物理攻撃と魔法攻撃の関係を一体で管理する場合と、MODの作者が攻撃属性を追加できると約束する場合を比べる。将来の拡張を容易にしたいという欲求があるとき、どの変更をどの境界で受け入れるか。変更理由の違いから責務を見直す場面や、拡張の仕組みを設ける場面について、現行の技法で判断しづらい点が残るかを確かめる。

[`refactor/rebuild-dev-artifacts`](https://github.com/Daiki-Yoshida/dev-artifacts/blob/1096b91063b6418ec7b842e3644b70502ce2da2f/documents/ja/works/refactor/rebuild-dev-artifacts/INDEX.md) では、[PDIの検討方針](https://github.com/Daiki-Yoshida/dev-artifacts/blob/1096b91063b6418ec7b842e3644b70502ce2da2f/documents/ja/works/refactor/rebuild-dev-artifacts/context/distribution/METHODOLOGY-REVIEW.md#pdiを考える前提)に沿って、実践方法を追加する必要性を検討した。[既存の設計知識の活用に関する対話、113〜127件目](../../../../records/dev-methodology-programming-design-and-implementation/2026-12-20-01-pdi-foundations-and-techniques/DIALOGUE.md)
