# TECHNIQUE-AOD-SITUATION

- updated_at: 2026-12-20-12-01-17

A Situation is one circumstance worth tracking over time. Its presence in Project Situations means it is under management. A specification carries the current promise, [records](./TECHNIQUE-AOD-RECORDS.md) preserve evidence and a [Work](../work/INDEX.md) carries an undertaking. A constraint can matter indefinitely without a planned fix.

## Shared source

Use the latest shared `main` of the management root repository, or of the project repository in a single-repository layout. [PSM-ROOT](../project-structure-management/TECHNIQUE-PSM-ROOT.md) governs the layout decision. Read the collection there even from a feature worktree. Record branch-specific scope and conditions in the item.

Share changes independently of product integration through the authorized route to `main`, using a documentation PR when required. Keep pending changes distinct from shared state until verified. Follow [GVC-PUSH](../git-version-control/TECHNIQUE-GVC-PUSH.md).

If the project announces Situations on GitHub, use the child technique [AOD-ISSUE](./TECHNIQUE-AOD-ISSUE.md) for every item. Before removing or moving a folder, identify the existing route and the last shared revision containing it.

## Discover and register

For an overview read all labels across types in `situations/INDEX.md`. Select relevant entries for detail. When the target is known, go directly there. Address observed divergence. Reporting a finding to the requester may suffice.

For AI adding a new Situation, identify what merits continued tracking and why. An investigation request alone covers reporting. Explicit delegation to register if warranted can cover registration.

```ara-coordination
L3-Confirm
Announce the action and effects in advance, confirm explicit agreement covers them, act and report the result.
```

## Identity and placement

Use SERA to bound one phenomenon, request or question as `<situation-type>/<situation-name>`. Choose `divergence` for contract vs reality, `bug` for malfunction, `request` for desired improvement, `discussion` for unresolved decisions, `constraint` for limitations, `debt` for technical debt or `observation` for an unexplained phenomenon. Add a custom type only when none fits.

If several types fit, choose by what the subject wants to track. Link the collection entrance from the parent index. Under the document collection use `situations/<type>/<name>/INDEX.md` to route to `SITUATION.md` and optional detail. The collection index groups individual labels under `## ./<type>/`. Example:

```markdown
- [Save destination](./divergence/save-destination/INDEX.md) — [4] The client writes to a different location from the documented one.
```

In `SITUATION.md` identify the subject, scope, circumstances, present state, observations, decisions and decision makers, hypotheses, unknowns and evidence. Link relevant project or Work records, related Situation and Work identities and explain each relationship. Include a YAML field matching the label:

```yaml
importance: 4
```

Use 5 critical to project viability, 4 high impact on major goals, 3 material impact, 2 limited, 1 minimal, or `unknown` pending assessment. Set action priority separately by dependency and context.

## Maintain and retire

Update on change. Periodically reconsider accuracy, importance, grouping and continuing value. Move the same item on rename or reclassification. Merge observations when evidence warrants a common boundary, or split independent circumstances. Retain supporting facts, update identities, labels, incoming references and translations together.

When tracking ends, transfer lasting knowledge to its owners. Ensure Git can recover the final item and original evidence remains accessible. Remove its folder, labels, empty category headings and obsolete references, updating translations together. Keep `situations/INDEX.md` even when empty.
