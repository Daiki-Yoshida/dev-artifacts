# 方法論共通規則における実用性と抽象度

- updated_at: 2026-12-16-03-37-38

```yaml
importance: 4
```

創案者は、開発方法論は適用する開発哲学との関係で具象側にあり、別の実践に対しては抽象を定義し得ると明確にした。以前の草案では読み手が実行に移せなかった。この問題を、すべての技法に具体的な技術指定が必要だと過度に一般化していた。この違いを `METHODOLOGY.md` でどう表すかは未決である。

例えば、主体は必要なときに環境を一括撤収できる。Dockerでの実現では、撤収後の `docker ps -a` に対象のコンテナが残らず、再利用するデータが保たれる。DevArtifactsが伝えたい具体的な手順を維持しながら、それぞれの階層で利用可能な契約をどう記述できるかを検討する。

創案者は、方法論が抽象を定義し得ることはSCB D0.5とD1.3から導出できると判断した。[discussion/sipm-responsibilities](../sipm-responsibilities/INDEX.md) ではDockerの実践を体系化する際にこの区別を検証する。

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md) — [責務と抽象度の検討記録](../../../works/refactor/rebuild-dev-artifacts/context/philosophy/METHODOLOGY-BOUNDARIES.md) (`2026-12-16-03-37-38`)に議論の背景と未決事項を整理した。

[対話原文の発言10・17〜20](../../../../records/dev-methodology-common-rules/2026-12-16-01-relative-abstraction/DIALOGUE.md) · [方法論の共通規則](../../../../../canon/dev-methodology/METHODOLOGY.md) (`2026-12-13-21-22-55`) · [SCB D0.5](../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d0-5) (`2026-12-16-03-37-38`) · [SCB D1.3](../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d1-3) (`2026-12-16-03-37-38`)
