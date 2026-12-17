# Rebuild status

- updated_at: 2026-12-18-04-13-02

## Current position

Work [`refactor/rebuild-dev-artifacts`](INDEX.md) is in progress. The [methodology index](../../../../canon/dev-methodology/INDEX.md) lists Work, AOD, PSM and the provisional DIM and SV designs. ROOT and LAYOUT remain drafts. The branch’s `artifacts/` tree still holds only `.gitkeep`. [Work Issue #229](https://github.com/Daiki-Yoshida/dev-artifacts/issues/229)

The [canon](../../../../canon/INDEX.md) lives at the project root. The [record collection](../../../records/INDEX.md) groups source material for the canon and the project by thread. [Self-application](../../../SELF-APPLICATION.md#canon-records-and-distribution)

## Current discussion

Resume with the [current grouping](context/development-environment/RESPONSIBILITIES.md). PSM maintains ownership, placement and revision relationships. DIM brings together the environment, the operations available to developers and their automation. SV addresses the evidence needed to assess software behavior.

Review the provisional names and the adoption conditions for DIM beyond Docker, including Make and CI. Check which verification practices belong in SV and which concern providing the operation in DIM.

The [teardown trial](context/development-environment/TEARDOWN.md) verified isolation, data retention and retry on one host. Reproduction on another host and native editor integration remain open.

[All projects adopt PSM](../../../../canon/dev-methodology/project-structure-management/PSM.md#採用条件と採用依存). Git is the sole shared dependency. Techniques that require GitHub declare it individually. The first version of [DIM-DOCKER](../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md) specifies Docker. Adopt it when the project requires an additional project-specific dependency or a persistent change to the host, even if the dependency is already installed. Use Docker examples to check which need each step serves in actual development. The response to Docker being unavailable is deferred. Project commands and CI remain under discussion.

DevArtifacts is trying [AOD-ENTRY](../../../situations/discussion/project-instructions/INDEX.md) with a README and an AGENTS.md that introduce the project and point people and agents to the respective documentation indexes. The technique is a proposal.

The [AOD-SITUATION technique](../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md) is in use here. [Project Situations](../../../situations/INDEX.md) lets readers compare current questions and requests and select relevant entries.

- [Discussion labels](../../../situations/INDEX.md#discussion) cover distribution, DIM, SV, project instructions and the deferred Work announcement question.
- [Request labels](../../../situations/INDEX.md#request) cover the intended treatment of delegation in a future methodology on AI reasoning.
- [Rebuild context](context/INDEX.md) holds the design rationale and evidence behind these topics.

## Open distribution decision

The [first distribution scope](../../../situations/discussion/first-pack-scope/INDEX.md) is deferred until the author can assess gaps in the methodologies against the intended activities. Record the selection in the Work contract and identify the dependencies the pack must carry. [Pack boundary](context/distribution/PACK-BOUNDARY.md) · [Adoption and application](context/self-application/ADOPTION.md)

Pack preparation and the check from a recipient project's perspective are pending. When a pack is available, record the revision supplied and what an AI could do with that pack alone.
