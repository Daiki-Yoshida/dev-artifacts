# Subject model

- updated_at: 2026-12-06-11-42-28

A subject organizes knowledge from records into a standalone document about one topic in development philosophy or methodology. Rephrase, reorder or select material to the extent needed to organize it. Give each topic the space needed to explain it.

Apply Versioning to every document maintained under `documents/knowledge/subjects/`, including philosophy and methodology texts, indexes and reference documents. For the language and format of subject texts and indexes, follow the repository’s AOD application policy. [Versioning](../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-VERSIONING.md) · [Editing subjects](../AOD_APPLICATION.md#knowledge-and-distribution)

## Structure and naming

This section is the canonical reference for folder layout and document naming under `documents/knowledge/subjects/`. When adding or changing a convention, specify which subjects and document types it covers.

- `INDEX.md` directs readers seeking development judgment criteria to `dev-philosophy/` and those seeking procedures for a particular responsibility to `dev-methodology/`.
- `dev-philosophy/` covers the four philosophies, their relationships and their naming. Its index links to each philosophy’s folder index in the order `scb/`, `eic/`, `rtc/`, `ajf/`.
- The entry point in `dev-methodology/` presents the common application principles and a label for each methodology. Give each methodology a folder named for its purpose, conditions of use and responsibility. Its label identifies the activity it applies to and what it governs. [Methodology scope and application](../../knowledge/subjects/dev-methodology/METHODOLOGY.md) · [Label](../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-LABEL.md#ラベルに書くこと)

In the AOD subject folder, name each technique document `TECHNIQUE-<NAME>.md`, using the uppercase English technique name. For example, the History technique is in `TECHNIQUE-HISTORY.md`.

Within a philosophy or methodology, group material needed to answer the same question. Separate topics that can usefully be understood independently.

## Meaning and evidence

Write for a reader unfamiliar with the originating discussion. A record thread can cover several subjects, and a subject can draw on several threads. Definitions, objections and corrections from different points in the discussion may be organized into a newly written explanation.

Preserve each claim's object, rationale, conditions, exceptions, strength and adoption status. Establish what an approval covered and which earlier statement a correction qualified. Keep examples scoped to their cases, proposals and deferred decisions identifiable as such, and causal claims within what the evidence supports.

Omission within a subject has two grounds:

1. **Duplicate meaning.** Merge repeated explanations. Keep any new agreement, condition or counterexample conveyed by a repetition.
2. **Material wholly outside the topic.** Omit a genuine digression. Place knowledge belonging to another subject there. Retain an apparent aside that clarifies the meaning or limits of a claim.

The editor checks the account against the records. Explain all relationships necessary to understand the subject within its text. Keep references and quotations from records out of subject bodies and indexes, including source paths, links, record IDs and message numbers. [Subject organization procedure](../operations/SUBJECT_ORGANIZATION.md)
