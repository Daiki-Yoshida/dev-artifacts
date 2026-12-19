# 再構成の現状

- updated_at: 2026-12-20-00-49-39

## 現在地

Work [`refactor/rebuild-dev-artifacts`](INDEX.md) を進めている。[開発方法論の索引](../../../../../canon/dev-methodology/INDEX.md)にはWork・AOD・PSM・DIM（仮称）・DTV・ARA・PDIがある。ROOTとLAYOUTは引き続き仕様案である。このブランチの `artifacts/` には現在も `.gitkeep` だけがある。[Work Issue #229](https://github.com/Daiki-Yoshida/dev-artifacts/issues/229)

[CANON](../../../../../canon/INDEX.md)はプロジェクトルートに置く。[原記録の保管場所](../../../../records/INDEX.md)では、CANONとプロジェクトの資料をthreadごとにまとめる。[自己適用規則](../../../SELF-APPLICATION.md#canon原記録配布)

## 現在の議論

プログラミングを行うすべてのプロジェクトで[プログラミング設計・実装方法論（PDI方法論）](../../../../../canon/dev-methodology/programming-design-and-implementation/PDI.md)を必ず採用する。共通の採用依存はない。[PDIの9技法](../../../../../canon/dev-methodology/programming-design-and-implementation/INDEX.md)もこの採用条件と採用依存を継承する。創案者は性能上の問題を予防し、将来の拡張に備えた余裕を保つために[PDI-PERFORMANCE技法](../../../../../canon/dev-methodology/programming-design-and-implementation/TECHNIQUE-PDI-PERFORMANCE.md)を採用した。非同期・並行処理について既存技法を補強するかは未決である。個々の設計原則をどう解釈するかは[PDIを考える前提](context/distribution/METHODOLOGY-REVIEW.md)に記した。創案者は変更・互換性管理を独立した方法論として扱うかの検討を保留した。

## 既存の方法論と適用状況

[AI思考・行動方法論（ARA方法論）](../../../../../canon/dev-methodology/ai-reasoning-and-action/ARA.md)の名称が決まった。SERAに基づく自律的な判断と、必須の規則と任意の指針の区別を本文に反映した。[ARA-SECRETS技法](../../../../../canon/dev-methodology/ai-reasoning-and-action/TECHNIQUE-ARA-SECRETS.md)で、秘密情報を読み込まないための行動と、誤って読み込んだ場合の自己申告を定めた。[ARA-COORDINATION技法](../../../../../canon/dev-methodology/ai-reasoning-and-action/TECHNIQUE-ARA-COORDINATION.md)の三段階を5方法論の12か所に適用した。[ARAの五つの責務と直接の報告](context/ai-reasoning/SCOPE.md)を本文に反映した。[ARA-AUTONOMY技法](../../../../../canon/dev-methodology/ai-reasoning-and-action/TECHNIQUE-ARA-AUTONOMY.md)は裁量を四段階で定める。指定がなければA2を使う。A4の包括的な事前委任が及ぶ範囲では、L3の事前通達・結果報告を保ち、再承認を待たずに実行できる。

[現在の責務の分担](context/development-environment/RESPONSIBILITIES.md)では、PSMは保守元・配置・版の対応を維持する。DIMは環境と開発主体が利用する操作、その自動化をまとめて扱う。創案者は[開発テスト・検証方法論（DTV）](../../../../../canon/dev-methodology/development-testing-and-verification/INDEX.md)と命名し、分野を横断してテストと検証を一つの方法論で扱うことにした。

[DIM-CENTER](../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-CENTER.md)とDIM-DOCKERは[DIM-ENVIRONMENTの現行の採用範囲](../../../../../canon/dev-methodology/development-infrastructure-management/DIM.md#採用条件と採用依存)を共有する。初版ではMakeを利用できる環境でDIM-PROCEDUREとDIM-MAKEをともに必須とする。創案者は[CI技法の検討](../../../situations/discussion/continuous-integration/INDEX.md)を保留した。

DTV直下の汎用技法は、テスト自身を設計・保守する[DTV-TEST](../../../../../canon/dev-methodology/development-testing-and-verification/TECHNIQUE-DTV-TEST.md)、前提条件を再現する[DTV-FIXTURE](../../../../../canon/dev-methodology/development-testing-and-verification/TECHNIQUE-DTV-FIXTURE.md)、変更後も維持する契約を再検証する[DTV-REGRESSION](../../../../../canon/dev-methodology/development-testing-and-verification/TECHNIQUE-DTV-REGRESSION.md)である。[DTV-SOFTWARE](../../../../../canon/dev-methodology/development-testing-and-verification/TECHNIQUE-DTV-SOFTWARE.md)は操作に応じて三技法を利用し、テストコード、データの隔離、自動回帰テストと静的検査を扱う。主体がSERAと対象の契約に照らして[検証方法と根拠の十分性を判断する](../../../../../canon/dev-methodology/development-testing-and-verification/DTV.md#検証方法と根拠の判断)。該当する技法が定める範囲ではその手順に従う。

テストと検証を[開発サイクルに組み込み](../../../../../canon/dev-methodology/development-testing-and-verification/DTV.md#開発サイクルにテストと検証を組み込む)、実施の契機と範囲は主体が判断する。創案者は、[DTVと汎用三技法をすべてのプロジェクトで必須](../../../../../canon/dev-methodology/development-testing-and-verification/DTV.md#採用条件と採用依存)とし、ソフトウェアを開発・保守する場合はDTV-SOFTWAREも必須とした。共通の採用依存も各技法固有の追加依存もない。

[DIM-DOCKERの開発手順](context/development-environment/EXECUTION-ENVIRONMENT.md)は、親技法・DIM-CENTERとの整合性、参照とComposeの構成例を確認し、正式採用した。[一台のホストでの撤収検証](context/development-environment/TEARDOWN.md)では隔離、データの保持、再試行を確認した。

[すべてのプロジェクトでPSMを採用する](../../../../../canon/dev-methodology/project-structure-management/PSM.md#採用条件と採用依存)。共通の採用依存はGitのみで、GitHubを必要とする技法が個別に依存を明記する。[DIM-DOCKER](../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md)の初版ではDockerを指定した。採用条件は、ホストにプロジェクト固有の依存関係の追加または恒久的な変更を要するかで決まる。依存先が導入済みでも判定は同じである。Dockerを利用できない場合の検討は保留する。

DevArtifactsでは[AOD-ENTRY](../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-ENTRY.md)に従い、ルートのREADMEとAGENTS.mdでプロジェクトの全体像を示し、人とエージェントをそれぞれの文書の索引へ案内する。

ここでは[AOD-SITUATION技法](../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md)を適用している。[プロジェクトの状況](../../../situations/INDEX.md)では、現在の検討事項を見比べ、必要な一件を選べる。

- [検討事項のラベル](../../../situations/INDEX.md#discussion)は配布、DIMのCI、保留中のWorkの公布を扱う。
- [再構成のコンテキスト](context/INDEX.md)には、これらの主題に関する設計の理由と根拠がある。

## 未決の配布範囲

[初回配布の範囲](../../../situations/discussion/first-pack-scope/INDEX.md)の選定は、方法論の整備が進み、想定する活動に照らして不足を判断できる段階まで保留する。選定結果をWorkの契約に記録し、パックに含める必要がある依存先を特定する。[配布範囲の前提](context/distribution/PACK-BOUNDARY.md)・[採用と適用](context/self-application/ADOPTION.md)

配布パックの作成と、利用先プロジェクトの立場からの確認が残っている。パックが用意できたら、実際に渡した版と、そのパックだけでAIが何を実行できたかを記録する。
