# TECHNIQUE-AOD-TRANSLATION

- updated_at: 2026-12-20-07-25-19

Maintain full Japanese translations for all AI-facing originals in the document collection, including indexes. Exclude every `records/` subtree, including Work records and recorder documents, and every distribution `artifacts/` subtree.

1. Place one `ja/` at the collection entrance. Map each original path `P` to `ja/P` with identical names and case. Exclude the output from the original inventory.
2. The original index label must state that `ja/` is for humans only and AI must not read it. Exclude it from AI research, search and bulk reads. Access translations only to create, maintain or verify them against the originals.
3. Translate every heading, sentence, list, table, example and label in order, retaining notation, force, exceptions and pending decisions. Preserve external strings, identifiers, machine values and paths. Translate explanations without adding summaries or commentary.
4. Route internal references to translated counterparts and anchors. Retain actual destinations for excluded or external material. Record the translation's own edit time. Mirror moves and deletions. Compare content, structure, links and resulting decisions.
