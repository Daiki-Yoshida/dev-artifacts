# Applying AOD in DevArtifacts

- updated_at: 2026-12-13-23-13-45

DevArtifacts follows AI-Oriented Documentation (AOD) by default, with SERA as its governing philosophy. Apply each technique whenever the work falls within its stated scope. The same rule applies when AOD adds or revises a technique. Each local choice below applies only to the activity and documents it names. [SERA](../knowledge/canon/dev-philosophy/SERA.md) · [AOD methodology](../knowledge/canon/dev-methodology/ai-oriented-documentation/INDEX.md)

## Knowledge and distribution

- **Records** — Store DevArtifacts records in [documents/knowledge/records/](../knowledge/records/INDEX.md).
- **Editing the canon** (`documents/knowledge/canon/`). Do not apply TECHNIQUE-AOD-NOTATION to the texts of the canon or their indexes. Write both in Markdown in the author’s native Japanese. These texts constitute the development philosophy and methodologies themselves. The author works directly with these texts to check their meaning, discuss them and revise them. [Canon definition and editing rules](../knowledge/canon/CANON.md)
- **Preparing a distribution** (`artifacts/`). Apply TECHNIQUE-AOD-NOTATION when deriving a distribution pack from the canon. The consuming project's AI receives only the artifacts. Include the context, dependencies, definitions, conditions, exceptions and instructions it needs within the pack. Select the context for the consuming AI and reduce token cost at distribution time. For a distributed methodology, the entry point and labels must let the AI judge applicability and reach the relevant instructions within the pack. [TECHNIQUE-AOD-NOTATION](../knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NOTATION.md)

## Translation scope

Apply [TECHNIQUE-AOD-TRANSLATION](../knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-TRANSLATION.md#翻訳の適用範囲) to AI-facing originals. Exclude each `records/` tree, including its management documents, and the distribution tree `artifacts/`. The Japanese canon already serves as the author’s original text.

## Repository maintenance documents

The maintenance documents in `documents/repository/` have English Markdown originals and a Japanese edition for human readers under `ja/`. The repository glossary covers maintenance vocabulary. SERA concepts and methodology terms are defined in the corresponding texts of the canon. [Repository glossary](glossary/INDEX.md)
