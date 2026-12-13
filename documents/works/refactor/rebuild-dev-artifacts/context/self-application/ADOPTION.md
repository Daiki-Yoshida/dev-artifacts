# Work and AOD adoption review

- updated_at: 2026-12-13-21-15-19

## Established scope

The [common rules](../../../../../knowledge/canon/dev-methodology/METHODOLOGY.md#方法論と技法の採用条件採用依存) pass adoption conditions and required dependencies from a methodology to its techniques. [AOD](../../../../../knowledge/canon/dev-methodology/ai-oriented-documentation/AOD.md#採用条件と採用依存) applies to every project, including those that still need to create their development documents. All nine techniques inherit Git. Only operations that use GitHub require it.

Every project adopts [Work](../../../../../knowledge/canon/dev-methodology/work/LIFECYCLE.md#採用条件と採用依存) and WORK-IDENTITY. The author identified [Work Identity](../../../../../knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-IDENTITY.md) as the core of Work. The full `<work-type>/<work-name>` is the Work Identity, independent of GitHub or branch naming. For example, `feature/recommendation` identifies the Work. Developing the recommendation algorithm describes its purpose. The type groups related work and helps the holder define its boundary. Experiments, successive backend branches and frontend work can all serve one algorithm development Work. If the undertaking ends with a comparison of candidates, that comparison can fulfil a Work of its own. The author leaves this boundary to the holder under SERA. Other techniques make it easier to find the same Work and preserve its contract across handoffs.

## Recording and communicating a Work

The author requires [WORK-DOCUMENTS](../../../../../knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md#採用条件と採用依存) for every Work, including a private investigation. Git and AOD support preservation. WORK-CONTEXT inherits its parent's requirements. Sharing the documents can also communicate the contract to the people who can read them.

[WORK-ISSUE](../../../../../knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-ISSUE.md#採用条件と採用依存) communicates the contract, changes, progress and results. Use one dedicated Issue when the Work needs to be announced to others and the project permits GitHub Issues for that purpose. Preserve any communication needed as lasting evidence in the Work documents.

## Team authority

An individual can establish and pursue a Work independently. Collaboration follows the team’s own agreements and practices. A contributor may have access to a team repository where opening a Work Issue would interfere with the team's process. The same concern applies to changing a report, commenting, closing an Issue or sharing Work documents and original records. [SERA on control](../../../../../knowledge/canon/dev-philosophy/eic/PHILOSOPHY.md#作用の制御と契約の維持) distinguishes technical capability, authority and the action actually taken.

When a team assigns Issue operations to a maintainer, the contributor can prepare the information while the maintainer performs the operation. Check the result on the same Issue. The [Issue procedure](../../../../../knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-ISSUE.md#issueの操作を分担する) and [document sharing procedure](../../../../../knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md#workドキュメントに書くこと) apply the project's existing division of responsibilities.

If a project restricts writes to its shared repository, retain the records in an authorized location. When none is available, identify what remains unrecorded and arrange permitted storage. This rebuild uses [Issue #229](https://github.com/Daiki-Yoshida/dev-artifacts/issues/229) and [Work documents](../../INDEX.md).

## Other questions from the review

- Common rules. Clarify how permitted setup differs from a dependency that the project cannot use. Determine when a project-specific alternative fulfils the methodology's contract, especially if it replaces a required dependency.
- AOD. Clarify how mandatory adoption relates to the objects each technique governs. For example, [AOD-RECORDS](../../../../../knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md#原記録を保つ) preserves original materials in their original form while the surrounding documentation follows the applicable writing rules.
