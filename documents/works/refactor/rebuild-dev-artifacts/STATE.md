# Rebuild status

- updated_at: 2026-12-20-07-34-03

## Current position

Work [`refactor/rebuild-dev-artifacts`](INDEX.md) is in progress. The [methodology index](../../../../canon/dev-methodology/INDEX.md) lists Work, AOD, PSM, DIM (working name), DTV, ARA, PDI and GVC. ROOT and LAYOUT remain drafts. The [first pack](../../../../artifacts/INDEX.md) is ready for review. [Work Issue #229](https://github.com/Daiki-Yoshida/dev-artifacts/issues/229)

The [canon](../../../../canon/INDEX.md) lives at the project root. The [record collection](../../../records/INDEX.md) groups source material for the canon and the project by thread. [Self-application](../../../SELF-APPLICATION.md#canon-records-and-distribution)

## Current discussion

The [review of earlier practices](context/distribution/METHODOLOGY-REVIEW.md#review-outcome) is complete. Use the Japanese canon throughout [pack preparation and review](context/distribution/FIRST-PACK.md). A recipient gets only `artifacts/` and uses local context to apply adoption conditions and choose what to read.

## Git version control

[Git Version Control (GVC)](../../../../canon/dev-methodology/git-version-control/GVC.md) manages the state and evolution of development targets with Git as a fixed dependency. [GVC-NAMING](../../../../canon/dev-methodology/git-version-control/TECHNIQUE-GVC-NAMING.md) covers branch and tag names. [GVC-COMMIT](../../../../canon/dev-methodology/git-version-control/TECHNIQUE-GVC-COMMIT.md) covers how to group changes and record the reasons for them. [GVC-PUSH](../../../../canon/dev-methodology/git-version-control/TECHNIQUE-GVC-PUSH.md) covers destinations, history, effects and verification of the remote update. L3 applies to every push by an AI. All projects must adopt GVC and all its techniques. Branch names, tag names and prefixes use English. Branches and commit subjects use the same term for the same kind of change. Each project chooses one language for commit subjects and bodies.

## PDI progress

[PDI](../../../../canon/dev-methodology/programming-design-and-implementation/PDI.md) now covers design and implementation in every project that involves programming. It has no common adoption dependencies. The [ten PDI techniques](../../../../canon/dev-methodology/programming-design-and-implementation/INDEX.md) share those adoption rules. The author adopted [PDI-PERFORMANCE](../../../../canon/dev-methodology/programming-design-and-implementation/TECHNIQUE-PDI-PERFORMANCE.md) to prevent performance problems and preserve capacity for future growth. Each project designs asynchronous and concurrent operations according to its implementation needs, applying SERA and the existing PDI techniques. The [PDI design context](context/distribution/METHODOLOGY-REVIEW.md) explains how to interpret individual design principles.

The author adopted [PDI-COMPATIBILITY](../../../../canon/dev-methodology/programming-design-and-implementation/TECHNIQUE-PDI-COMPATIBILITY.md) as a separate technique. It covers designing for mixed versions, tracing the impact of changes on callers, implementations and stored data, and maintaining, migrating or retiring earlier contracts.

## Existing methodologies and their application

The author adopted the name [AI Reasoning and Action (ARA)](../../../../canon/dev-methodology/ai-reasoning-and-action/ARA.md). The canon sets out autonomous judgment grounded in SERA and distinguishes mandatory rules from optional guidance. [ARA-SECRETS](../../../../canon/dev-methodology/ai-reasoning-and-action/TECHNIQUE-ARA-SECRETS.md) covers how AI avoids reading secrets and reports accidental access to the user. The three [ARA-COORDINATION](../../../../canon/dev-methodology/ai-reasoning-and-action/TECHNIQUE-ARA-COORDINATION.md) levels apply to the actions each methodology specifies. The canon now covers [five ongoing responsibilities and direct reporting](context/ai-reasoning/SCOPE.md). [ARA-AUTONOMY](../../../../canon/dev-methodology/ai-reasoning-and-action/TECHNIQUE-ARA-AUTONOMY.md) defines four levels of discretion. A2 is the default. Where A4 covers an action and its effects, L3 still requires advance notice and a result report. The AI can proceed without renewed approval.

Under the [current division of responsibilities](context/development-environment/RESPONSIBILITIES.md), PSM maintains ownership, placement and revision relationships. DIM brings together the environment, the operations available to developers and their automation. The author chose [Development Testing and Verification (DTV)](../../../../canon/dev-methodology/development-testing-and-verification/INDEX.md). It covers testing and verification across development domains.

[DIM-CENTER](../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-CENTER.md) and DIM-DOCKER share the [current adoption scope of DIM-ENVIRONMENT](../../../../canon/dev-methodology/development-infrastructure-management/DIM.md#採用条件と採用依存). The first version requires DIM-PROCEDURE and DIM-MAKE wherever Make can be used. The author deferred [CI guidance](../../../situations/discussion/continuous-integration/INDEX.md).

DTV has three cross-domain techniques for test design and maintenance ([DTV-TEST](../../../../canon/dev-methodology/development-testing-and-verification/TECHNIQUE-DTV-TEST.md)), reproducible conditions ([DTV-FIXTURE](../../../../canon/dev-methodology/development-testing-and-verification/TECHNIQUE-DTV-FIXTURE.md)) and checks after changes ([DTV-REGRESSION](../../../../canon/dev-methodology/development-testing-and-verification/TECHNIQUE-DTV-REGRESSION.md)). [DTV-SOFTWARE](../../../../canon/dev-methodology/development-testing-and-verification/TECHNIQUE-DTV-SOFTWARE.md) draws on them as each operation requires, covering test code, data isolation, automated regression tests and static checks. The verifier uses SERA and the contract to [choose a method and assess whether the evidence suffices](../../../../canon/dev-methodology/development-testing-and-verification/DTV.md#検証方法と根拠の判断), following applicable techniques within their scope.

The person or agent doing the work decides when and how much to test and verify [within the development cycle](../../../../canon/dev-methodology/development-testing-and-verification/DTV.md#開発サイクルにテストと検証を組み込む). The author made [DTV and its three cross-domain techniques mandatory for all projects](../../../../canon/dev-methodology/development-testing-and-verification/DTV.md#採用条件と採用依存). Projects that develop or maintain software must also adopt DTV-SOFTWARE. DTV has no common dependencies and the techniques add none at adoption.

The [DIM-DOCKER procedure](context/development-environment/EXECUTION-ENVIRONMENT.md) was adopted after checking consistency with DIM-ENVIRONMENT and DIM-CENTER, document references and the Compose configuration example. The [single-host teardown trial](context/development-environment/TEARDOWN.md) verified isolation, data retention and retry.

[All projects adopt PSM](../../../../canon/dev-methodology/project-structure-management/PSM.md#採用条件と採用依存). Git is the sole shared dependency. Techniques that require GitHub declare it individually. The first version of [DIM-DOCKER](../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md) specifies Docker. Adopt it when the project requires an additional project-specific dependency or a persistent change to the host, even if the dependency is already installed. The response to Docker being unavailable is deferred.

DevArtifacts uses [AOD-ENTRY](../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-ENTRY.md) in the root README and AGENTS.md to introduce the project and direct people and agents to their respective documentation indexes.

The [AOD-SITUATION technique](../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md) is in use here. [Project Situations](../../../situations/INDEX.md) lets readers compare current discussion topics and select relevant entries.

- [Discussion labels](../../../situations/INDEX.md#discussion) cover distribution, [Work targets and authority](../../../situations/discussion/work-targets-and-authority/INDEX.md), [extensibility, ease of change and maintainability in PDI](../../../situations/discussion/pdi-design-for-change/INDEX.md), CI in DIM, Work announcements, [change and migration procedures by methodology](../../../situations/discussion/methodology-specific-migrations/INDEX.md) and [Diagnosis and recovery after a failure](../../../situations/discussion/diagnosis-and-recovery/INDEX.md).
- [Rebuild context](context/INDEX.md) holds the design rationale and evidence behind these topics.

## Open distribution decision

The [first distribution scope](../../../situations/discussion/first-pack-scope/INDEX.md) awaits author confirmation. The draft covers SERA and all eight methodologies. [Pack boundary](context/distribution/PACK-BOUNDARY.md) · [Adoption and application](context/self-application/ADOPTION.md)

Index traversal, internal links, technique inventory, ARA level declarations and the Make help example passed structural checks. Review meaning and exceptions against the canon and record a recipient check with the exact revision supplied.
