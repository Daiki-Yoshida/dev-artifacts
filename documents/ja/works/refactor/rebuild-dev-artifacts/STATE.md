# 再構成の現状

- updated_at: 2026-12-18-14-06-22

## 現在地

Work [`refactor/rebuild-dev-artifacts`](INDEX.md) を進めている。[開発方法論の索引](../../../../../canon/dev-methodology/INDEX.md)にはWork・AOD・PSMと仮称DIM・SVの設計案がある。ROOTとLAYOUTは引き続き仕様案である。このブランチの `artifacts/` には現在も `.gitkeep` だけがある。[Work Issue #229](https://github.com/Daiki-Yoshida/dev-artifacts/issues/229)

[CANON](../../../../../canon/INDEX.md)はプロジェクトルートに置く。[原記録の保管場所](../../../../records/INDEX.md)では、CANONとプロジェクトの資料をthreadごとにまとめる。[自己適用規則](../../../SELF-APPLICATION.md#canon原記録配布)

## 現在の議論

[現在の責務のまとめ方](context/development-environment/RESPONSIBILITIES.md)から再開する。PSMは保守元・配置・版の対応を維持する。DIMは環境と開発主体が利用する操作、その自動化をまとめて扱う。SVはソフトウェアの振る舞いを評価する根拠を扱う。

[DIM-CENTER](../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-CENTER.md)とDIM-DOCKERは[DIM-ENVIRONMENTの現行の採用範囲](../../../../../canon/dev-methodology/development-infrastructure-management/DIM.md#採用条件と採用依存)を共有する。初版ではMakeを利用できる環境でDIM-PROCEDUREとDIM-MAKEをともに必須とする。創案者は[CI技法の検討](../../../situations/discussion/continuous-integration/INDEX.md)を保留した。検証の実践のうちSVで扱う内容と、DIMで操作を提供する際に扱う内容を確かめる。

[DIM-DOCKERの開発手順](context/development-environment/EXECUTION-ENVIRONMENT.md)は、親技法・DIM-CENTERとの整合性、参照とComposeの構成例を確認し、正式採用した。[一台のホストでの撤収検証](context/development-environment/TEARDOWN.md)では隔離、データの保持、再試行を確認した。

[すべてのプロジェクトでPSMを採用する](../../../../../canon/dev-methodology/project-structure-management/PSM.md#採用条件と採用依存)。共通の採用依存はGitのみで、GitHubを必要とする技法が個別に依存を明記する。[DIM-DOCKER](../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md)の初版ではDockerを指定した。採用条件は、ホストにプロジェクト固有の依存関係の追加または恒久的な変更を要するかで決まる。依存先が導入済みでも判定は同じである。Dockerを利用できない場合の検討は保留する。

DevArtifactsでは[AOD-ENTRY](../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-ENTRY.md)に従い、ルートのREADMEとAGENTS.mdでプロジェクトの全体像を示し、人とエージェントをそれぞれの文書の索引へ案内する。

ここでは[AOD-SITUATION技法](../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md)を適用している。[プロジェクトの状況](../../../situations/INDEX.md)では、現在の論点や要望を見比べ、必要な一件を選べる。

- [検討事項のラベル](../../../situations/INDEX.md#discussion)は配布、DIM、SV、保留中のWorkの公布を扱う。
- [要望のラベル](../../../situations/INDEX.md#request)は、今後策定するAIの思考に関する方法論で委任をどう扱いたいかを示す。
- [再構成のコンテキスト](context/INDEX.md)には、これらの主題に関する設計の理由と根拠がある。

## 未決の配布範囲

[初回配布の範囲](../../../situations/discussion/first-pack-scope/INDEX.md)の選定は、方法論の整備が進み、想定する活動に照らして不足を判断できる段階まで保留する。選定結果をWorkの契約に記録し、パックに含める必要がある依存先を特定する。[配布範囲の前提](context/distribution/PACK-BOUNDARY.md)・[採用と適用](context/self-application/ADOPTION.md)

配布パックの作成と、利用先プロジェクトの立場からの確認が残っている。パックが用意できたら、実際に渡した版と、そのパックだけでAIが何を実行できたかを記録する。
