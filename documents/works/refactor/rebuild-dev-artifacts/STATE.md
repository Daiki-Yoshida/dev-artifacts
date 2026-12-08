# Rebuild status

- updated_at: 2026-12-08-18-41-44

## Current position

The rebuild is in progress on `refactor/rebuild-dev-artifacts`. When this Work was opened, the branch already contained the four SERA texts and the AOD and Work methodologies. The Work methodology includes the three-stage closure procedure. The rebuilt `artifacts/` tree contains only `.gitkeep` at the adoption baseline. [SERA](../../../knowledge/canon/dev-philosophy/INDEX.md) · [Methodologies](../../../knowledge/canon/dev-methodology/INDEX.md) · [Closure procedure](../../../knowledge/canon/dev-methodology/work/LIFECYCLE.md#成果を確かめ仕事を終える) · [Artifacts at adoption](https://github.com/Daiki-Yoshida/dev-artifacts/tree/370f377ef74e5529d7855bab615b11b776d3a0ce/artifacts)

## Current discussion

The author adopted the name Management Root Layout for the PWS technique. Its operating specification is in draft. It covers adoption, Git ownership, nested primary checkouts and resolution from the project entry point. Work uses the resulting structure to select a checkout for a particular job. The separate discussion of Docker, public commands, CI and execution resources (A) follows PWS. [Technique draft](../../../knowledge/canon/dev-methodology/project-workspace-structure/TECHNIQUE-MANAGEMENT-ROOT-LAYOUT.md) · [Design case](context/development-environment/REPOSITORY-OWNERSHIP.md#why-separate-repositories-share-a-project-entry-point) · [Resume A](context/development-environment/EXECUTION-ENVIRONMENT.md)

## Open distribution decision

Agree with the author which methodologies the first pack will cover and which recipient activities it must support. AOD and Work have canon texts and are candidates. Record the selection in the Work contract and use the selected texts to identify the dependencies the pack must carry. [Distribution boundary](context/distribution/INDEX.md) · [Decisions affecting AOD and Work selection](context/self-application/INDEX.md)

Pack preparation and the check from a recipient project's perspective are pending. When a pack is available, capture the version checked and what an AI could do from that pack alone.
