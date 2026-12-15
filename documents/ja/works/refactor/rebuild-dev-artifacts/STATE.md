# 再構成の現状

- updated_at: 2026-12-16-03-15-34

## 現在地

Work [`refactor/rebuild-dev-artifacts`](INDEX.md) を進めている。日本語のCANONにはSERA・AOD・Workと策定中のSIPMの本文がある。[SIPM](../../../../../canon/dev-methodology/self-inclusive-project-management/INDEX.md)はROOT・LAYOUT・SECRETS・ENVIRONMENTを扱う。ROOTとLAYOUTは引き続き仕様案である。このブランチの `artifacts/` には現在も `.gitkeep` だけがある。[Work Issue #229](https://github.com/Daiki-Yoshida/dev-artifacts/issues/229)

[CANON](../../../../../canon/INDEX.md)はプロジェクトルートに置く。[原記録の保管場所](../../../../records/INDEX.md)では、CANONとプロジェクトの資料をthreadごとにまとめる。[自己適用規則](../../../SELF-APPLICATION.md#canon原記録配布)

## 現在の議論

[開発方法論の責務と抽象度](context/philosophy/METHODOLOGY-BOUNDARIES.md)から再開する。創案者は、実用性を求めることからすべての方法論を具象に限定した解釈を訂正した。SIPMで実行環境・配置・秘密情報の責務がどのような契約に依存できるかを検討する。方法論の分割や新設は未決である。

[すべてのプロジェクトでSIPMを採用する](../../../../../canon/dev-methodology/self-inclusive-project-management/SIPM.md#採用条件と採用依存)。共通の採用依存はGitのみで、GitHubを必要とする技法が個別に依存を明記する。[SIPM-ENVIRONMENT](../../../../../canon/dev-methodology/self-inclusive-project-management/TECHNIQUE-SIPM-ENVIRONMENT.md)の初版ではDockerを指定した。採用条件は、ホストにプロジェクト固有の依存関係の追加または恒久的な変更を要するかで決まる。依存先が導入済みでも判定は同じである。Dockerでの実践例を使って各手順が満たす要求を確かめる。Dockerを利用できない場合の検討は保留する。公開コマンドとCI、READMEとエージェント向け指示も引き続き検討する。

ここでは[AOD-SITUATION技法](../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md)を適用している。[プロジェクトの状況](../../../situations/INDEX.md)では、現在の論点や要望を見比べ、必要な一件を選べる。

- [検討事項のラベル](../../../situations/INDEX.md#discussion)は、配布範囲、SIPMの設計、保留中のWorkの公布に関する論点を扱う。
- [要望のラベル](../../../situations/INDEX.md#request)は、今後策定するAIの思考に関する方法論で委任をどう扱いたいかを示す。
- [再構成のコンテキスト](context/INDEX.md)には、これらの主題に関する設計の理由と根拠がある。

## 未決の配布範囲

[初回配布の範囲](../../../situations/discussion/first-pack-scope/INDEX.md)は創案者の選定を待っている。選定結果をWorkの契約に記録し、パックに含める必要がある依存先を特定する。[配布範囲の前提](context/distribution/PACK-BOUNDARY.md)・[採用と適用](context/self-application/ADOPTION.md)

配布パックの作成と、利用先プロジェクトの立場からの確認が残っている。パックが用意できたら、実際に渡した版と、そのパックだけでAIが何を実行できたかを記録する。
