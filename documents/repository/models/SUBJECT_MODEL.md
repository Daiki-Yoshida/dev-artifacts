# Subject model

- updated_at: 2026-12-06-10-49-31

A subject organizes knowledge from records into a standalone Japanese Markdown document about one topic in development philosophy or methodology. Preserve what was said, why, under which conditions and with what force. The record preserves the original exchange and its history.

Organization is the primary purpose. Rephrase, reorder or select material to the extent needed to organize it. Give a topic the space needed to explain it. Select context for a consuming AI and reduce token cost when deriving `artifacts/`. A distributed methodology must let an AI judge applicability at its entry point and labels, then reach the relevant instructions within the pack.

Apply AOD Versioning to every document maintained under `documents/knowledge/subjects/`, including philosophy and methodology texts, indexes and reference documents. When creating or editing a file, record its last edit time in `updated_at` immediately after the title. [Versioning](../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-VERSIONING.md)

## Structure and naming

This section is the canonical reference for folder layout and document naming under `documents/knowledge/subjects/`. When adding or changing a convention, specify which subjects and document types it covers.

- `INDEX.md` introduces development philosophy as the governing values and judgment criteria, and methodology as their practical application to a specific responsibility.
- `dev-philosophy/` holds SERA's index, the meanings and relationships of its four philosophies, and their naming. The index routes in order to `scb/`, `eic/`, `rtc/`, `ajf/`. Each has its own folder and index.
- `dev-methodology/` introduces methodologies and their common application principles. Name each methodology folder by what it achieves, its conditions of use and its responsibility. Its entry label identifies the activity it applies to and what it governs so a reader can decide whether to open it.

In the AOD subject folder, name each technique document `TECHNIQUE-<NAME>.md`, using the uppercase English technique name. For example, the History technique is in `TECHNIQUE-HISTORY.md`.

Within a philosophy or methodology, group material needed to answer the same question. Separate topics that can usefully be understood independently. The index identifies which questions each document addresses.

## Meaning and evidence

Write for a reader unfamiliar with the originating discussion. A record thread can cover several subjects, and a subject can draw on several threads. Definitions, objections and corrections from different points in the discussion may be organized into a newly written explanation.

Preserve each claim's object, rationale, conditions, exceptions, strength and adoption status. Establish what an approval covered and which earlier statement a correction qualified. Keep examples scoped to their cases, proposals and deferred decisions identifiable as such, and causal claims within what the evidence supports.

Omission within a subject has two grounds:

1. **Duplicate meaning.** Merge repeated explanations. Keep any new agreement, condition or counterexample conveyed by a repetition.
2. **Material wholly outside the topic.** Omit a genuine digression. Place knowledge belonging to another subject there. Retain an apparent aside that clarifies the meaning or limits of a claim.

The editor checks the account against the records. Explain all relationships necessary to understand the subject within its text. Keep references and quotations from records out of subject bodies and indexes, including source paths, links, record IDs and message numbers. [Subject organization procedure](../operations/SUBJECT_ORGANIZATION.md)
