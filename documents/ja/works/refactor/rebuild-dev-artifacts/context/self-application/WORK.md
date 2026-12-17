# 再構成でのWorkの適用

- updated_at: 2026-12-16-19-21-17

創案者によれば、以前のWork Issueには約2,000件のコメントが蓄積した。このWorkでは、現行の契約をIssue本文、引継ぎを `STATE.md`、主題別の決定を `context/` に置く。IssueとWorkの索引で達成条件が一致しない場合は、関連する合意とGit履歴を調べる。それでも範囲が不明なら創案者に尋ねる。[Issueと文書の議論](../../../../../../records/dev-methodology-work/2026-12-02-01-issue-and-work-documents/INDEX.md)・[Work Issueの規則](../../../../../../../canon/dev-methodology/work/TECHNIQUE-WORK-ISSUE.md)

創案者は乖離への対処を、SERAと利用可能なコンテキストに基づくWork担当者またはAIに委ねる。マップ生成の例は、実装、現在の契約、引き受ける仕事そのものがどう変わり得るかを示す。既存のWorkの技法は変更の記録と伝達を扱う。[乖離の例](../../../../../../../canon/dev-methodology/work/DIVERGENCE.md)

プロジェクトは共有資源を維持する。Workは引き受けた仕事専用の資源を所有する。一回の実行はその一回限りの一時出力を所有する。`.worktrees/<work-type>/<work-name>/` の直下の各項目は、そのWorkの中のworktreeを識別する。たとえば `backend/` と `backend-test/` は同じリポジトリの別ブランチを保持できる。このWorkを改名する場合は、[改名手順](../../../../../../../canon/dev-methodology/work/TECHNIQUE-WORK-IDENTITY.md#同じworkを改名する)に従い、Issue #229、作業文書、旧名で作成した資源を引き続きこのWorkに結び付ける。CANONはIssueコメントの用途を定めている。以前のコメント書式案は提案段階にある。[ワークスペース](../../../../../../../canon/dev-methodology/work/WORKSPACE.md)・[資源](../../../../../../../canon/dev-methodology/work/RESOURCES.md)

レビューでは索引による案内、文書配置、原記録の移管、資源の後片付けについての重複も指摘された。調査結果はレビューした版に関するものである。編集を提案する前に該当技法を現行の3段階の終了手順と比較する。[レビューとその後の決定](../../../../../../records/dev-methodology-work/2026-12-07-01-work-techniques-and-closure/INDEX.md)・[現行の終了手順](../../../../../../../canon/dev-methodology/work/LIFECYCLE.md#成果を確かめ仕事を終える)

以前のプロジェクトでは同じ版の索引がWorkを進行中とし、READMEが完了としていた。そのため、このブランチの現在の状況は[STATE.md](../../STATE.md)に置く。索引とIssueは契約を示す。[以前のプロジェクトの索引](https://github.com/Daiki-Yoshida/dunlyth/blob/93b0b7170ec7b8214b69ffa038e4afbd3d194c94/.worktrees/refactor/traversal-sight-spatialread/documents/INDEX.md)・[同じ版のREADME](https://github.com/Daiki-Yoshida/dunlyth/blob/93b0b7170ec7b8214b69ffa038e4afbd3d194c94/.worktrees/refactor/traversal-sight-spatialread/documents/README.md)

## このWorkの終了に備える

撤去前に、各責務について履行、権限を持つ主体による取りやめ、別のWorkによる引受けのいずれに該当するかを `STATE.md` と照合する。必要な資料と知識の引継ぎも確認する。[終了時の引継ぎ](../../../../../../../canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md#終了時に作業文書を引き継ぎ撤去する)では、残るSituationからこのWorkへの参照を確認する。たとえば実行環境の技法の所属が引き続き未決なら、[環境の検討資料](../development-environment/EXECUTION-ENVIRONMENT.md)にある前提のうち必要なものを該当するSituationやプロジェクト文書に引き継ぐ。このWorkの原記録は `documents/records/works/refactor/rebuild-dev-artifacts/` に移管する。Issue #229から、ブランチの削除後も残る最終版を辿れるようにする。
