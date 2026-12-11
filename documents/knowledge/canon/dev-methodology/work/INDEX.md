# Work方法論

- updated_at: 2026-12-11-10-55-33

Git・GitHubを使い、一件の仕事を立て、管理し、引き継ぎ、終える方法を扱う。Workドキュメントの整備にはAOD方法論を用いる。

- [Workを進め、終える](LIFECYCLE.md) — 方法論と配下技法に共通する採用条件・採用依存、専用Issueの新設から実装・検証・統合、終了までの流れ。進行中の検証依頼と担当交代時の引継ぎも扱う。
- [WORK-IDENTITY技法](TECHNIQUE-WORK-IDENTITY.md) — Workを立てるとき、一件として引き受ける責務を名に表し、複数のリポジトリや担当者をまたいで同じ仕事を識別する。
- [WORK-ISSUE技法](TECHNIQUE-WORK-ISSUE.md) — Work専用Issueの新設と終了時のClose、タイトル・本文・コメントの使い分け、契約変更や索引と達成条件が食い違ったときの本文更新を扱う。
- [WORK-DOCUMENTS技法](TECHNIQUE-WORK-DOCUMENTS.md) — 一件のWorkの現在地・固有の知識・原記録の配置と、終了後に作業文書を削除する場合の原記録の移管を扱う。
  - [WORK-CONTEXT技法](TECHNIQUE-WORK-CONTEXT.md) — WORK-DOCUMENTS技法の子技法。担当者やAIが主題別の知識を共同で維持し、作業再開時に必要な本文・原記録を選んで判断の根拠を確かめる。
- [作業場所とリポジトリ](WORKSPACE.md) — Workドキュメントの配置と、必要なリポジトリのcheckoutの選び方。専用worktreeの配置は暫定の標準。
- [Workが使う実行資源](RESOURCES.md) — 資源の識別・起動・片付け。プロジェクト、Work、個々の実行への帰属は暫定の標準。
- [乖離が見えたとき](DIVERGENCE.md) — 実体の修正、現在の契約の修正、新しい契約への脱皮を扱う。SERAに照らして対処を選んだ後の手順は仮決定。
