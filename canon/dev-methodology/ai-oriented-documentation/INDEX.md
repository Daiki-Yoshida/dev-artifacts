# AI指向文書運用方法論

- updated_at: 2026-12-20-12-00-25

ここでは、開発文書の記録・管理・利用を扱うAOD方法論の本文と、個々の開発技法を案内する。

- [AI指向文書運用方法論](./AOD.md) — 全プロジェクトで全技法を採用する。採用時の整備と依存先、外部が保守する文書の利用・更新、正本・訳文・原記録への技法の適用、文書フォルダと資料の置き場の区別を示す。
- [AOD-ENTRY技法](./TECHNIQUE-AOD-ENTRY.md) — ルートの `README.md` と `AGENTS.md` などでプロジェクトの全体像を示し、人とエージェントを文書群の入口へ案内する方法。
- [AOD-NAVIGATION技法](./TECHNIQUE-AOD-NAVIGATION.md) — `INDEX.md` の配置、索引と本文に書く情報の分け方、参照先・記述先の選び方、文書や節の移動に伴う索引と本文中の参照の更新。
  - [AOD-LABEL技法](./TECHNIQUE-AOD-LABEL.md) — AOD-NAVIGATION技法の子技法。参照先の存在と、そこで得られる情報の性質・範囲を伝えるラベルの書式と確認方法。
- [AOD-GLOSSARY技法](./TECHNIQUE-AOD-GLOSSARY.md) — 用語集の整備と配置、一項目の書き方、用語の制定・改名・定義変更の手順。
- [AOD-COMPOSITION技法](./TECHNIQUE-AOD-COMPOSITION.md) — 開発文書に何を書くかを決めるとき、NALを避ける書き方と、必要な対比や撤回の経緯を本文に残す条件。
- [AOD-NOTATION技法](./TECHNIQUE-AOD-NOTATION.md) — AI向けの正本に使う言語と記法の選び方、実物と照合する文字列の示し方。
- [AOD-TRANSLATION技法](./TECHNIQUE-AOD-TRANSLATION.md) — AI向け正本の日本語版を作成・維持する。`records/`・`artifacts/` の除外範囲、訳文の照合とAIの参照範囲を示す。
- [AOD-VERSIONING技法](./TECHNIQUE-AOD-VERSIONING.md) — 原記録を除く全文書に最終編集時刻を示し、判断に使った文書の版を記録する方法。
- [AOD-HISTORY技法](./TECHNIQUE-AOD-HISTORY.md) — 現行文書を改訂し、旧版をGitで保全・参照する手順と、過去の事実を本文に残す条件。
- [AOD-SITUATION技法](./TECHNIQUE-AOD-SITUATION.md) — プロジェクトの状況を管理する正本の所在、Situation Identity、分類・重要度・ラベル、根拠と関連するWork、再構成と管理終了の手順。
  - [AOD-ISSUE技法](./TECHNIQUE-AOD-ISSUE.md) — GitHub IssueでSituationを公布するプロジェクトで、全件を一件ずつ正本のフォルダへ案内し、改名・統合・分割・管理終了に合わせて案内を保つ方法。
- [AOD-RECORDS技法](./TECHNIQUE-AOD-RECORDS.md) — 対話・資料の保全と参照、秘密情報を必ず置換する範囲と明示指定で置換する範囲、収録権限の確認方法。
