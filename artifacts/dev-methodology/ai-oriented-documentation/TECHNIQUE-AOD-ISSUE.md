# TECHNIQUE-AOD-ISSUE

- updated_at: 2026-12-20-12-01-57

Child of [AOD-SITUATION](./TECHNIQUE-AOD-SITUATION.md). The project decides whether to announce Situations through GitHub Issues. When enabled, maintain exactly one open Situation Issue per active Situation, including all existing entries at rollout. Confirm the designated repository, audience access, permitted disclosure and authorized operators. GitHub Issues is required for these operations.

For AI creating, editing or closing a Situation Issue, apply separately to each action. A prior assignment covering the repository and operation can supply agreement.

```ara-coordination
L3-Confirm
Announce the action and effects in advance, confirm explicit agreement covers them, act and report the result.
```

Hold any operation blocked by authority or disclosure limits. Report the affected entries and reason to the maintainer. Continue tracking them in the authoritative collection.

## Publish and reconcile

1. Check the shared `main` collection index. Match open `[SituationIssue]` entries by destination repository and folder. Reuse the dedicated Issue or create one if missing. Keep originating reports and Work Issues separate.
2. Use a descriptive title such as `[SituationIssue] Save data becomes corrupt during autosave`. The entire body is one link to the item's folder on `main`, labeled with its Situation Identity.

```markdown
[bug/save-data-corruption](https://github.com/example/game/tree/main/documents/situations/bug/save-data-corruption/)
```

3. Verify the published title and link, then reach `INDEX.md` and `SITUATION.md` through that folder. The link supplies the mapping without a reciprocal Issue number. Assess new information in comments for inclusion in the authoritative item.

After changes reach `main`, update affected announcements. During periodic review compare all active entries against open Situation Issues for omissions, duplicates and broken routes.

- Keep details, evidence and importance in the source. Leave the Issue unchanged when title and link still match.
- On rename or reclassification use the previous mapping to update the same Issue's title, link label or path as needed.
- On merge or split keep Issues for continuing items, create one per new item and retire those whose tracking ends.
- Before removal identify the final commit on shared `main` containing the folder. After removal reaches `main`, replace `/tree/main/` in the single link with `/tree/<full-commit-id>/`. Verify access to the final folder, close the Issue and confirm Closed status.
