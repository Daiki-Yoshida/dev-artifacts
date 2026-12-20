# Work targets and authority

- updated_at: 2026-12-20-09-58-40

```yaml
importance: 3
```

Within one Work, different parties can maintain the Work documents, own the code and authorize changes to a shared destination. The [rebuild Work `refactor/rebuild-dev-artifacts`](https://github.com/Daiki-Yoshida/dev-artifacts/blob/1096b91063b6418ec7b842e3644b70502ce2da2f/documents/works/refactor/rebuild-dev-artifacts/INDEX.md) identified the open question of how to keep ownership, permission and actual effects aligned when editing, verifying, committing, pushing, posting to Issues and removing worktrees.

## Evidence from Plaru

[A personal management repository sits inside the team root](https://github.com/Daiki-Yoshida/plaru_root_local/blob/c9db36294425d7b9e89d1bd4de112cf4f10a6f49/documents/project/management-root-design.md#L17-L36). In [one Work](https://github.com/Daiki-Yoshida/plaru_root_local/blob/c9db36294425d7b9e89d1bd4de112cf4f10a6f49/.worktrees/feat/premium-passport/documents/INDEX.md#L22-L31), the personal repository tracks the documents while adjacent Expo and API worktrees belong to separate team repositories. Both use the same branch name. The Work creation and cleanup scripts managed Expo, while the developer managed the API worktree manually. [Personal Issue communication rules](https://github.com/Daiki-Yoshida/plaru_root_local/blob/c9db36294425d7b9e89d1bd4de112cf4f10a6f49/documents/project/agent-comms-issues.md#L106-L133) also distinguish authority to communicate from authority to change team assets.

## Git tracking and authority in Issue #216

In [Issue #216](https://github.com/Daiki-Yoshida/dev-artifacts/issues/216), the management repository already tracked 32 Work documents on a pushed Work branch. The same paths appeared as untracked in a local checkout of `main`. The supervisor confused the checkout state with whether Git had preserved the documents. The owner authorized merging only the management repository’s PR. The component PR stayed open.

The [follow-up report](https://github.com/Daiki-Yoshida/dev-artifacts/issues/216#issuecomment-6501917782) records a Git reproduction and the guidance merged in [PR #217](https://github.com/Daiki-Yoshida/dev-artifacts/pull/217). The independent agent evaluation remained outstanding. Given only the current pack and the scenario, would a fresh agent distinguish the saved version, its visibility on the baseline and the local checkout state, then act only on the authorized repository?

## Open question

Given [Work checkout selection](../../../../canon/dev-methodology/work/WORKSPACE.md) and [GVC-PUSH destination checks](../../../../canon/dev-methodology/git-version-control/TECHNIQUE-GVC-PUSH.md), how can a developer detect a mismatch between intended and actual targets when handing over a Work or adding a component? Whether PSM, Work, DIM, GVC and ARA already cover this and where additional guidance would belong remain open.

## Deferred question about destructive operations

The author grouped safeguards for destructive operations with this question. A Work can identify a target without settling who may discard its contents. In the Plaru example, would a cleanup request covering Expo also cover the manually managed API worktree?

Compare the intended target with the resolved path, repository and checked-out branch. Consider what could be lost if a link points elsewhere, a worktree holds ignored files or unshared commits, or a cleanup operation reaches a persistent volume shared with another environment. Which checks already follow from Work, [DIM resource retention](../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-ENVIRONMENT.md#資源を保全し用途を終えたものを解放する) and GVC? What additional authority, if any, would forced removal or rewriting shared history require?
