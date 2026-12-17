# Practical guidance and relative abstraction in methodologies

- updated_at: 2026-12-18-03-43-07

## Why this matters to DevArtifacts

The author wants other people and AI agents to reproduce concrete practices developed through real projects, including Docker, Make, CI and testing on Linux and WSL. Capturing these practices is a primary purpose of DevArtifacts. SERA makes the reasons and priorities explicit so that another developer can judge a new case and recognize a misapplication. The philosophy governs decisions. The practices retain their practical detail.

## Correction to carry forward

Earlier drafts offered general advice that left the reader unable to act. We overcorrected by treating every methodology and technique as if it had to specify a concrete technology. The author identified this as an error in how we applied SERA.

[SCB D0.5](../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d0-5) locates methodology relative to philosophy. [D1.3](../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d1-3) allows another grouping between any two levels and different meanings at the same level. The subject, purpose and responsibility determine the boundary. A methodology can give concrete effect to a philosophical principle while defining an abstraction that another methodology or technique uses. The names “philosophy”, “methodology” and “technique” do not set a fixed depth of abstraction.

Consider the operator’s ability to withdraw a whole development environment on demand. This contract makes independence from the host concrete and leaves room for different implementations. The [current Docker practice](../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md#開発環境を任意のタイミングで一括展開撤収できるようにする) gives a checkable outcome. Even stopped or dynamically created containers belonging to the target disappear from `docker ps -a`, while persistent data and other environments remain available. A useful abstraction tells its consumer what it can rely on. The implementing practice supplies enough detail to achieve that result.

## How to resume the design discussion

Start from each responsibility and the grouping a subject identifies for it. Then examine how a concrete implementation fulfills those contracts. Work defines how to manage one undertaking and delegates document handling to AOD. In the PSM case, placement, execution and secret handling can each give a different meaning to the same `compose.yaml`. Sharing a file alone cannot decide which responsibilities belong together.

[SCB D4.4](../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d4-4) records the author’s decision. When a change by a provider fulfilling its contract impairs or could impair the dependent party’s performance, there are grounds to reconsider the definitions, contracts, boundaries and dependencies. Whether redefining boundaries can resolve every interaction remains unproven. Distinguish expected mutual effects from dependence on internal details. Where the same implementation must serve multiple uses, consider the common contract in [SCB D4.3](../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d4-3) and [EIC on independence and interference](../../../../../../canon/dev-philosophy/eic/PHILOSOPHY.md#独立と相互干渉). Whether an interface can express that contract is a hypothesis to test.

[SCB D5.4](../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d5-4) guides the decision to separate or combine responsibilities. Compare the [six proposed environment practices](../development-environment/ENVIRONMENT-OPERATIONS.md) against the contracts their users need. The author chose Project Structure Management (PSM) to cover what the project manages, where changes belong and how to locate compatible revisions. The [current grouping](../development-environment/RESPONSIBILITIES.md) brings environment operations and public commands together under DIM.

The [common rules](../../../../../../canon/dev-methodology/METHODOLOGY.md#方法論技法間の関係) make adoption conditions and dependencies flow from parent to child through containment. Implementation connects a contract to a procedure. Dependency identifies the provider needed to fulfill it. DIM-DOCKER implements its parent's contract. WORK-CONTEXT inherits its parent's dependency on AOD and uses AOD procedures for preservation.

[Dependencies and techniques](../../../../../records/dev-methodology-common-rules/2026-12-18-01-dependencies-and-techniques/INDEX.md) · [Scope and practical detail](../../../../../records/dev-methodology-common-rules/2026-12-18-02-scope-and-concreteness/INDEX.md)

[Environment discussion](../../../../../records/dev-methodology-self-inclusive-project-management/2026-12-16-01-docker-environment/DIALOGUE.md) · [Discussion of methodology boundaries](../../../../../records/dev-methodology-common-rules/2026-12-16-01-relative-abstraction/DIALOGUE.md) (messages 10–20).
