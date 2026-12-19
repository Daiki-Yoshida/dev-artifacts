# Methodology review for the first pack

- updated_at: 2026-12-20-00-49-39

The author chose **Programming Design and Implementation (PDI)**, English directory name `programming-design-and-implementation`. PDI covers the act of programming, including product code, tests and development scripts. Design and implementation have distinct responsibilities within one methodology. The placement of change and compatibility management and the [first pack selection](../../../../../situations/discussion/first-pack-scope/SITUATION.md) remain open.

## Review order

1. **Programming design and implementation (PDI).** The author wants to follow SERA when programming. Extract only concrete techniques and procedures from the earlier `documents-artifacts`. Evaluate each against SERA and the responsibilities already covered by PDI.
2. **Change and compatibility management.** The author deferred the question of a separate methodology. Identify who relies on a contract, which guarantees must survive a change and how participants and stored data can migrate. Consider how much of this work applies across domains.
3. **Diagnosis and recovery.** Compare faults in software, data and documents with DIM's recovery of interrupted environment operations. Identify any responsibility common to those cases.
4. **Improvements to existing methodologies.** Review candidates such as reusable contract tests in DTV, incremental migration in DIM and handling externally maintained documents in AOD.
5. **First pack selection.** Start from the activities a recipient AI should be able to perform. Identify the instructions and dependencies each activity requires, then check that the [pack alone](./PACK-BOUNDARY.md) supports it.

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
