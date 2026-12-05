# Applying AOD in DevArtifacts

- updated_at: 2026-12-06-08-44-48

Use SERA as the governing judgment criteria when maintaining DevArtifacts. Select AOD techniques according to the purpose and reader of each document. [SERA](../knowledge/subjects/dev-philosophy/SERA.md) · [AOD techniques](../knowledge/subjects/dev-methodology/ai-oriented-documentation/INDEX.md)

## Knowledge and distribution

- **Records** (`documents/knowledge/records/`). Apply RECORDS to the original dialogue and materials in their source language. Use Japanese Markdown for editorial indexes and provenance notes. Navigate the managed records through NAVIGATION and Label. [AOD intake procedure](../knowledge/subjects/dev-methodology/ai-oriented-documentation/RECORDS.md#記録を始めて取り込む)
- **Subjects** (`documents/knowledge/subjects/`). Organize the author's ideas in Japanese Markdown. Apply NAVIGATION and Label to the subject indexes. Use the subject model when deciding how to organize or select source material. [Subject model](models/SUBJECT_MODEL.md)
- **Artifacts** (`artifacts/`). Apply Notation when deriving a distribution pack from subjects. A consuming project's AI receives only the artifacts. Include the context, dependencies, definitions, conditions, exceptions and instructions it needs within the pack. [Notation](../knowledge/subjects/dev-methodology/ai-oriented-documentation/NOTATION.md)

## Maintaining this directory

- Use Notation for the English Markdown originals in `documents/repository/`, Versioning for document versions, and NAVIGATION and Label for indexes. [Notation](../knowledge/subjects/dev-methodology/ai-oriented-documentation/NOTATION.md) · [Versioning](../knowledge/subjects/dev-methodology/ai-oriented-documentation/VERSIONING.md) · [NAVIGATION](../knowledge/subjects/dev-methodology/ai-oriented-documentation/NAVIGATION.md) · [Label](../knowledge/subjects/dev-methodology/ai-oriented-documentation/LABELS.md)
- Use the repository glossary for maintenance vocabulary. SERA concepts and methodology terms retain their definitions in their respective subjects. [Repository glossary](glossary/INDEX.md)
- Apply Translation to this directory. The human edition is in `ja/`. [Translation](../knowledge/subjects/dev-methodology/ai-oriented-documentation/TRANSLATION.md)
- Preserve discussions and source versions about repository maintenance in the existing knowledge records. [Local record conventions and AOD intake procedure](models/RECORD_MODEL.md)
