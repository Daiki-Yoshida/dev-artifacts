# Applying AOD in DevArtifacts

- updated_at: 2026-12-06-12-09-00

DevArtifacts follows AI-Oriented Documentation (AOD) by default, with SERA as its governing philosophy. Apply each technique whenever the work falls within its stated scope. The same rule applies when AOD adds or revises a technique. Each local choice below applies only to the activity and documents it names. [SERA](../knowledge/subjects/dev-philosophy/SERA.md) · [AOD methodology](../knowledge/subjects/dev-methodology/ai-oriented-documentation/INDEX.md)

## Knowledge and distribution

- **Records** — Store DevArtifacts records in [documents/knowledge/records/](../knowledge/records/INDEX.md).
- **Editing subjects** (`documents/knowledge/subjects/`). Do not apply Notation to subject texts or their indexes. Write both in Markdown in the author’s native Japanese. The subject texts constitute the development philosophy and methodologies themselves. The author works directly with these texts to check their meaning, discuss them and revise them. [Subject editing rules](../knowledge/subjects/SUBJECTS.md)
- **Preparing a distribution** (`artifacts/`). Apply Notation when deriving a distribution pack from subjects. The consuming project's AI receives only the artifacts. Include the context, dependencies, definitions, conditions, exceptions and instructions it needs within the pack. Select the context for the consuming AI and reduce token cost at distribution time. For a distributed methodology, the entry point and labels must let the AI judge applicability and reach the relevant instructions within the pack. [Notation](../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-NOTATION.md)

## Repository maintenance documents

The maintenance documents in `documents/repository/` have English Markdown originals and a Japanese edition for human readers under `ja/`. The repository glossary covers maintenance vocabulary. SERA concepts and methodology terms are defined in their respective subjects. [Repository glossary](glossary/INDEX.md)
