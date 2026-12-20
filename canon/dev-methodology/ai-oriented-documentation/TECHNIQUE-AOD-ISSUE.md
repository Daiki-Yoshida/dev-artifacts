# AOD-ISSUE技法

- updated_at: 2026-12-20-12-01-57

**AOD-ISSUE技法は、GitHub IssueでSituationの存在を公布し、関係する主体を正本へ案内する。** AOD-SITUATION技法（参照：`dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md`）の子技法である。GitHubの一覧から状況を見つけ、どの開発ブランチで作業していても同じ正本を辿れるようにする。

## 公布の範囲と操作権限

GitHub IssueをSituationの公布に使うかは、プロジェクト単位で決める。使う場合は、公布先のリポジトリ、対象者が閲覧できる範囲、操作を担う主体を確かめる。**正本で管理している全件について、一件のSituationにつき一つの専用Issue（Situation Issue）をOpenで維持する。** 導入時点の既存分も含む。GitHubのIssues機能はこの公布操作で必要になる。

AIが行うSituation Issueの作成・編集・Closeにそれぞれ適用する。対象のリポジトリと操作を定めた事前委任は、その範囲で合意として扱う。

```ara-coordination
L3-Confirm
AIは実行内容と影響を事前に通達し、必要な明示的合意を確認したうえで実行し、結果を報告する。
```

権限や公開範囲に問題がある場合は、該当する操作を保留し、未公布の範囲と理由を管理者に伝える。Situationの管理は正本で継続する。

## 一件を公布する

1. 正本の `situations/INDEX.md` で管理中の一件を確認する。公布先の `[SituationIssue]` 付きのOpen Issueを調べ、リンク先のリポジトリとフォルダで対応を確かめる。対応するものがあればそのIssueを使い、なければ専用Issueを新設する。元の報告IssueやWork Issueはそれぞれの用途で扱う。
2. タイトルは `[SituationIssue]` に続けて、一覧で何が起きているかを識別できる名称を書く。本文には**Situation Identityをリンク名にした、正本の `main` 上の一件のフォルダへのリンクを一つだけ置く。**
3. 公布先でタイトルと本文を確認し、リンク先のフォルダからその一件の `INDEX.md` と `SITUATION.md` を辿れることを確かめる。

たとえば、タイトルを `[SituationIssue] セーブデータが特定条件で破損する` とした場合の本文は次の一行になる。

```markdown
[bug/save-data-corruption](https://github.com/example/game/tree/main/documents/situations/bug/save-data-corruption/)
```

詳細・重要度・根拠は正本で維持する。Issueとの対応は本文のリンクから特定できるため、正本にIssue番号を書き戻す手順は要らない。コメントから新しい事情が判明したときは、その内容を判断して正本に反映する。

## 正本と案内の対応を保つ

正本の変更が `main` に反映されたら、影響を受けた案内を更新する。正本の定期的な精査では、管理中の全件とOpenのSituation Issueを照合し、漏れ・重複・リンク切れを確認する。

- **内容・重要度の変更**　公布名称とリンクが同じなら、正本の更新で完了する。
- **改名・再分類**　同じ一件を追い続ける場合は、変更前の対応を使い、同じIssueのタイトル、リンク名、リンク先のうち変わった箇所を更新する。
- **統合・分割**　引き続き追う一件には既存のIssueを使い、新たに成立した一件には専用Issueを作る。管理を終えた一件は次の手順で閉じる。
- **管理終了**　削除前に、正本の `main` でそのフォルダの最終版を含むコミットを特定する。削除の反映後、本文のリンクの `/tree/main/` を `/tree/<commit>/` に替える。`<commit>` には特定したコミットの完全なIDを使う。最終版を辿れることを確かめてCloseし、Closedになったことを確認する。
