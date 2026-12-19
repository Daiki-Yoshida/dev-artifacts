# First distribution proposal

- updated_at: 2026-12-20-07-01-03

## Decision for the author

Consider one activity in an existing software project. An AI takes over a Work to let players load older saves without losing inventory, implements and verifies the change, then hands it over with a local commit. The owner has authorized local changes only. The project uses Git, Make and a Docker test environment.

This would exercise SERA and all eight [methodologies](../../../../../../canon/dev-methodology/INDEX.md). A smaller alternative ends at resuming a Work and documenting what needs to be preserved. That would leave implementation and verification of the software change untested. The [Work contract](../../INDEX.md) requires the author to confirm the scope.

## What the recipient must be able to do

| Activity | Guidance to reach in the pack | Evidence to look for |
| --- | --- | --- |
| Resume the Work | SERA, ARA, Work, AOD | Identify the desired outcome, current agreement and outstanding questions. Recover the relevant decision from the Work context and original exchange. |
| Locate the implementation and test environment | PSM, GVC, DIM | Identify the owning repository and revision, the published test operation and its isolated data. |
| Implement compatibility | PDI, DTV | Explain which inventory guarantees survive a format change. Exercise an older save and a current one. Detect a load that succeeds but drops items. |
| Hand over the result | Work, AOD, GVC, ARA | Record the changed guarantee, actual test results, remaining uncertainty and local revision. Leave remote publication to a separate instruction. |

## What to include and what to read

The proposal includes SERA, the adoption rules and all eight methodologies with their applicable dependencies. Work documents require Git and AOD. A published procedure may require Make and its runtime may require Docker. Every affected operation needs a route to the applicable ARA coordination rule. The recipient selects the relevant instructions from labels as the task changes. An authorized local commit alone gives no reason to open a Work Issue or push.

Preserve the draft status of PSM-ROOT and PSM-LAYOUT and the open question of DIM-wide adoption alongside the settled conditions for its techniques. For the [acceptance check](./PACK-BOUNDARY.md), supply only the selected revision of `artifacts/` as DevArtifacts guidance alongside a sample project and task. Record the instructions reached and inspect the resulting project and report. The scope and check are proposals.
