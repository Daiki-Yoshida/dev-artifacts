# AIの判断と行動の範囲

- updated_at: 2026-12-19-05-23-32

## 創案者と合意した方針

開発主体としてのAIが、[SERA開発哲学](../../../../../../../canon/dev-philosophy/SERA.md)を判断の最上位の基準とすることを、この方法論の根底に明記する。AIは引き受けた責務の範囲で、プロジェクトの目的、契約、その時点のコンテキストに照らして自律的に判断し、行動する。[開発方法論の共通規則](../../../../../../../canon/dev-methodology/METHODOLOGY.md#方法論を適用する範囲)も、各方法論が規定する範囲の外での判断をAIに委ねている。

必須の規定は、判断の優先関係やユーザーの指示を仰ぐ例外など、明示する理由があるものに絞る。AIの思考を助ける指針は、状況に応じて主体が利用できる観点として示す。たとえば、設計の議論で「いま決めたいのは責務の境界か、具体的な実現方法か」と捉え直すことが役立つ場合がある。これは記述例であり、毎回の実施を求める手順ではない。[AOD-COMPOSITION](../../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-COMPOSITION.md)に従い、判断に役立つ観点を直接伝えてNALを避ける。

## 境界を確かめる事例

- **不具合調査。** 調査結果の報告までを依頼した場合と、調査後に継続して追う価値のある発見をSituationに登録する判断まで委ねた場合を比べる。登録する一件の定め方や管理方法は[AOD-SITUATION](../../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md)が扱う。
- **公開手順。** 検証を依頼されたAIが必要な入口の不足を見つけた場合、公開手順を制定する判断まで事前に委ねられているかが問題になる。既存の手順の変更・廃止にも同じ問いがある。入口が不足したときのユーザーへの明示や対応方法は[DIM-PROCEDURE](../../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-PROCEDURE.md#必要な公開手順がないとき)が扱う。

## 名称と現在の規則

正式名は[AI思考・行動方法論（AI Reasoning and Action、略称ARA）](../../../../../../../canon/dev-methodology/ai-reasoning-and-action/ARA.md)とした。AIが判断に至るまでの思考と、その判断に基づく行動の両方を名称に含めた。引き受けた責務の範囲での自律性は定義に表した。[SCBの定義の一体性](../../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d1-2)

[ARA-COORDINATION](../../../../../../../canon/dev-methodology/ai-reasoning-and-action/TECHNIQUE-ARA-COORDINATION.md)は事前通達・合意・結果報告を定め、5方法論が対象の行為を指定している。Situationの新規登録と、公開手順の新設・廃止・公開契約の変更には明示的合意が必要である。対象の行為と作用を含む事前委任があれば、その合意を使える。[判断の委任に関するSituation](../../../../../situations/request/ai-reasoning-methodology/INDEX.md)は引き続き見直しの対象としている。

## documents-artifactsの調査から得た五つの論点

旧版の `7bc486d` にある `artifacts/design-principles/AI_WORKFLOW.md` と、`9ba7a43` の `artifacts/operation/`、`artifacts/safety/`、評価シナリオを照合した。論点1と3はARAの基本契約とARA-COORDINATIONに反映した。

1. **依頼と行動範囲。** [ARAの四つの責務](../../../../../../../canon/dev-methodology/ai-reasoning-and-action/ARA.md#開発主体としての責務)は複数の活動やセッションにわたって続く。Work全体と自身に委ねられた範囲を区別し、新たな指示や状況に応じて認識を更新する。作業の管理にはWork方法論を、継続して追う状況にはAOD-SITUATIONを適用する。
2. **曖昧さへの対処。** 創案者はこの論点を取り入れたい。曖昧な行為を保留して確認する段階から、許可された範囲で委ねられた目的の達成手段を自ら選ぶ段階まで、裁量を一次元で指定する案がある。名称・段階・COORDINATIONとの関係は未決である。
3. **終了行為と報告。** Workの終了処理や文書の更新で、成果・根拠・残る責務を関係者が辿れるようにする。[ARA-COORDINATION](../../../../../../../canon/dev-methodology/ai-reasoning-and-action/TECHNIQUE-ARA-COORDINATION.md#相手に直接伝える)で、依頼者に直接伝える内容と詳しさを定めた。調査の途中でも、再現条件が分かればその事実と未確認の範囲を伝えられる。
4. **操作権限。** 技術的に実行できること、操作の許可、判断の委任をCOORDINATIONと併せて検討する。広い裁量を与える案では、既存の合意がどの作用まで含むかが論点になる。
5. **診断と復旧。** 人間の開発者にも役立つため、どこで規定するかは保留する。
