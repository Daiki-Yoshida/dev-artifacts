# DevArtifactsへのAODの適用

- updated_at: 2026-12-06-08-44-48

DevArtifactsを保守するときは、SERAを上位の判断基準とする。各文書の目的と読み手に応じて、AODの技法を選ぶ。[SERA](../../knowledge/subjects/dev-philosophy/SERA.md)・[AODの技法](../../knowledge/subjects/dev-methodology/ai-oriented-documentation/INDEX.md)

## 知識と配布

- **原記録**（`documents/knowledge/records/`）。対話の原文と資料に、元の言語のままRECORDSを適用する。編集者が書く索引と出典の注記は日本語Markdownとする。管理する原記録を辿る際はNAVIGATIONとLabelを使う。[AODの取り込み手順](../../knowledge/subjects/dev-methodology/ai-oriented-documentation/RECORDS.md#記録を始めて取り込む)
- **主題別本文**（`documents/knowledge/subjects/`）。著者の思想を日本語Markdownで整理する。主題別本文の索引にはNAVIGATIONとLabelを適用する。原資料をどう整理・取捨選択するかは、主題別本文のモデルに従って判断する。[主題別本文のモデル](models/SUBJECT_MODEL.md)
- **配布物**（`artifacts/`）。主題別本文から配布用のパックを作る段階でNotationを適用する。利用先プロジェクトのAIが受け取るのは配布物だけである。そのAIに必要な文脈・依存先・定義・条件・例外・手順をパック内に収める。[Notation](../../knowledge/subjects/dev-methodology/ai-oriented-documentation/NOTATION.md)

## このディレクトリの保守

- `documents/repository/` の英語Markdownの正本にはNotationを、文書の版にはVersioningを、索引にはNAVIGATIONとLabelを用いる。[Notation](../../knowledge/subjects/dev-methodology/ai-oriented-documentation/NOTATION.md)・[Versioning](../../knowledge/subjects/dev-methodology/ai-oriented-documentation/VERSIONING.md)・[NAVIGATION](../../knowledge/subjects/dev-methodology/ai-oriented-documentation/NAVIGATION.md)・[Label](../../knowledge/subjects/dev-methodology/ai-oriented-documentation/LABELS.md)
- 保守で使う語にはリポジトリ用語集を使う。SERAの概念と方法論の用語は、それぞれの主題別本文で定義する。[リポジトリ用語集](glossary/INDEX.md)
- このディレクトリにTranslationを適用する。人間向けの版は `ja/` に置く。[Translation](../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TRANSLATION.md)
- リポジトリ保守の議論とその時点の資料は、既存の知識の原記録に収める。[リポジトリ固有の記録規則とAODの取り込み手順](models/RECORD_MODEL.md)
