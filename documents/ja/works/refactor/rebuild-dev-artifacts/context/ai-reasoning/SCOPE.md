# AIの判断と行動の範囲

- updated_at: 2026-12-19-07-01-33

## 創案者と合意した方針

開発主体としてのAIが、[SERA開発哲学](../../../../../../../canon/dev-philosophy/SERA.md)を判断の最上位の基準とすることを、この方法論の根底に明記する。AIは引き受けた責務の範囲で、プロジェクトの目的、契約、その時点のコンテキストに照らして自律的に判断し、行動する。[開発方法論の共通規則](../../../../../../../canon/dev-methodology/METHODOLOGY.md#方法論を適用する範囲)も、各方法論が規定する範囲の外での判断をAIに委ねている。

必須の規定は、判断の優先関係やユーザーの指示を仰ぐ例外など、明示する理由があるものに絞る。AIの思考を助ける指針は、状況に応じて主体が利用できる観点として示す。たとえば、設計の議論で「いま決めたいのは責務の境界か、具体的な実現方法か」と捉え直すことが役立つ場合がある。これは記述例であり、毎回の実施を求める手順ではない。[AOD-COMPOSITION](../../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-COMPOSITION.md)に従い、判断に役立つ観点を直接伝えてNALを避ける。

AIが[自身の認識を維持・更新すること](../../../../../../../canon/dev-methodology/ai-reasoning-and-action/ARA.md#自身の認識の維持と更新)をARAの基本責務に含めた。判断の根拠を確認する際は、まずWORK-CONTEXTやAODなど既存の方法論の手順を使う。実践でそれでも対処できない問題が明らかになった場合に、ARA固有の手順を検討する。

## 境界を確かめる事例

- **不具合調査。** 調査結果の報告までを依頼した場合と、調査後に継続して追う価値のある発見をSituationに登録する判断まで委ねた場合を比べる。登録する一件の定め方や管理方法は[AOD-SITUATION](../../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md)が扱う。
- **公開手順。** 検証を依頼されたAIが必要な入口の不足を見つけた場合、公開手順を制定する判断まで事前に委ねられているかが問題になる。既存の手順の変更・廃止にも同じ問いがある。入口が不足したときのユーザーへの明示や対応方法は[DIM-PROCEDURE](../../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-PROCEDURE.md#必要な公開手順がないとき)が扱う。

## 名称と現在の規則

正式名は[AI思考・行動方法論（AI Reasoning and Action、略称ARA）](../../../../../../../canon/dev-methodology/ai-reasoning-and-action/ARA.md)とした。AIが判断に至るまでの思考と、その判断に基づく行動の両方を名称に含めた。引き受けた責務の範囲での自律性は定義に表した。[SCBの定義の一体性](../../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d1-2)

[ARA-COORDINATION](../../../../../../../canon/dev-methodology/ai-reasoning-and-action/TECHNIQUE-ARA-COORDINATION.md)は事前通達・合意・結果報告を定め、5方法論が対象の行為を指定している。Situationの新規登録と、公開手順の新設・廃止・公開契約の変更には明示的合意が必要である。対象の行為と作用を含む事前委任があれば、その合意を使える。[判断の委任に関するSituation](../../../../../situations/request/ai-reasoning-methodology/INDEX.md)で両方の事例を扱う。

## documents-artifactsの調査から得た五つの論点

旧版の `7bc486d` にある `artifacts/design-principles/AI_WORKFLOW.md` と、`9ba7a43` の `artifacts/operation/`、`artifacts/safety/`、評価シナリオを照合した。

1. **依頼と行動範囲。** [ARAの五つの責務](../../../../../../../canon/dev-methodology/ai-reasoning-and-action/ARA.md#開発主体としての責務)は複数の活動やセッションにわたって続く。Work全体と自身に委ねられた範囲を区別し、新たな指示や状況に応じて認識を更新する。作業の管理にはWork方法論を、継続して追う状況にはAOD-SITUATIONを適用する。
2. **曖昧さへの対処。** [ARA-AUTONOMY](../../../../../../../canon/dev-methodology/ai-reasoning-and-action/TECHNIQUE-ARA-AUTONOMY.md)を採用した。A1は確定事項の遂行、A2は既存の契約や状況からの導出、A3は未決事項の制定、A4は判断と行動の包括的な事前委任を表す。指定がなければA2を使う。
3. **終了行為と報告。** Workの終了処理や文書の更新で、成果・根拠・残る責務を関係者が辿れるようにする。[ARA-COORDINATION](../../../../../../../canon/dev-methodology/ai-reasoning-and-action/TECHNIQUE-ARA-COORDINATION.md#相手に直接伝える)で、依頼者に直接伝える内容と詳しさを定めた。調査の途中でも、再現条件が分かればその事実と未確認の範囲を伝えられる。
4. **操作権限。** A4では、責務の履行に必要かつ妥当な行為とその作用を、一つずつ列挙せずに委任できる。委任が及ぶ範囲でL3の明示的合意が成立し、事前通達と結果報告は続く。操作権限や禁止事項は全段階で守る。決定権のあるユーザーの直近の明示指示を対象範囲で優先し、解消できない矛盾を報告して該当部分だけ保留し、判断と許可を求める。
5. **診断と復旧。** 人間の開発者にも役立つため、どこで規定するかは保留する。
