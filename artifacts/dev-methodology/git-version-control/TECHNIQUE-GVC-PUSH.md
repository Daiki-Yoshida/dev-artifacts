# TECHNIQUE-GVC-PUSH

- updated_at: 2026-12-20-07-23-44

For every AI push, including private branches, tags and published procedures, identify changes, destination and effects. [Existing agreement](../ai-reasoning-and-action/TECHNIQUE-ARA-COORDINATION.md) can cover them. Hold uncovered actions.

```ara-coordination
L3-Confirm
Announce the action and effects in advance, confirm explicit agreement covers them, act and report the result.
```

## Before sending

1. Establish source repository and exact revision. Resolve actual push destinations and every ref to update. Fetch URLs, upstream and push destinations may differ.
2. Compare current destination and proposed revision. Inspect all newly shared commits and differences, including inherited history on a new branch. Stop on unrelated or prohibited disclosure. Check for secrets without revealing values, including intermediate commits.
3. Identify consumers, branch protection, permissions, quality requirements, CI and deployments. Verify the proposed revision satisfies the destination's conditions. Local fixes outside the commit cannot demonstrate that revision passed.

## Send and verify

Use the [published procedure](../development-infrastructure-management/TECHNIQUE-DIM-PROCEDURE.md) where provided. Check its mapping. When using Git directly, specify the remote and target. Example preview for one branch:

```bash
git push --dry-run --porcelain origin HEAD:refs/heads/feature/load-v1-saves
```

Stop on unexpected refs, including tags. Once the destination, effects and agreement are confirmed and `HEAD` still identifies the reviewed commit, use the same mapping:

```bash
git push origin HEAD:refs/heads/feature/load-v1-saves
```

Check per-ref results and compare remote revisions with those sent. On interruption, rejection or unexpected update, establish actual remote state before retrying. Report destination, result, uncertainty and side effects.
