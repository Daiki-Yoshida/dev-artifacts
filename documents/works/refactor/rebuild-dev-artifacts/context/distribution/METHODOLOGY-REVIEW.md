# Methodology review for the first pack

- updated_at: 2026-12-20-07-01-03

The author chose **Programming Design and Implementation (PDI)**, English directory name `programming-design-and-implementation`. PDI covers the act of programming, including product code, tests and development scripts. Design and implementation have distinct responsibilities within one methodology. The [first pack selection](../../../../../situations/discussion/first-pack-scope/SITUATION.md) remains open.

## Review order

1. **Programming design and implementation (PDI).** The author wants to follow SERA when programming. Extract only concrete techniques and procedures from the earlier `documents-artifacts`. Evaluate each against SERA and the responsibilities already covered by PDI.
2. **Change and compatibility management.** The author chose [PDI-COMPATIBILITY](../../../../../../canon/dev-methodology/programming-design-and-implementation/TECHNIQUE-PDI-COMPATIBILITY.md) to cover guarantees when callers and implementations update separately or a later version uses stored data. The contract with users determines whether they need continued access in the old format or conversion can preserve what they need. The author deferred the review of [procedures specific to other methodologies](../../../../../situations/discussion/methodology-specific-migrations/INDEX.md).
3. **Diagnosis and recovery.** The author deferred [adding a shared procedure](../../../../../situations/discussion/diagnosis-and-recovery/INDEX.md). Each methodology defines the response within its scope under SERA. Apply AOD for recording and preservation and DTV for testing and verification.
4. **Improvements to existing methodologies.** [DTV-SOFTWARE](../../../../../../canon/dev-methodology/development-testing-and-verification/TECHNIQUE-DTV-SOFTWARE.md#同じ契約を複数の実装で確かめる) illustrates how to test a shared contract across implementations. [AOD](../../../../../../canon/dev-methodology/ai-oriented-documentation/AOD.md#外部が保守する文書を利用する) distinguishes who maintains imported documents and who manages their use. [AOD-NAVIGATION](../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NAVIGATION.md#内容と案内を一緒に更新する) covers references in the body when documents or sections move. [GVC](../../../../../../canon/dev-methodology/git-version-control/GVC.md) brings recording changes, branching, sharing and integration together under Git. All projects must adopt GVC and its techniques for naming, committing and pushing changes.
5. **First pack selection.** Start from the activities a recipient AI should be able to perform. Identify the instructions and dependencies each activity requires, then check that the [pack alone](./PACK-BOUNDARY.md) supports it.

## Agreed sequence for completing the review

1. Decide whether an existing project needs a separate DIM technique to introduce managed procedures and environments in stages.
2. Defer safeguards for destructive operations within [work targets and authority](../../../../../situations/discussion/work-targets-and-authority/SITUATION.md).
3. Conclude the review of concrete procedures from the earlier distribution.
4. Start considering the scope of the first pack. The author confirms the selection.

## Review outcome

The comparison with the [previous distribution](./PACK-BOUNDARY.md) is complete for the first pack discussion. The 42 distributed files and 38 evaluation scenarios provided material for comparison. The scenarios have yet to run against a new pack.

The [existing project example](../../../../../../canon/dev-methodology/development-infrastructure-management/DIM.md#既存プロジェクトに段階的に導入する例) illustrates incremental adoption within DIM. DIM-PROCEDURE preserves the public operation, DIM-ENVIRONMENT and DIM-DOCKER change its execution environment, and DTV checks the behavior. The staged rollout adds no separate responsibility requiring a technique. A change to the public contract raises the separate question of how long to support an earlier entry point. That question and safeguards for destructive operations remain in their respective Situations.

The next decision is [which activities the first pack should support](./FIRST-PACK.md).

## How the author approaches PDI

When reviewing PDI, look for places where a programmer might misinterpret SERA, overlook a necessary guarantee or need a specific procedure. The author wants programmers to draw on their own expertise, including methods absent from PDI. A worked example can show how to meet a guarantee while leaving the choice of implementation open. [PDI application](../../../../../../canon/dev-methodology/programming-design-and-implementation/PDI.md#技法の適用)

The author developed a personal view of responsibility and boundaries through programming with objects, then generalized that view into SERA for development across domains. PDI brings SERA back to programming. The author questions how readily the original concept of an object extends to the scale of a function or smaller and to an entire program.

In PDI discussions and texts, name the specific idea under consideration. Avoid the umbrella term for programming with objects because people use it for conflicting claims. The author values encapsulation and sees important insights in individual SOLID principles. State the interpretation, whose responsibility it concerns and where it applies. Use SERA to judge whether and how to apply it. For example, when discussing encapsulation, explain what callers can rely on and what the implementation can decide internally.

Classes, interfaces, functions, structs and modules are language mechanisms whose actual properties can inform the choice of a grouping from the outset. A programmer can define a responsibility and implement it in the same act.

## Performance in PDI

The author wants to prevent avoidable slowdowns, especially in foundations such as coordinate management and pathfinding. Keeping these operations lightweight for future expansion can be a present goal even when the scale and numerical targets are open. The need for a particular optimization is a separate decision under SERA’s AON principle. [PDI-PERFORMANCE](../../../../../../canon/dev-methodology/programming-design-and-implementation/TECHNIQUE-PDI-PERFORMANCE.md) illustrates the trade-off between scanning coordinates repeatedly and building a set once per search.

## Starting point for items 1 and 2

The earlier [design](https://github.com/Daiki-Yoshida/dev-artifacts/tree/8b466a69f87033a86b602120892d9740f8528ffb/artifacts/design) and [implementation](https://github.com/Daiki-Yoshida/dev-artifacts/tree/8b466a69f87033a86b602120892d9740f8528ffb/artifacts/implementation) guidance and the 38 scenario definitions provide cases to examine. The review compared these with the six methodologies at `b89df24`. The scenarios were not rerun.

In the [provider scenario](https://github.com/Daiki-Yoshida/dev-artifacts/blob/8b466a69f87033a86b602120892d9740f8528ffb/tests/scenarios/provider-compatibility-gate/PROMPT.md), adding a required `health()` to an existing interface leaves callers of `send()` unchanged but breaks existing implementations. Compare publishing that interface for the first time with changing it after others rely on it. Use SERA to assess which responsibilities belong together. [DTV-REGRESSION](../../../../../../canon/dev-methodology/development-testing-and-verification/TECHNIQUE-DTV-REGRESSION.md) already covers checking the guarantees to preserve.
