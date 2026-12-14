# 再構成でのWorkの適用

- updated_at: 2026-12-14-17-57-01

創案者によれば、以前のWork Issueには約2,000件のコメントが蓄積した。このWorkでは、現行の契約をIssue本文、引継ぎを `STATE.md`、主題別の決定を `context/` に置く。IssueとWorkの索引で達成条件が一致しない場合は、関連する合意とGit履歴を調べる。それでも範囲が不明なら創案者に尋ねる。[Issueと文書の議論](../../../../../../records/dev-methodology-work/2026-12-02-01-issue-and-work-documents/INDEX.md)・[Work Issueの規則](../../../../../../../canon/dev-methodology/work/TECHNIQUE-WORK-ISSUE.md)

創案者は乖離への対処を、SERAと利用可能なコンテキストに基づくWork担当者またはAIに委ねる。マップ生成の例は、実装、現在の契約、引き受ける仕事そのものがどう変わり得るかを示す。既存のWorkの技法は変更の記録と伝達を扱う。[乖離の例](../../../../../../../canon/dev-methodology/work/DIVERGENCE.md)

プロジェクトは共有資源を維持する。Workは引き受けた仕事専用の資源を所有する。一回の実行はその一回限りの一時出力を所有する。`.worktrees/<work-type>/<work-name>/` の直下の各項目は、そのWorkの中のworktreeを識別する。たとえば `backend/` と `backend-test/` は同じリポジトリの別ブランチを保持できる。以前のメモでは、旧Work名で作成した資源とIssueコメントの書式案も設計上の論点に挙がっていた。CANONはコメントの用途を定めている。いずれかの論点が選定された利用先の活動に影響する場合は、案を要件として扱う前に現在の本文を参照する。[ワークスペース](../../../../../../../canon/dev-methodology/work/WORKSPACE.md)・[資源](../../../../../../../canon/dev-methodology/work/RESOURCES.md)

レビューでは索引による案内、文書配置、原記録の移管、資源の後片付けについての重複も指摘された。調査結果はレビューした版に関するものである。編集を提案する前に該当技法を現行の3段階の終了手順と比較する。[レビューとその後の決定](../../../../../../records/dev-methodology-work/2026-12-07-01-work-techniques-and-closure/INDEX.md)・[現行の終了手順](../../../../../../../canon/dev-methodology/work/LIFECYCLE.md#成果を確かめ仕事を終える)

以前のプロジェクトでは同じ版の索引がWorkを進行中とし、READMEが完了としていた。そのため、このブランチの現在の状況は[STATE.md](../../STATE.md)に置く。索引とIssueは契約を示す。[以前のプロジェクトの索引](https://github.com/Daiki-Yoshida/dunlyth/blob/93b0b7170ec7b8214b69ffa038e4afbd3d194c94/.worktrees/refactor/traversal-sight-spatialread/documents/INDEX.md)・[同じ版のREADME](https://github.com/Daiki-Yoshida/dunlyth/blob/93b0b7170ec7b8214b69ffa038e4afbd3d194c94/.worktrees/refactor/traversal-sight-spatialread/documents/README.md)
