# 開発技法の共通命名規則をAOD・PWS・Workに適用する

## 01　AI　2026-12-08 19:13:00 JST

~~~~text
共通の命名規則を正式な定義に記し、この合意を原記録に残します。そのうえでAODの全技法について、本文名、ファイル名、索引、他の現行文書からの参照を揃えます。
~~~~

## 02　AI　2026-12-08 19:14:44 JST

~~~~text
命名の提案から正式採用までの4発言を、既存の「開発方法論の共通規則」スレッドに収録し、会話履歴と照合しました。AODの対象は9技法です。現在の本文を指すリンクを更新し、当時の資料を指すリンクはその保存先を保ちます。
~~~~

## 03　AI　2026-12-08 19:15:59 JST

~~~~text
開発技法の命名規則を正式採用しました。日本語の本文・索引では `AOD-RECORDS技法`、英語では `TECHNIQUE-AOD-RECORDS`、ファイル名は `TECHNIQUE-AOD-RECORDS.md` とします。子技法にも同じ規則を適用し、親子関係は索引と本文で示します。[開発技法の命名規則](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/METHODOLOGY.md:17)

**AODの全9技法を新名称に統一しました。** 各技法の見出し・ファイル名・索引項目が一致し、`AOD-LABEL技法` が `AOD-NAVIGATION技法` の子として辿れることを確認しました。改名と記録に関係するリンク102件も検証済みです。[AODの技法一覧](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/ai-oriented-documentation/INDEX.md)

命名の提案から正式採用までの4発言を、会話履歴と照合して共通規則のスレッドに収録しました。[採用時の対話原文](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/records/dev-methodology-common-rules/2026-12-08-01-technique-naming-convention/DIALOGUE.md)

ローカルコミットは `412d134` です。
~~~~

## 04　ユーザー　2026-12-08 19:17:23 JST

~~~~text
そしたらPWSの技法の命名も整えよう。
~~~~

## 05　AI　2026-12-08 19:17:27 JST

~~~~text
PWSの技法名を、先ほどの候補 `PWS-ROOT技法` として共通規則に揃えます。「管理ルート構成技法」は日本語名として本文に残し、索引と参照元も確認します。
~~~~

## 06　AI　2026-12-08 19:18:08 JST

~~~~text
管理ルート構成技法の名称を、共通規則に沿って **PWS-ROOT技法** に統一しました。`ROOT` は、プロジェクト全体の入口を担う管理ルートを指します。英語の正式表記は `TECHNIQUE-PWS-ROOT` です。[PWS-ROOT技法（管理ルート構成技法）の本文](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/project-workspace-structure/TECHNIQUE-PWS-ROOT.md)

PWSの索引・本文、Work方法論、Workコンテキストからの参照4件を更新し、リンク先を確認しました。採用条件と運用手順は引き続き仕様案です。

ローカルコミットは `8e71f56` です。
~~~~

## 07　ユーザー　2026-12-08 19:18:32 JST

~~~~text
WORK方法論の技法は問題ない？
~~~~

## 08　AI　2026-12-08 19:18:38 JST

~~~~text
Workの技法について、ファイル名だけでなく、本文の見出し・索引・参照元の表記も共通規則と照合します。名称のずれがあれば、この機会に揃えます。
~~~~

## 09　AI　2026-12-08 19:19:25 JST

~~~~text
Work方法論の4技法は、ファイル名はすべて共通規則どおりでした。日本語の見出し・索引・本文には `WORK-ISSUE開発技法` のような旧表記が残っていたため、正式な表記に統一しました。

現在は **WORK-IDENTITY技法、WORK-ISSUE技法、WORK-DOCUMENTS技法、WORK-CONTEXT技法** です。WORK-CONTEXT技法がWORK-DOCUMENTS技法の子として索引から辿れることと、関連リンク26件を確認しました。[Work方法論の技法一覧](/home/fuyur/projects/personal/docs/dev-artifacts/documents/knowledge/canon/dev-methodology/work/INDEX.md)

ローカルコミットは `9100d88` です。
~~~~

## 10　ユーザー　2026-12-08 19:23:23 JST

~~~~text
そしたらいったん records 記録と commit/push して
~~~~
