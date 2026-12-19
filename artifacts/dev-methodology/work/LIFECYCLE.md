# Work lifecycle

- updated_at: 2026-12-20-07-31-20

## Start and continue

Identify the management location and who may perform each operation. Hold writes to a shared destination until location and assignments are clear. Recheck the assignment on handover. Check for a matching [Work Identity](./TECHNIQUE-WORK-IDENTITY.md). Establish the responsibility and acceptance criteria, [documents](./TECHNIQUE-WORK-DOCUMENTS.md) and, when required, a [Work Issue](./TECHNIQUE-WORK-ISSUE.md). Select [checkouts](./WORKSPACE.md) and [resources](./RESOURCES.md) per target. Relate results and evidence to the Work across repositories.

As facts change, assess [divergence](./DIVERGENCE.md). For AI changing agreed responsibilities or acceptance criteria, show the before and after to whoever can change the contract.

```ara-coordination
L3-Confirm
Announce the action and effects in advance, confirm explicit agreement covers them, act and report the result.
```

Preserve the previous agreement in Git. Record the change, rationale and evidence, bring documents and any announcement into agreement and revisit affected work and verification.

## Handover and integration

Commit meaningful progress. Communicate the accessible revision, responsibilities, next actions and any pending publication. Share when recipients need it under [GVC](../git-version-control/INDEX.md). Distinguish local edits, commit, push to a working branch and integration into the coordination branch. If integration must wait, preserve the working version and state what recipients can access now.

Verify and integrate each changed part by its owner's procedure. Identify the revisions the consuming product actually uses, including verification tooling. Repeat the necessary checks on the integrated combination. A merged engine change alone leaves the game's behavior unverified.

## Close

For AI entrusted with closing the Work, identify the resources and documents to remove in step 3 and their handover destinations.

```ara-coordination
L2-Notify
Announce the action and effects in advance, act autonomously and report the result.
```

1. Reconcile each responsibility with the acceptance criteria and evidence. Distinguish verified results, cancellation by the authorized party with reasons, and transfer accepted under another Work's contract. Address residual obligations even after cancellation. A Situation alone cannot accept responsibility. Record the outcome, remaining effects, revisions, decisions and evidence in `STATE.md`.
2. Inspect owning project documents. Update affected specifications, decisions and procedures or verify they already agree. Add previously undocumented facts where SERA and AOD call for them. Review context topics and attachments. Transfer reusable knowledge, evidence, ongoing circumstances and pending commitments to their owners. Link destinations from `STATE.md` and verify recipients can use them independently at the required shared revision. **Hold closure until every commitment is fulfilled, duly cancelled or accepted elsewhere and the handover is verified.**
3. Preserve final evidence and the final document revision, then [transfer records and repair references](./TECHNIQUE-WORK-DOCUMENTS.md#preserve-and-transfer). Verify ownership and saved state before releasing dedicated resources and checkouts. Hand retained resources to their next owner and return shared resources to provider control. Where applicable publish the outcome and [close the Issue](./TECHNIQUE-WORK-ISSUE.md). Once all checks pass and no obligation remains, [remove the active documents](./TECHNIQUE-WORK-DOCUMENTS.md#remove-the-active-entry) and verify continued access.
