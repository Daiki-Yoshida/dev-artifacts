# 自己適用規則

- updated_at: 2026-12-20-12-28-56

## 検索・編集の前に

- 検索や一括操作から `documents/records/legacy-format/` を除外する。ユーザーの明示的な指示がある場合に限り、調査・閲覧・操作を行える。[原記録の保管場所](../records/INDEX.md)
- プロジェクトの作業には正本を使う。訳文の作成・更新・照合時を除き、検索・閲覧から `documents/ja/` を除外する。
- エージェントとその補助ツールによる `.secrets/` へのアクセスを禁止する。ディレクトリの列挙・検索・ファイル操作を含む。[PSM-SECRETS](../../canon/dev-methodology/project-structure-management/TECHNIQUE-PSM-SECRETS.md)

## DevArtifactsを開発するとき

DevArtifactsは、自身が開発する開発哲学・開発方法論・開発技法を自身の開発と管理に適用する。[SERA開発哲学](../../canon/dev-philosophy/SERA.md)を判断の基盤とする。指針が改訂されたときも、[CANON](../../canon/INDEX.md)とその[採用・適用の共通規則](../../canon/dev-methodology/METHODOLOGY.md#方法論と技法の採用条件採用依存)に従う。

[開発方法論の索引](../../canon/dev-methodology/INDEX.md)から作業に該当する規則を選ぶ。提案と採用済みの規則を区別する。仕組みや規則を説明するときは、どの体系の、どの対象について、どの場面での話かを明示する。話す範囲が変わったときは、その範囲を改めて示す。

作業を再開するときは[Work](./works/INDEX.md)を選び、契約と `STATE.md` を読む。現状の課題と未決事項は[プロジェクトの状況](./situations/INDEX.md)で確認できる。

本文書にはDevArtifacts固有の取り決めだけを記す。固有の規則や例外には、それぞれ対象範囲と理由を明記する。ここに節を設けていない方法論を含め、それ以外の範囲にはCANONを適用する。

## Gitバージョン管理方法論（GVC）

DevArtifactsでは、CANONの議論と変更理由を同じ言語で辿れるよう、[GVC-COMMIT技法](../../canon/dev-methodology/git-version-control/TECHNIQUE-GVC-COMMIT.md#件名と本文に変更の意味を残す)で定めるコミットの件名と本文に日本語を使う。

## AI指向文書運用方法論（AOD）

DevArtifactsの開発に使う文書に[AOD方法論](../../canon/dev-methodology/ai-oriented-documentation/INDEX.md)を適用する。たとえば、AODを制定する議論自体もAOD-RECORDSで保全する。

### Situation Issue

DevArtifactsでは、どの開発ブランチで作業していても[GitHub Issues](https://github.com/Daiki-Yoshida/dev-artifacts/issues)から管理中のSituation全件を見つけられるように、[AOD-ISSUE技法](../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-ISSUE.md)で公布する。正本は [`main` の `documents/situations/`](https://github.com/Daiki-Yoshida/dev-artifacts/tree/main/documents/situations/) に置く。タイトルは `[SituationIssue]` に続けて日本語で記し、各Issueから該当する正本のフォルダへリンクする。

### CANON・原記録・配布

- **原記録** — CANONとプロジェクト自身に関する対話・資料の原記録は [documents/records/](../records/INDEX.md) に置く。技法の設計とここでの実践にまたがる一つの議論を [thread](../records/RECORDS.md#threads-and-intakes) で辿れるようにする。
- **CANONの編集** — [CANON](../../canon/INDEX.md)は開発哲学・開発方法論の実体である。その本文と索引にはAOD-NOTATIONを適用しない。創案者が母語で意図した意味を直接議論・確認・改訂できるよう、どちらも日本語のMarkdownで記す。[CANONの定義と編集規則](../../canon/CANON.md)
- **配布物の作成** — `artifacts/` に配布パックを作成するときは[AOD-NOTATION](../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NOTATION.md)を適用する。利用先のAIが参照できるのは配布パックだけである。必要な定義・依存先・条件・例外・手順を保ちながらコンテキストを選び、トークン消費を抑える。各方法論の入口とラベルから、AIが適用の要否を判断し、パック内の該当手順に辿り着けるようにする。

### 翻訳の適用範囲

`documents/` のAI向け正本には英語のMarkdownを用いる。索引・用語集・Situation・Workドキュメントを含め、対応する人間向け日本語版を `documents/ja/` に置く。[AOD-TRANSLATION](../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-TRANSLATION.md#翻訳の適用範囲)では、管理用文書を含むすべての `records/` 配下と `artifacts/` を翻訳対象から除く。日本語のCANONは創案者自身の原文である。
