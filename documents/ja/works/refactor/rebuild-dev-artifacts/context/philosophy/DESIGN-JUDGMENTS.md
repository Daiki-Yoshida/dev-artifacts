# 設計判断と根拠となる本文

- updated_at: 2026-12-14-17-57-01

創案者はDevArtifacts自体の設計・実装・レビューで、SERAを最上位の判断基準とした。オブジェクト指向の慣習やYAGNIを検討するときは、誰のどの欲求に応えるか、このWorkが何を引き受けたかを特定する。慣習と責務が衝突したらSERAに従う。たとえばWorkの配布にAODの依存先を含めるかどうかは、利用先がパックだけで約束した操作を実行できるかで判断する。[SERA](../../../../../../../canon/dev-philosophy/SERA.md)・[YAGNIの限界に関する議論](../../../../../../records/dev-methodology-yagni-and-encapsulation-horizon/INDEX.md)

方法論や技法を起草するときは、採用する主体が実際に何をするかを起点とする。ワークスペースの配置を定めるとき、創案者は具体的なディレクトリ名と配置先を求めた。SIPM-LAYOUT案で保守対象のテストやプロジェクト内の一時ファイルのパスを示したのが、求められた具体性の例である。領域固有の判断基準を示す場合の規則は、すべての方法論に適用する。[方法論の共通定義](../../../../../../../canon/dev-methodology/METHODOLOGY.md)

| このWorkでの判断 | 根拠の確認先 |
| --- | --- |
| 命名によってどの責務を引き受け、その主体は何を独立して判断できるか。 | [SCBの境界](../../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#chapter-5) |
| 次のエージェントが実際に利用できる版と環境は何か。 | [EICの環境](../../../../../../../canon/dev-philosophy/SERA.md#environment) |
| 当時何を発言し、その後何を採用し、圧縮後もどの条件を残す必要があるか。 | [RTCの記録と伝達](../../../../../../../canon/dev-philosophy/SERA.md#record) |
| 組み立てたパックは、各部分の依存関係も含め、利用先の欲求を満たすか。 | [AJFの目的と責務](../../../../../../../canon/dev-philosophy/ajf/PHILOSOPHY.md#purpose-and-responsibility) |

創案者は方法論策定の基盤として四哲学の本文を仮採用した。体系の名称と責務は確定した。日本語の本文を再構成するときは、11月26日の四つの草案を意味の基準とし、現行の記録スレッドから補足した。記述に疑義があるときは、該当する草案と決定に照らして表現・範囲・強さを比較する。原記録の入口の指示に従って、参照が許された資料を選ぶ。[現在の哲学の索引](../../../../../../../canon/dev-philosophy/INDEX.md)・[草案と付随資料](../../../../../../records/dev-philosophy-sera-drafts/2026-11-28-01-four-philosophy-drafts/RECORD.md)・[仮採用](../../../../../../records/dev-philosophy-sera-review-and-provisional-adoption/2026-11-28-03-provisional-adoption/INDEX.md)・[再構成の決定](../../../../../../records/dev-philosophy-sera-subject-rebuild/INDEX.md)・[原記録の参照規則](../../../../../../records/INDEX.md)
