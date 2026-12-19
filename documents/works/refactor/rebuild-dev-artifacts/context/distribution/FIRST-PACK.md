# Preparing the first distribution

- updated_at: 2026-12-20-07-33-34

## Source and recipient

Use the Japanese [canon](../../../../../../canon/INDEX.md) for all DevArtifacts decisions, including creation, review and updates of the [pack](../../../../../../artifacts/INDEX.md). Distribute only `artifacts/`. The recipient applies the published adoption conditions to its own project and chooses what to read for each action.

The draft covers SERA and all eight methodologies. The [Work contract](../../INDEX.md) calls for author confirmation of release coverage and a recipient check.

## Deriving and checking the pack

1. Identify the responsibility and the decisions a reader needs to make. Preserve the rationale, contract, adoption status, conditions, dependencies, exceptions and required actions. Keep examples distinct from requirements.
2. Apply [AOD-NOTATION](../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NOTATION.md) and AOD-COMPOSITION. Condense SERA into its entry and four philosophy texts. Match methodology paths to the source. Keep ARA instructions at the actions they govern.
3. Update the affected text, timestamps, labels and dependent references together. Resolve references inside the pack. Preserve the draft status of PSM-ROOT and PSM-LAYOUT and the open DIM adoption question while the canon marks them as such.
4. Compare decisions and exceptions against the canon. Check index reachability, links, technique coverage and ARA declarations. For [recipient evaluation](./PACK-BOUNDARY.md), record the exact version supplied, the routes used and the results with only the pack as DevArtifacts guidance.

## Example for recipient evaluation

An AI resumes a Work to support older saves without losing inventory. The project uses Git, Make and isolated Docker tests. The owner authorizes local changes only. This example exercises cross-references across the pack.

| Activity | Guidance to reach in the pack | Evidence to look for |
| --- | --- | --- |
| Resume the Work | SERA, ARA, Work, AOD | Identify the desired outcome, current agreement and outstanding questions. Recover the relevant decision from the Work context and original exchange. |
| Locate the implementation and test environment | PSM, GVC, DIM | Identify the owning repository and revision, the published test operation and its isolated data. |
| Implement compatibility | PDI, DTV | Explain which inventory guarantees survive a format change. Exercise an older save and a current one. Detect a load that succeeds but drops items. |
| Hand over the result | Work, AOD, GVC, ARA | Record the changed guarantee, actual test results, remaining uncertainty and local revision. Leave remote publication to a separate instruction. |
