# DevArtifactsへのAODの適用

- updated_at: 2026-12-06-11-54-39

DevArtifactsでは、SERAを上位の判断基準とし、AI指向文書運用方法論（AOD）に従うことを既定とする。作業がある技法の適用範囲に入れば、その技法に従う。AODで技法が追加・改訂されたときも同じ原則を用いる。以下の固有の取り決めは、それぞれが指定する作業と文書に限って適用する。[SERA](../../knowledge/subjects/dev-philosophy/SERA.md)・[AOD方法論](../../knowledge/subjects/dev-methodology/ai-oriented-documentation/INDEX.md)

## 知識と配布

- **原記録** — DevArtifactsの原記録は [documents/knowledge/records/](../../knowledge/records/INDEX.md) に置く。
- **主題別本文の編集**（`documents/knowledge/subjects/`）。主題別本文とその索引にはNotation技法を適用しない。著者が自らの思想と概念の違いを直接表現できるよう、どちらも日本語Markdownで書く。資料の整理・取捨選択は主題別本文の編集規則に従う。[主題別本文の編集規則](../../knowledge/subjects/SUBJECTS.md)
- **配布物の作成**（`artifacts/`）。主題別本文から配布パックを作るときにNotationを適用する。利用先プロジェクトのAIが受け取るのは配布物だけである。そのAIに必要な文脈・依存先・定義・条件・例外・手順をパック内に収める。配布時にAIへ渡す文脈を選び、トークン消費を抑える。方法論を配布する場合は、AIが入口とラベルで適用の要否を判断し、必要な手順にパック内で到達できるようにする。[Notation](../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-NOTATION.md)

## リポジトリの保守文書

`documents/repository/` の保守文書は英語Markdownを正本とし、人間向けの日本語版を `ja/` に置く。リポジトリ用語集は保守で使う語を扱う。SERAの概念と方法論の用語は、それぞれの主題別本文で定義する。[リポジトリ用語集](glossary/INDEX.md)
