# WorkとAODの採用の見直し

- updated_at: 2026-12-18-09-05-08

## 確定した範囲

[共通規則](../../../../../../../canon/dev-methodology/METHODOLOGY.md#方法論と技法の採用条件採用依存)に従い、採用には契約の履行、必要な実体が欠けている場合の作成、その維持を伴う。各技法は自身が扱う対象と行為に適用する。

すべてのプロジェクトで[AODと配下の全技法](../../../../../../../canon/dev-methodology/ai-oriented-documentation/AOD.md#採用に伴う整備と維持)を採用する。文書、索引とラベル、用語集、対象文書の人間向け訳文、Project Situationsの索引、リポジトリ内の原記録の保管場所を整備し維持する。[AOD-RECORDS](../../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md#原記録を保つ)では原文を元の言語・形式で保全する。AODの全技法はGitへの依存を継承する。GitHubが必要なのはその機能を使う操作に限る。

すべてのプロジェクトで[Work](../../../../../../../canon/dev-methodology/work/LIFECYCLE.md#採用条件と採用依存)とWORK-IDENTITYを採用する。創案者は[Work Identity](../../../../../../../canon/dev-methodology/work/TECHNIQUE-WORK-IDENTITY.md)をWorkの中核と位置付けた。GitHubの利用やブランチの命名から独立して、`<work-type>/<work-name>` の全体がWork Identityとなる。たとえば `feature/recommendation` が仕事を識別し、推薦アルゴリズムの開発がその目的を表す。種類によって関連する仕事をまとめ、引き受ける主体が境界を定めやすくする。実験、バックエンドで順に使う複数のブランチ、フロントエンドでの作業を一件のアルゴリズム開発のWorkにまとめられる。引き受ける範囲が候補の比較までなら、その比較で独立した一件のWorkを達成できる。創案者はSERAに基づく主体の判断にこの境界を委ねている。他の技法は同じWorkを見つけやすくし、引継ぎをまたいで契約を保つ。

## AODの各技法の適用範囲

[AODの適用範囲](../../../../../../../canon/dev-methodology/ai-oriented-documentation/AOD.md#適用範囲)では文書の用途と現在の操作での役割を区別する。索引は、現在の作業を案内することも、訳文で正本に対応することも、収録した資料の一部であることもある。最後の場合は収録した索引を保全し、記録者の案内を別に置く。

[AOD-VERSIONING](../../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-VERSIONING.md#適用範囲)は収録した原文・原資料を除くAOD管理下の全文書に適用する。索引、用語集、Workドキュメント、出典の注記、訳文はそれぞれ自身の最終編集時刻を持つ。収録資料に元からあるタイムスタンプはそのまま保つ。[DevArtifactsでの原記録の取り込み](../../../../../../records/RECORDS.md#captured-folders-and-editorial-notes)・[Workドキュメント](../../../../../../../canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md#workドキュメントに書くこと)

[AOD-TRANSLATION](../../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-TRANSLATION.md#翻訳の適用範囲)では、AI向け正本を既定で翻訳対象とする。新しい種類の文書や、Workの索引・現状・コンテキストも含む。索引や出典の注記を含む各 `records/` 配下と配布用の `artifacts/` 配下は除外する。対象の索引のラベルを翻訳し、除外資料へのリンクは元の資料に向ける。DevArtifactsでの扱いは[自己適用規則](../../../../../SELF-APPLICATION.md#翻訳の適用範囲)に定めている。

## Workの記録と公布

創案者は個人的な調査を含む全Workで[WORK-DOCUMENTS](../../../../../../../canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md#採用条件と採用依存)を必須としている。GitとAODが保全を支える。WORK-CONTEXTは親の要件を継承する。文書の共有によって、閲覧できる人に契約を伝えることもできる。

[WORK-ISSUE](../../../../../../../canon/dev-methodology/work/TECHNIQUE-WORK-ISSUE.md#採用条件と採用依存)は契約、変更、進捗、結果を伝える。Workを他者に公布する必要があり、そのためのGitHub Issueの利用をプロジェクトが認めているときは、一件の専用Issueを使う。長期的に根拠として必要なやり取りはWorkドキュメントに保全する。

## チーム内の権限

個人は独立してWorkを立てて進められる。協働はチーム固有の合意と慣行に従う。参加者がチームのリポジトリにアクセスできても、Work Issueの作成がチームの進め方を妨げる場合がある。報告の変更、コメント、Issueを閉じる操作、Workドキュメントや原記録の共有にも同じ懸念がある。[SERAの制御](../../../../../../../canon/dev-philosophy/eic/PHILOSOPHY.md#作用の制御と契約の維持)では技術的な実行可能性、権限、実際の行為を区別する。

チームがIssue操作を保守担当者に任せる場合、参加者が情報を準備し、保守担当者が操作できる。同じIssueで結果を確認する。[Issueの手順](../../../../../../../canon/dev-methodology/work/TECHNIQUE-WORK-ISSUE.md#issueの操作を分担する)と[文書共有の手順](../../../../../../../canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md#workドキュメントに書くこと)はプロジェクトの既存の分担に従う。

プロジェクトが共有リポジトリへの書き込みを制限している場合は、許可された場所に原記録を保管する。利用可能な場所がなければ未記録の範囲を特定し、許可された保管場所を用意する。この再構成では[Issue #229](https://github.com/Daiki-Yoshida/dev-artifacts/issues/229)と[Workドキュメント](../../INDEX.md)を使う。

## 依存先の規則の適用

[共通規則](../../../../../../../canon/dev-methodology/METHODOLOGY.md#方法論と技法の採用条件採用依存)は対象環境の権限に従う。必須の依存先を利用できない場合、所定の代替手順があればそれに従う。なければ制約と履行できない契約の範囲を明示する。[DIMの採用条件](../../../../../../../canon/dev-methodology/development-infrastructure-management/DIM.md#採用条件と採用依存)に、Dockerを使う環境管理の適用範囲を示す。
