# 再構成の現状

- updated_at: 2026-12-14-17-57-01

## 現在地

Work [`refactor/rebuild-dev-artifacts`](INDEX.md) を進めている。日本語のCANONにはSERA・AOD・Workと策定中のSIPMの本文がある。[SIPM](../../../../../canon/dev-methodology/self-inclusive-project-management/INDEX.md)はROOT・LAYOUT・SECRETSを扱う。ROOTとLAYOUTは引き続き仕様案である。このブランチの `artifacts/` には現在も `.gitkeep` だけがある。[Work Issue #229](https://github.com/Daiki-Yoshida/dev-artifacts/issues/229)

[CANON](../../../../../canon/INDEX.md)はプロジェクトルートに置く。[原記録の保管場所](../../../../records/INDEX.md)では、CANONとプロジェクトの資料をthreadごとにまとめる。[自己適用規則](../../../SELF-APPLICATION.md#canon原記録配布)

## 現在の議論

ここでは[AOD-SITUATION技法](../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md)を適用している。プロジェクト全体の現在の論点や要望を知るには、[プロジェクトの状況](../../../situations/INDEX.md)から辿る。次の活動がすでに明確であれば、該当する一件を直接選ぶ。

- [検討事項のラベル](../../../situations/discussion/INDEX.md)は、配布範囲、SIPMの設計、保留中のWorkの公布に関する論点を扱う。
- [要望のラベル](../../../situations/request/INDEX.md)は、今後策定するAIの思考に関する方法論で委任をどう扱いたいかを示す。
- [再構成のコンテキスト](context/INDEX.md)には、これらの主題に関する設計の理由と根拠がある。

## 未決の配布範囲

[初回配布の範囲](../../../situations/discussion/first-pack-scope/INDEX.md)は創案者の選定を待っている。選定結果をWorkの契約に記録し、パックに含める必要がある依存先を特定する。[配布範囲の前提](context/distribution/PACK-BOUNDARY.md)・[採用と適用](context/self-application/ADOPTION.md)

配布パックの作成と、利用先プロジェクトの立場からの確認が残っている。パックが用意できたら、実際に渡した版と、そのパックだけでAIが何を実行できたかを記録する。
