# Rebuild status

- updated_at: 2026-12-16-03-15-34

## Current position

Work [`refactor/rebuild-dev-artifacts`](INDEX.md) is in progress. The Japanese canon contains SERA, AOD, Work and the SIPM texts under development. [SIPM](../../../../canon/dev-methodology/self-inclusive-project-management/INDEX.md) covers ROOT, LAYOUT, SECRETS and ENVIRONMENT. ROOT and LAYOUT remain drafts. The branch’s `artifacts/` tree still holds only `.gitkeep`. [Work Issue #229](https://github.com/Daiki-Yoshida/dev-artifacts/issues/229)

The [canon](../../../../canon/INDEX.md) lives at the project root. The [record collection](../../../records/INDEX.md) groups source material for the canon and the project by thread. [Self-application](../../../SELF-APPLICATION.md#canon-records-and-distribution)

## Current discussion

Resume with [methodology responsibilities and abstraction](context/philosophy/METHODOLOGY-BOUNDARIES.md). The author corrected our assumption that practical use requires every methodology to be concrete. Examine the contracts that execution, layout and secret handling can rely on in SIPM. Splitting or adding methodologies remains open.

[All projects adopt SIPM](../../../../canon/dev-methodology/self-inclusive-project-management/SIPM.md#採用条件と採用依存). Git is the sole shared dependency. Techniques that require GitHub declare it individually. The first version of [SIPM-ENVIRONMENT](../../../../canon/dev-methodology/self-inclusive-project-management/TECHNIQUE-SIPM-ENVIRONMENT.md) specifies Docker. Adopt it when the project requires an additional project-specific dependency or a persistent change to the host, even if the dependency is already installed. Use Docker examples to check which need each step serves in actual development. The response to Docker being unavailable is deferred. Project commands and CI, README and agent instructions also remain under discussion.

The [AOD-SITUATION technique](../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md) is in use here. [Project Situations](../../../situations/INDEX.md) lets readers compare current questions and requests and select relevant entries.

- [Discussion labels](../../../situations/INDEX.md#discussion) cover distribution scope, SIPM design and the deferred Work announcement question.
- [Request labels](../../../situations/INDEX.md#request) cover the intended treatment of delegation in a future methodology on AI reasoning.
- [Rebuild context](context/INDEX.md) holds the design rationale and evidence behind these topics.

## Open distribution decision

The [first distribution scope](../../../situations/discussion/first-pack-scope/INDEX.md) awaits the author’s selection. Record the selection in the Work contract and identify the dependencies the pack must carry. [Pack boundary](context/distribution/PACK-BOUNDARY.md) · [Adoption and application](context/self-application/ADOPTION.md)

Pack preparation and the check from a recipient project's perspective are pending. When a pack is available, record the revision supplied and what an AI could do with that pack alone.
