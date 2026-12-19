# 初回配布に向けた開発方法論の検討

- updated_at: 2026-12-20-07-01-03

創案者は**プログラミング設計・実装方法論（Programming Design and Implementation、略称PDI）**を採用し、英語のディレクトリ名を `programming-design-and-implementation` とした。PDIはプログラミングという行為を対象とし、製品コード、テスト、開発用スクリプトのプログラミングも含む。設計と実装は責務を区別し、一つの方法論で扱う。[初回配布の範囲](../../../../../situations/discussion/first-pack-scope/SITUATION.md)は未決である。

## 検討順序

1. **プログラミングの設計・実装（PDI）。** 創案者の欲求は、プログラミングにおいてもSERAに従うことにある。旧 `documents-artifacts` からは具体的な手法と実行手順だけを抽出する。それぞれをSERAと、PDIが既に扱っている責務に照らして評価する。
2. **変更・互換性管理。** 創案者は、利用側と実装側が別々に更新される場合や、保存済みデータを後の版で使う場合の保証を[PDI-COMPATIBILITY技法](../../../../../../../canon/dev-methodology/programming-design-and-implementation/TECHNIQUE-PDI-COMPATIBILITY.md)で扱うことを決めた。旧形式のまま利用できるようにするか、新形式への変換で必要な意味を保てるかは、利用側との契約による。創案者は[ほかの方法論に固有の手順](../../../../../situations/discussion/methodology-specific-migrations/INDEX.md)の検討を保留した。
3. **診断・復旧。** 創案者は[共通手順の追加](../../../../../situations/discussion/diagnosis-and-recovery/INDEX.md)を保留した。SERAに基づき、対象を扱う各方法論に具体的な対処を委ねる。記録・保全にはAOD、テスト・検証にはDTVを適用する。
4. **既存方法論の補強。** [DTV-SOFTWARE技法](../../../../../../../canon/dev-methodology/development-testing-and-verification/TECHNIQUE-DTV-SOFTWARE.md#同じ契約を複数の実装で確かめる)に複数の実装で共通契約を確かめる例を加えた。[AOD方法論](../../../../../../../canon/dev-methodology/ai-oriented-documentation/AOD.md#外部が保守する文書を利用する)で外部が保守する文書の更新責務を分け、[AOD-NAVIGATION技法](../../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NAVIGATION.md#内容と案内を一緒に更新する)で文書や節の移動時に本文の参照も確認する。[GVC方法論](../../../../../../../canon/dev-methodology/git-version-control/GVC.md)では、Gitによる記録・分岐・共有・統合を一体として扱う。すべてのプロジェクトでGVCと命名・コミット・pushの各技法を採用する。
5. **初回配布範囲の選定。** 利用先のAIに遂行してほしい活動を起点にする。各活動に必要な手順と依存先を特定し、[配布物だけ](./PACK-BOUNDARY.md)で遂行できるか確かめる。

## 旧版調査を終えるまでの合意事項

1. 既存プロジェクトの手順や環境にDIMを段階的に導入するための独立した技法が必要か判断する。
2. 破壊的操作の保護を[作業対象の管理責務と操作権限](../../../../../situations/discussion/work-targets-and-authority/SITUATION.md)の論点に含めて保留する。
3. 旧版の具体的な手順を取り込むための調査を一区切りとする。
4. 初回配布の範囲を検討する。採用範囲は創案者が確定する。

## 検討結果

初回配布の検討に向けた[旧版](./PACK-BOUNDARY.md)との比較は一区切りとした。旧配布物の42ファイルと評価シナリオ38件を比較の参考にした。新しい配布物でのシナリオ実行はこれからである。

DIMの段階的導入は[既存プロジェクトの例](../../../../../../../canon/dev-methodology/development-infrastructure-management/DIM.md#既存プロジェクトに段階的に導入する例)で示した。DIM-PROCEDUREで公開手順の契約を保ち、DIM-ENVIRONMENTとDIM-DOCKERで実行環境を移し、DTVで動作を確かめる。段階を分けること自体に独立した技法が担う責務は見当たらない。公開契約を変える際に以前の入口をいつまで維持するかは別の論点である。これと破壊的操作の保護は、それぞれのSituationで引き続き扱う。

次に決めるのは[初回配布で支える活動の範囲](./FIRST-PACK.md)である。

## PDIを考える前提

PDIを見直すときは、プログラミングを行う主体がSERAを誤って解釈し得る箇所、必要な保証を見落とし得る箇所、特定の手順を必要とする箇所を探す。創案者は、PDIに記載のない手法も含めて主体自身の知識や経験を活用してほしいと考えている。実践例では、実現方法を選ぶ自由を保ちながら、保証をどう満たすかを示せる。[PDIの技法の適用](../../../../../../../canon/dev-methodology/programming-design-and-implementation/PDI.md#技法の適用)

創案者は、オブジェクトを用いたプログラミングを通じて、責務や境界について独自の解釈を育てた。このプログラミング観を開発全般に一般化したものがSERAであり、PDIではそのSERAをプログラミングに持ち帰る。創案者は、元来のオブジェクトという捉え方を、関数やその内部からプログラム全体まで広げて適用することには限界があるのではないかと考えている。

PDIの議論や本文では、相反する主張が混在する総称を避け、扱う考え方を個別に名指す。創案者はカプセル化を重視し、SOLIDの個々の原則にも重要な知見があると考えている。各原則をどう解釈し、誰のどの責務について、どの範囲で用いるのかを明らかにし、採否と実現方法をSERAに照らして判断する。たとえばカプセル化を論じるなら、利用側が何に依存でき、実装側が何を内部で自由に決められるかを示す。

クラス、インターフェイス、関数、構造体、モジュールなどは言語が提供する仕組みであり、まとまりを定義する初めから、それらの実際の性質を考慮できる。一つのプログラミング行為の中で、責務の定義とその実装を同時に行うこともある。

## PDIにおける性能

創案者は、特に座標管理や経路探索などの基盤で、回避できる性能の悪化を予防したいと考えている。規模や数値目標が未定でも、将来の拡張に備えてこれらの処理を軽く保つことは現在の目的として成立する。特定の最適化手段が必要かは、SERAのAON原則に従って別に判断する。[PDI-PERFORMANCE技法](../../../../../../../canon/dev-methodology/programming-design-and-implementation/TECHNIQUE-PDI-PERFORMANCE.md)では、座標を繰り返し走査する場合と、探索ごとに一度だけ集合を作る場合の得失を例示した。

## 項目1と2の議論の出発点

旧版の[設計](https://github.com/Daiki-Yoshida/dev-artifacts/tree/8b466a69f87033a86b602120892d9740f8528ffb/artifacts/design)・[実装](https://github.com/Daiki-Yoshida/dev-artifacts/tree/8b466a69f87033a86b602120892d9740f8528ffb/artifacts/implementation)に関する指針と38件の評価シナリオの定義を検討材料にする。調査ではこれらを `b89df24` 時点の6方法論と照合した。シナリオの再実行は行っていない。

[提供側の互換性を扱うシナリオ](https://github.com/Daiki-Yoshida/dev-artifacts/blob/8b466a69f87033a86b602120892d9740f8528ffb/tests/scenarios/provider-compatibility-gate/PROMPT.md)では、既存のインターフェイスに必須の `health()` を追加すると、`send()` の呼び出し側はそのまま動く一方、既存の実装が契約を満たせなくなる。初めてその契約を公布するときと、他の主体が依存し始めてから変更するときを比較する。どの責務をまとめるかはSERAに照らして考える。維持する保証の検証は既に[DTV-REGRESSION技法](../../../../../../../canon/dev-methodology/development-testing-and-verification/TECHNIQUE-DTV-REGRESSION.md)で扱っている。
