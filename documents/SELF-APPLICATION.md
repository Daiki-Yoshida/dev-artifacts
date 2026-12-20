# Self-application

- updated_at: 2026-12-20-12-28-56

## Before searching or editing

- Exclude `documents/records/legacy-format/` from searches and bulk operations. Only an explicit user instruction permits investigation, viewing or any operation there. [Record collection](./records/INDEX.md)
- Use original documents for project work. Exclude `documents/ja/` from searches and reads except when creating, updating or checking translations.
- Keep agents and their tools out of `.secrets/`, including directory listings, searches and file operations. [PSM-SECRETS](../canon/dev-methodology/project-structure-management/TECHNIQUE-PSM-SECRETS.md)

## Working on DevArtifacts

DevArtifacts applies the development philosophy, methodologies and techniques it develops to its own development and maintenance. [SERA](../canon/dev-philosophy/SERA.md) guides decisions. Follow the [canon](../canon/INDEX.md) and its [adoption and application rules](../canon/dev-methodology/METHODOLOGY.md#方法論と技法の採用条件採用依存) as the guidance evolves.

Use the [methodology index](../canon/dev-methodology/INDEX.md) to select the rules for the task. Distinguish proposals from adopted rules. When explaining a practice or rule, identify the system it belongs to, its subject and when it applies. State the scope again when it changes.

To resume work, select the [Work](./works/INDEX.md) and read its contract and `STATE.md`. For current issues and open questions, see [Project Situations](./situations/INDEX.md).

This document records only decisions specific to DevArtifacts. For each local rule or exception, state what it covers and why. The canon governs the rest, including methodologies with no section here.

## Git Version Control (GVC)

DevArtifacts uses Japanese for commit subjects and bodies under [GVC-COMMIT](../canon/dev-methodology/git-version-control/TECHNIQUE-GVC-COMMIT.md#件名と本文に変更の意味を残す) so readers can follow discussions of the canon and the reasons for changes in the same language.

## AI-Oriented Documentation (AOD)

Apply [AOD](../canon/dev-methodology/ai-oriented-documentation/INDEX.md) to the documents used to develop DevArtifacts. For example, the discussions that define AOD are themselves preserved under AOD-RECORDS.

### Situation Issues

DevArtifacts uses [AOD-ISSUE](../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-ISSUE.md) to make all active Situations discoverable from [GitHub Issues](https://github.com/Daiki-Yoshida/dev-artifacts/issues) across development branches. The authoritative collection is [`documents/situations/` on `main`](https://github.com/Daiki-Yoshida/dev-artifacts/tree/main/documents/situations/). Use Japanese titles after `[SituationIssue]` and link each Issue to the corresponding original folder.

### Canon, records and distribution

- **Records** — Keep original discussions and materials about the canon and the project in [documents/records/](records/INDEX.md). Use [threads](records/RECORDS.md#threads-and-intakes) to follow one inquiry across the design of a technique and its use here.
- **Editing the canon** — The [canon](../canon/INDEX.md) constitutes the philosophy and methodologies themselves. Exclude its texts and indexes from AOD-NOTATION. Write both in Japanese Markdown so the author can discuss, verify and revise the intended meaning directly in their native language. [Canon definition and editing rules](../canon/CANON.md)
- **Preparing a distribution** — Apply [AOD-NOTATION](../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NOTATION.md) when deriving a pack in `artifacts/`. A recipient AI sees only that pack. Select the context and reduce token use while retaining the necessary definitions, dependencies, conditions, exceptions and instructions. For each methodology, the entry point and labels must let the AI determine applicability and reach the relevant procedures inside the pack.

### Translation scope

Use English Markdown for the AI-facing originals in `documents/`. Keep the corresponding Japanese edition for human readers under `documents/ja/`, including indexes, the glossary, Situations and Work documents. [AOD-TRANSLATION](../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-TRANSLATION.md#翻訳の適用範囲) excludes every `records/` tree, including its management documents, and `artifacts/`. The Japanese canon is the author’s original text.
