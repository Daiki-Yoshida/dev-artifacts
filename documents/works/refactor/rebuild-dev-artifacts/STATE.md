# Rebuild status

- updated_at: 2026-12-18-14-06-22

## Current position

Work [`refactor/rebuild-dev-artifacts`](INDEX.md) is in progress. The [methodology index](../../../../canon/dev-methodology/INDEX.md) lists Work, AOD, PSM and the provisional DIM and SV designs. ROOT and LAYOUT remain drafts. The branch’s `artifacts/` tree still holds only `.gitkeep`. [Work Issue #229](https://github.com/Daiki-Yoshida/dev-artifacts/issues/229)

The [canon](../../../../canon/INDEX.md) lives at the project root. The [record collection](../../../records/INDEX.md) groups source material for the canon and the project by thread. [Self-application](../../../SELF-APPLICATION.md#canon-records-and-distribution)

## Current discussion

Resume with the [current grouping](context/development-environment/RESPONSIBILITIES.md). PSM maintains ownership, placement and revision relationships. DIM brings together the environment, the operations available to developers and their automation. SV addresses the evidence needed to assess software behavior.

[DIM-CENTER](../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-CENTER.md) and DIM-DOCKER share the [current adoption scope of DIM-ENVIRONMENT](../../../../canon/dev-methodology/development-infrastructure-management/DIM.md#採用条件と採用依存). The first version requires DIM-PROCEDURE and DIM-MAKE wherever Make can be used. The author deferred [CI guidance](../../../situations/discussion/continuous-integration/INDEX.md). Check which verification practices belong in SV and which concern providing the operation in DIM.

The [DIM-DOCKER procedure](context/development-environment/EXECUTION-ENVIRONMENT.md) was adopted after checking consistency with DIM-ENVIRONMENT and DIM-CENTER, document references and the Compose configuration example. The [single-host teardown trial](context/development-environment/TEARDOWN.md) verified isolation, data retention and retry.

[All projects adopt PSM](../../../../canon/dev-methodology/project-structure-management/PSM.md#採用条件と採用依存). Git is the sole shared dependency. Techniques that require GitHub declare it individually. The first version of [DIM-DOCKER](../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md) specifies Docker. Adopt it when the project requires an additional project-specific dependency or a persistent change to the host, even if the dependency is already installed. The response to Docker being unavailable is deferred.

DevArtifacts uses [AOD-ENTRY](../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-ENTRY.md) in the root README and AGENTS.md to introduce the project and direct people and agents to their respective documentation indexes.

The [AOD-SITUATION technique](../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md) is in use here. [Project Situations](../../../situations/INDEX.md) lets readers compare current questions and requests and select relevant entries.

- [Discussion labels](../../../situations/INDEX.md#discussion) cover distribution, DIM, SV and the deferred Work announcement question.
- [Request labels](../../../situations/INDEX.md#request) cover the intended treatment of delegation in a future methodology on AI reasoning.
- [Rebuild context](context/INDEX.md) holds the design rationale and evidence behind these topics.

## Open distribution decision

The [first distribution scope](../../../situations/discussion/first-pack-scope/INDEX.md) is deferred until the author can assess gaps in the methodologies against the intended activities. Record the selection in the Work contract and identify the dependencies the pack must carry. [Pack boundary](context/distribution/PACK-BOUNDARY.md) · [Adoption and application](context/self-application/ADOPTION.md)

Pack preparation and the check from a recipient project's perspective are pending. When a pack is available, record the revision supplied and what an AI could do with that pack alone.
