# Work and AOD adoption review

- updated_at: 2026-12-14-06-24-07

## Established scope

Under the [common rules](../../../../../knowledge/canon/dev-methodology/METHODOLOGY.md#方法論と技法の採用条件採用依存), adoption requires fulfilling the contract, creating what it requires when missing and maintaining it. Each technique applies to the objects and actions within its own scope.

Every project adopts [AOD and all its techniques](../../../../../knowledge/canon/dev-methodology/ai-oriented-documentation/AOD.md#採用に伴う整備と維持). Provide and maintain the documentation, indexes and labels, glossary, human translations of the covered documents, the Project Situations index and a repository location for original records. [AOD-RECORDS](../../../../../knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md#原記録を保つ) preserves captured originals in their source language and format. All AOD techniques inherit Git. Only operations that use GitHub require it.

Every project adopts [Work](../../../../../knowledge/canon/dev-methodology/work/LIFECYCLE.md#採用条件と採用依存) and WORK-IDENTITY. The author identified [Work Identity](../../../../../knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-IDENTITY.md) as the core of Work. The full `<work-type>/<work-name>` is the Work Identity, independent of GitHub or branch naming. For example, `feature/recommendation` identifies the Work. Developing the recommendation algorithm describes its purpose. The type groups related work and helps the holder define its boundary. Experiments, successive backend branches and frontend work can all serve one algorithm development Work. If the undertaking ends with a comparison of candidates, that comparison can fulfil a Work of its own. The author leaves this boundary to the holder under SERA. Other techniques make it easier to find the same Work and preserve its contract across handoffs.

## Scope of AOD techniques

[AOD scope](../../../../../knowledge/canon/dev-methodology/ai-oriented-documentation/AOD.md#適用範囲) distinguishes what a document is used for from its role in the current operation. An index may guide current work, mirror the original in translation or belong to a captured source. For the last case, preserve the captured index and keep the recorder’s guidance separate.

[AOD-VERSIONING](../../../../../knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-VERSIONING.md#適用範囲) applies to every AOD-managed document except captured originals. Each index, glossary, Work document, provenance note and translation carries its own last edit time. Preserve any timestamps already present in the captured material. [DevArtifacts record intake](../../../../../knowledge/records/RECORDS.md#captured-folders-and-editorial-notes) · [Work documents](../../../../../knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md#workドキュメントに書くこと)

[AOD-TRANSLATION](../../../../../knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-TRANSLATION.md#翻訳の適用範囲) covers AI-facing originals by default, including new document types, Work indexes, state and context. Exclude each `records/` tree, including its indexes and provenance notes, and the `artifacts/` distribution tree. Translate labels in a covered index and keep links to excluded material pointing to the original. The [local policy](../../../../../repository/AOD_APPLICATION.md#translation-scope) covers DevArtifacts.

## Recording and communicating a Work

The author requires [WORK-DOCUMENTS](../../../../../knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md#採用条件と採用依存) for every Work, including a private investigation. Git and AOD support preservation. WORK-CONTEXT inherits its parent's requirements. Sharing the documents can also communicate the contract to the people who can read them.

[WORK-ISSUE](../../../../../knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-ISSUE.md#採用条件と採用依存) communicates the contract, changes, progress and results. Use one dedicated Issue when the Work needs to be announced to others and the project permits GitHub Issues for that purpose. Preserve any communication needed as lasting evidence in the Work documents.

## Team authority

An individual can establish and pursue a Work independently. Collaboration follows the team’s own agreements and practices. A contributor may have access to a team repository where opening a Work Issue would interfere with the team's process. The same concern applies to changing a report, commenting, closing an Issue or sharing Work documents and original records. [SERA on control](../../../../../knowledge/canon/dev-philosophy/eic/PHILOSOPHY.md#作用の制御と契約の維持) distinguishes technical capability, authority and the action actually taken.

When a team assigns Issue operations to a maintainer, the contributor can prepare the information while the maintainer performs the operation. Check the result on the same Issue. The [Issue procedure](../../../../../knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-ISSUE.md#issueの操作を分担する) and [document sharing procedure](../../../../../knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md#workドキュメントに書くこと) apply the project's existing division of responsibilities.

If a project restricts writes to its shared repository, retain the records in an authorized location. When none is available, identify what remains unrecorded and arrange permitted storage. This rebuild uses [Issue #229](https://github.com/Daiki-Yoshida/dev-artifacts/issues/229) and [Work documents](../../INDEX.md).

## Applying the dependency rules

The [common rules](../../../../../knowledge/canon/dev-methodology/METHODOLOGY.md#方法論と技法の採用条件採用依存) use the permissions of the target environment. When a required dependency is unavailable, follow a designated alternative if one exists. Otherwise identify the constraint and the part of the contract that cannot be fulfilled. The [SIPM environment discussion](../../../../../situations/discussion/sipm-execution-environment/INDEX.md) tracks what this means for Docker and the environment a project provides.
