# AI指向文書運用方法論の制定

開発情報をどう記録・管理し、AIがどう選んで利用するかについて、AOD方法論の提案・見直し・採用とdev-artifactsへの適用を辿る。以下は元の対話順に並ぶ。各フォルダの日付と連番は取り込み時のもの。

- [記録を始めるきっかけと取り込み手順](2026-12-04-01-record-intake-protocol/INDEX.md) — RECORDSとthreadの再確認から、ユーザーの保存依頼やAI自身の判断に基づく記録手順の採用まで。対話と反映前の資料を収める。
- [RECORDSでLabelを使う範囲](2026-12-04-02-thread-label-scope/INDEX.md) — AOD共通のLabelをthreadとその配下のフォルダにどう用いるかを再確認した対話。ユーザーによる適用範囲の訂正を含む。
- [RECORDSの階層例と取り込みフォルダの命名](2026-12-04-03-intake-folder-naming/INDEX.md) — 旧セーブの互換性を追うthreadのTreeと各索引の例をもとに、日付と収録内容をフォルダ名に含めると決めた対話。
- [RECORDSの存在理由とdev-artifactsへの適用](2026-12-05-02-records-purpose-and-adoption/INDEX.md) — 階層例を本文で確認した後、RECORDSの存在理由と汎用性を定め、現役の原記録を移行するまでの対話。
- [見直し前のLabelの現状確認](2026-12-05-03-label-status/INDEX.md) — ユーザーが現状を尋ね、AIが当時の定義・書式とRECORDSでの適用例を示した対話。
- [AODにおけるLabelの定義](2026-12-05-01-label-definition/INDEX.md) — 対象の内容を知る前に、その存在と、それが何であるかを伝える理由を、ユーザーが具体例とともに説明した対話。
- [Labelの定義の反映と保存依頼](2026-12-05-04-label-definition-application/INDEX.md) — AOD本文・入口とRECORDSでの説明を更新した報告と、ユーザーによるコミット・会話記録の依頼。
- [旧版のハッシュ記録とAODのGit依存](2026-12-05-05-git-dependency-and-versioning/INDEX.md) — 確認対象のコミットを記録する旧版の手順を調べ、Gitの必須依存とGitHubの条件付き利用を定め、新しい技法の検討に至った対話。
- [Versioning技法の定義と表示場所](2026-12-05-06-versioning-document-and-label/INDEX.md) — セーブ管理システムの刷新を例に、本文を読むだけで乖離に気づけるようにする目的、文書先頭を版情報の正本とする合意、Labelを併用する条件を辿れる。
- [Versioningの最終編集時刻とGlossary・Translationの制定](2026-12-06-01-versioning-glossary-translation/INDEX.md) — 版表示を文書先頭の `updated_at` に一本化した経緯と、用語集の推奨配置・適用範囲、人間向けに訳す開発文書の範囲を定めた議論。
- [Notation技法の命名・定義と標準書式](2026-12-06-02-notation-standard/INDEX.md) — AIのコンテキスト利用・トークン消費・推論を選定基準とした理由と、旧版や公開研究を参考に、正本の言語・ファイル形式・各節の記法を決めた対話。
- [NAVIGATION技法とLabel技法の関係、階層索引の書式](2026-12-06-03-navigation-index-and-label/INDEX.md) — 索引の配置・記述・利用をNAVIGATION技法、個々の参照先の案内を子技法のLabelと定め、親子の索引例を用いて範囲説明を置く条件を決めた対話。
- [DevArtifactsへのAOD適用と技法の規則の明文化](2026-12-06-04-aod-application-and-technique-rules/INDEX.md) — リポジトリでのAOD適用範囲と例外、History技法、階層索引と技法本文の書き方、翻訳時の外部表記と原記録の訂正条件を定めた対話。
