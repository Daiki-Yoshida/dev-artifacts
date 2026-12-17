# 方法論・技法間の関係

- updated_at: 2026-12-18-03-40-28

```yaml
importance: 4
```

[共通規則](../../../../../canon/dev-methodology/METHODOLOGY.md)は、実践を求める事項から実行可能な技法まで辿れることを求める。創案者は、一つの方法論が抽象的な契約と具体的な手順をともに定義できることを確認した。複数の方法論や技法が同じ結果の実現に関わるとき、相互の関係をどう表すかが未決である。

[DIM](../../../../../canon/dev-methodology/development-infrastructure-management/DIM.md)では、DIM-ENVIRONMENTが子技法としてDIM-DOCKERを包含する。Dockerの手順は一つの環境を撤収する契約を具体化する。DIMは対応する定義の特定をPSMに依存する。どの関係が採用や継承に影響し、どの関係に手順や提供元への参照が必要かを検討する。

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md)では[責務の分担](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/RESPONSIBILITIES.md)を例にこの違いを検討した。具体的な採用範囲は[discussion/execution-environment](../execution-environment/INDEX.md)で追う。

[依存と技法の対話、発言7〜16](../../../../records/dev-methodology-common-rules/2026-12-18-01-dependencies-and-techniques/DIALOGUE.md)・[責務と具体性の対話、発言1〜14](../../../../records/dev-methodology-common-rules/2026-12-18-02-scope-and-concreteness/DIALOGUE.md)・[SCB D5.4](../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d5-4)
