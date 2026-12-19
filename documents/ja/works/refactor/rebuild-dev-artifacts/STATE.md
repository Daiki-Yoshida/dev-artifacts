# 再構成の現状

- updated_at: 2026-12-20-07-34-03

## 現在地

Work [`refactor/rebuild-dev-artifacts`](INDEX.md) を進めている。[開発方法論の索引](../../../../../canon/dev-methodology/INDEX.md)にはWork・AOD・PSM・DIM（仮称）・DTV・ARA・PDI・GVCがある。ROOTとLAYOUTは引き続き仕様案である。[初回配布物](../../../../../artifacts/INDEX.md)の案を作成し、確認に進める状態にした。[Work Issue #229](https://github.com/Daiki-Yoshida/dev-artifacts/issues/229)

[CANON](../../../../../canon/INDEX.md)はプロジェクトルートに置く。[原記録の保管場所](../../../../records/INDEX.md)では、CANONとプロジェクトの資料をthreadごとにまとめる。[自己適用規則](../../../SELF-APPLICATION.md#canon原記録配布)

## 現在の議論

[旧版からの取り込み調査](context/distribution/METHODOLOGY-REVIEW.md#検討結果)は一区切りとした。[配布物の作成と確認](context/distribution/FIRST-PACK.md)では常に日本語の正本に従う。利用先は `artifacts/` だけを受け取り、自身の状況に照らして採用条件を適用し、読む範囲を選ぶ。

## Gitバージョン管理

[Gitバージョン管理方法論（GVC）](../../../../../canon/dev-methodology/git-version-control/GVC.md)では、Gitを共通の固定依存として、開発対象の状態と変遷を管理する。[GVC-NAMING技法](../../../../../canon/dev-methodology/git-version-control/TECHNIQUE-GVC-NAMING.md)はブランチとタグの命名を、[GVC-COMMIT技法](../../../../../canon/dev-methodology/git-version-control/TECHNIQUE-GVC-COMMIT.md)はコミット単位と変更理由の記録を扱う。[GVC-PUSH技法](../../../../../canon/dev-methodology/git-version-control/TECHNIQUE-GVC-PUSH.md)は送信先・履歴・影響と反映結果の確認を扱い、AIのすべてのpushにL3を適用する。すべてのプロジェクトでGVCと配下の全技法を必ず採用する。ブランチ名・タグ名・接頭辞は英語とし、ブランチ名とコミット件名で同じ変更の種類には同じ語を使う。コミットの件名・本文の言語はプロジェクトごとに統一する。

## PDIの整備状況

プログラミングを行うすべてのプロジェクトで[プログラミング設計・実装方法論（PDI方法論）](../../../../../canon/dev-methodology/programming-design-and-implementation/PDI.md)を必ず採用する。共通の採用依存はない。[PDIの10技法](../../../../../canon/dev-methodology/programming-design-and-implementation/INDEX.md)もこの採用条件と採用依存を継承する。創案者は性能上の問題を予防し、将来の拡張に備えた余裕を保つために[PDI-PERFORMANCE技法](../../../../../canon/dev-methodology/programming-design-and-implementation/TECHNIQUE-PDI-PERFORMANCE.md)を採用した。非同期・並行処理の設計は、各プロジェクトでSERAと既存のPDI技法に基づき、実装対象に応じて決める。個々の設計原則をどう解釈するかは[PDIを考える前提](context/distribution/METHODOLOGY-REVIEW.md)に記した。

創案者は[PDI-COMPATIBILITY技法](../../../../../canon/dev-methodology/programming-design-and-implementation/TECHNIQUE-PDI-COMPATIBILITY.md)を独立した技法として採用した。異なる版を組み合わせて使うための設計、変更が呼び出し側・実装側・保存済みデータに及ぼす影響の調査、旧契約の継続・移行・終了を扱う。

## 既存の方法論と適用状況

[AI思考・行動方法論（ARA方法論）](../../../../../canon/dev-methodology/ai-reasoning-and-action/ARA.md)の名称が決まった。SERAに基づく自律的な判断と、必須の規則と任意の指針の区別を本文に反映した。[ARA-SECRETS技法](../../../../../canon/dev-methodology/ai-reasoning-and-action/TECHNIQUE-ARA-SECRETS.md)で、秘密情報を読み込まないための行動と、誤って読み込んだ場合の自己申告を定めた。[ARA-COORDINATION技法](../../../../../canon/dev-methodology/ai-reasoning-and-action/TECHNIQUE-ARA-COORDINATION.md)の三段階は、各方法論が指定する行為に適用する。[ARAの五つの責務と直接の報告](context/ai-reasoning/SCOPE.md)を本文に反映した。[ARA-AUTONOMY技法](../../../../../canon/dev-methodology/ai-reasoning-and-action/TECHNIQUE-ARA-AUTONOMY.md)は裁量を四段階で定める。指定がなければA2を使う。A4の包括的な事前委任が及ぶ範囲では、L3の事前通達・結果報告を保ち、再承認を待たずに実行できる。

[現在の責務の分担](context/development-environment/RESPONSIBILITIES.md)では、PSMは保守元・配置・版の対応を維持する。DIMは環境と開発主体が利用する操作、その自動化をまとめて扱う。創案者は[開発テスト・検証方法論（DTV）](../../../../../canon/dev-methodology/development-testing-and-verification/INDEX.md)と命名し、分野を横断してテストと検証を一つの方法論で扱うことにした。

[DIM-CENTER](../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-CENTER.md)とDIM-DOCKERは[DIM-ENVIRONMENTの現行の採用範囲](../../../../../canon/dev-methodology/development-infrastructure-management/DIM.md#採用条件と採用依存)を共有する。初版ではMakeを利用できる環境でDIM-PROCEDUREとDIM-MAKEをともに必須とする。創案者は[CI技法の検討](../../../situations/discussion/continuous-integration/INDEX.md)を保留した。

DTV直下の汎用技法は、テスト自身を設計・保守する[DTV-TEST](../../../../../canon/dev-methodology/development-testing-and-verification/TECHNIQUE-DTV-TEST.md)、前提条件を再現する[DTV-FIXTURE](../../../../../canon/dev-methodology/development-testing-and-verification/TECHNIQUE-DTV-FIXTURE.md)、変更後も維持する契約を再検証する[DTV-REGRESSION](../../../../../canon/dev-methodology/development-testing-and-verification/TECHNIQUE-DTV-REGRESSION.md)である。[DTV-SOFTWARE](../../../../../canon/dev-methodology/development-testing-and-verification/TECHNIQUE-DTV-SOFTWARE.md)は操作に応じて三技法を利用し、テストコード、データの隔離、自動回帰テストと静的検査を扱う。主体がSERAと対象の契約に照らして[検証方法と根拠の十分性を判断する](../../../../../canon/dev-methodology/development-testing-and-verification/DTV.md#検証方法と根拠の判断)。該当する技法が定める範囲ではその手順に従う。

テストと検証を[開発サイクルに組み込み](../../../../../canon/dev-methodology/development-testing-and-verification/DTV.md#開発サイクルにテストと検証を組み込む)、実施の契機と範囲は主体が判断する。創案者は、[DTVと汎用三技法をすべてのプロジェクトで必須](../../../../../canon/dev-methodology/development-testing-and-verification/DTV.md#採用条件と採用依存)とし、ソフトウェアを開発・保守する場合はDTV-SOFTWAREも必須とした。共通の採用依存も各技法固有の追加依存もない。

[DIM-DOCKERの開発手順](context/development-environment/EXECUTION-ENVIRONMENT.md)は、親技法・DIM-CENTERとの整合性、参照とComposeの構成例を確認し、正式採用した。[一台のホストでの撤収検証](context/development-environment/TEARDOWN.md)では隔離、データの保持、再試行を確認した。

[すべてのプロジェクトでPSMを採用する](../../../../../canon/dev-methodology/project-structure-management/PSM.md#採用条件と採用依存)。共通の採用依存はGitのみで、GitHubを必要とする技法が個別に依存を明記する。[DIM-DOCKER](../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md)の初版ではDockerを指定した。採用条件は、ホストにプロジェクト固有の依存関係の追加または恒久的な変更を要するかで決まる。依存先が導入済みでも判定は同じである。Dockerを利用できない場合の検討は保留する。

DevArtifactsでは[AOD-ENTRY](../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-ENTRY.md)に従い、ルートのREADMEとAGENTS.mdでプロジェクトの全体像を示し、人とエージェントをそれぞれの文書の索引へ案内する。

ここでは[AOD-SITUATION技法](../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md)を適用している。[プロジェクトの状況](../../../situations/INDEX.md)では、現在の検討事項を見比べ、必要な一件を選べる。

- [検討事項のラベル](../../../situations/INDEX.md#discussion)は配布、[作業対象の管理責務と操作権限](../../../situations/discussion/work-targets-and-authority/INDEX.md)、[PDIにおける拡張性・変更容易性・保守性](../../../situations/discussion/pdi-design-for-change/INDEX.md)、DIMのCI、Workの公布、[各方法論に固有の変更・移行手順](../../../situations/discussion/methodology-specific-migrations/INDEX.md)、[問題発生時の診断・復旧](../../../situations/discussion/diagnosis-and-recovery/INDEX.md)を扱う。
- [再構成のコンテキスト](context/INDEX.md)には、これらの主題に関する設計の理由と根拠がある。

## 未決の配布範囲

[初回配布の範囲](../../../situations/discussion/first-pack-scope/INDEX.md)は創案者の確認を待つ。初版案にはSERAと全8方法論を収めた。[配布範囲の前提](context/distribution/PACK-BOUNDARY.md)・[採用と適用](context/self-application/ADOPTION.md)

索引からの到達性、内部リンク、技法の収録範囲、ARAの段階指定とMakeのhelp例の確認は通った。正本と意味・例外を照合し、利用先での確認結果を実際に渡した版とともに記録する。
