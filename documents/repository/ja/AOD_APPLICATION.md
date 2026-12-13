# DevArtifactsへのAODの適用

- updated_at: 2026-12-13-23-13-45

DevArtifactsでは、SERAを上位の判断基準とし、AI指向文書運用方法論（AOD）に従うことを既定とする。作業がある技法の適用範囲に入れば、その技法に従う。AODで技法が追加・改訂されたときも同じ原則を用いる。以下の固有の取り決めは、それぞれが指定する作業と文書に限って適用する。[SERA](../../knowledge/canon/dev-philosophy/SERA.md)・[AOD方法論](../../knowledge/canon/dev-methodology/ai-oriented-documentation/INDEX.md)

## 知識と配布

- **原記録** — DevArtifactsの原記録は [documents/knowledge/records/](../../knowledge/records/INDEX.md) に置く。
- **CANONの編集**（`documents/knowledge/canon/`）。CANONの本文とその索引にはAOD-NOTATION技法を適用しない。どちらも創案者の母語である日本語のMarkdownで書く。これらの本文が開発哲学・開発方法論の実体である。創案者はその本文で意味を直接確かめ、内容を議論し、改訂する。[CANONの定義と編集規則](../../knowledge/canon/CANON.md)
- **配布物の作成**（`artifacts/`）。CANONから配布パックを作るときにAOD-NOTATION技法を適用する。利用先プロジェクトのAIが受け取るのは配布物だけである。そのAIに必要な文脈・依存先・定義・条件・例外・手順をパック内に収める。配布時にAIへ渡す文脈を選び、トークン消費を抑える。方法論を配布する場合は、AIが入口とラベルで適用の要否を判断し、必要な手順にパック内で到達できるようにする。[AOD-NOTATION技法](../../knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NOTATION.md)

## 翻訳の適用範囲

AI向けの正本に[AOD-TRANSLATION技法](../../knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-TRANSLATION.md#翻訳の適用範囲)を適用する。各 `records/` 配下は管理用文書も含めて除外し、配布物を収める `artifacts/` 配下も除外する。日本語のCANONは創案者自身の原文である。

## リポジトリの保守文書

`documents/repository/` の保守文書は英語Markdownを正本とし、人間向けの日本語版を `ja/` に置く。リポジトリ用語集は保守で使う語を扱う。SERAの概念と方法論の用語は、CANONの該当する本文で定義する。[リポジトリ用語集](glossary/INDEX.md)
