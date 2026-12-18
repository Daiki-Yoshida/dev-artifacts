# AIの判断と行動の範囲

- updated_at: 2026-12-19-01-07-18

## 創案者と合意した方針

開発主体としてのAIが、[SERA開発哲学](../../../../../../../canon/dev-philosophy/SERA.md)を判断の最上位の基準とすることを、この方法論の根底に明記する。AIは引き受けた責務の範囲で、プロジェクトの目的、契約、その時点のコンテキストに照らして自律的に判断し、行動する。[開発方法論の共通規則](../../../../../../../canon/dev-methodology/METHODOLOGY.md#方法論を適用する範囲)も、各方法論が規定する範囲の外での判断をAIに委ねている。

必須の規定は、判断の優先関係やユーザーの指示を仰ぐ例外など、明示する理由があるものに絞る。AIの思考を助ける指針は、状況に応じて主体が利用できる観点として示す。たとえば、設計の議論で「いま決めたいのは責務の境界か、具体的な実現方法か」と捉え直すことが役立つ場合がある。これは記述例であり、毎回の実施を求める手順ではない。[AOD-COMPOSITION](../../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-COMPOSITION.md)に従い、判断に役立つ観点を直接伝えてNALを避ける。

## 境界を確かめる事例

- **不具合調査。** 調査結果の報告までを依頼した場合と、調査後に継続して追う価値のある発見をSituationに登録する判断まで委ねた場合を比べる。登録する一件の定め方や管理方法は[AOD-SITUATION](../../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md)が扱う。
- **公開手順。** 検証を依頼されたAIが必要な入口の不足を見つけた場合、公開手順を制定する判断まで事前に委ねられているかが問題になる。既存の手順の変更・廃止にも同じ問いがある。入口が不足したときのユーザーへの明示や対応方法は[DIM-PROCEDURE](../../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-PROCEDURE.md#必要な公開手順がないとき)が扱う。

## 名称と未決事項

正式名は[AI思考・行動方法論（AI Reasoning and Action、略称ARA）](../../../../../../../canon/dev-methodology/ai-reasoning-and-action/ARA.md)とした。AIが判断に至るまでの思考と、その判断に基づく行動の両方を名称に含めた。引き受けた責務の範囲での自律性は定義に表した。[SCBの定義の一体性](../../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d1-2)

[判断の委任に関するSituation](../../../../../situations/request/ai-reasoning-methodology/INDEX.md)で上記の事例を追っている。具体的な優先関係、事前の委任、ユーザーの指示を仰ぐ例外条件、採用条件・採用依存、技法や指針の構成は未決である。
