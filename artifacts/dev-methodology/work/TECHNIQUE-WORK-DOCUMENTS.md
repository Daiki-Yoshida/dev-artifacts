# TECHNIQUE-WORK-DOCUMENTS

- updated_at: 2026-12-20-07-31-20

Every Work uses Git and [AOD](../ai-oriented-documentation/INDEX.md) from inception. Determine permitted storage and audience, even for private research. Continue in permitted storage if publication is restricted. If none is available, disclose the limitation and preservation gap and arrange authorized storage.

The management repository's `documents/works/INDEX.md` lists every unfinished Work, including paused, waiting and closing items. Group individual labels under headings such as `## ./feature/`. Use `documents/works/<work-type>/<work-name>/`:

- `INDEX.md` — Identity, purpose, criteria, shared premises, routes to documents and applicable Issue.
- `STATE.md` — Confirmed results, remaining work, requests and recipients, next actions. Replace pending questions with outcomes.
- [Context](./TECHNIQUE-WORK-CONTEXT.md) — `context/INDEX.md` routes to reusable knowledge by topic.
- [Records](../ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md) — `records/INDEX.md` routes to original dialogue, materials and verification output.

Use AOD notation, timestamps, history and Japanese translations with records excluded from translation. Cite consulted versions. Preserve the prior agreement in Git before revision. Capture external text separately when exact prior wording matters.

## Preserve and transfer

After [closure steps 1 and 2](./LIFECYCLE.md#close), commit the complete final state. Identify its commit and paths. Verify access at required destinations before removing anything. Ensure the commit stays reachable after branch deletion. Squashing creation through removal into one commit can erase that intermediate state. Preserve the final commit or integrate preservation and removal separately.

While handover or preservation remains unconfirmed, keep the documents and active label. Record the gap in `STATE.md`. Resume at that gap, use transferred records at their destination and preserve any new decisions before proceeding.

1. Confirm storage and audience. Move the contents of Work `records/` directly under the project's `records/works/<work-type>/<work-name>/`. Preserve both sides of collisions.
2. Compare original files, attachments, threads, intakes and provenance to the final revision. Repair recorder navigation. Verify access from the project records entrance through Work Identity to each source.
3. Update incoming references from active documents, Situations and other Works. Route present guidance to its new owner, evidence to transferred intakes and historical claims to the final Git revision and path. Maintain a route from the Work until removal. Commit the transfer and reference changes together. Check required shared access.

## Remove the active entry

After resource cleanup and any Issue closure, check current originals and translations for dependencies on paths being removed. Remove only this Work's active folder and translation, its labels and any emptied type heading. Keep the collection entrance. Commit the removal and index updates together. Where shared, reflect them on the coordination branch through authorized procedures. Verify handover destinations and evidence still resolve and Git can recover the final documents.
