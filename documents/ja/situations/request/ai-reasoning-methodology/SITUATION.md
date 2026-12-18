# AIの思考と判断の委任

- updated_at: 2026-12-19-01-07-18

```yaml
importance: 3
```

創案者は、AIがSERAに基づいて自律的に判断し、例外としてユーザーの指示を仰ぐ場面を定める方針を選んだ。具体的な委任の範囲は未決である。具体例は、不具合の調査を依頼する場合と、継続して把握する価値のある発見をSituationとして登録するところまで依頼する場合の違いである。

AOD-SITUATIONは一件の記述と管理の方法を扱う。

もう一つの例は、[DIM-PROCEDURE技法](../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-PROCEDURE.md)で扱う公開手順である。検証を依頼されたAIが、新しい入口の必要性に気づいたとき、その制定は誰が判断するか。事前の委任に基づいてAI自身が判断できる範囲と、別の主体に判断を委ねる場面を検討する。既存の公開手順の変更・廃止も同じ論点を含む。

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md) — AOD-SITUATIONの制定中にこの論点を認識し、[ARA方法論で扱う委任の範囲](../../../works/refactor/rebuild-dev-artifacts/context/ai-reasoning/INDEX.md)を検討している。

[委任の扱いについての創案者の判断](../../../works/refactor/rebuild-dev-artifacts/context/self-application/AOD.md#プロジェクトの状況) (`2026-12-14-06-24-07`) · [Situationの制定の契機](../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md#制定の契機) (`2026-12-14-06-18-39`)
