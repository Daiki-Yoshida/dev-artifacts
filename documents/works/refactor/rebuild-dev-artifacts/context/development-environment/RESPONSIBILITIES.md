# Responsibilities in project development

- updated_at: 2026-12-18-23-11-56

## Author’s direction

Start from the need each responsibility serves. The author wants both independent contracts and a practical way to use related techniques together. The same developer may need a single operation, several guidelines easy to find together, or one place to change behavior. Each can justify a different grouping.

## Current grouping in the canon

- **A → [PSM](../../../../../../canon/dev-methodology/project-structure-management/PSM.md).** The project maintains the product and the definitions of its own structure, infrastructure and operating rules. PSM identifies owners, paths, protected inputs and compatible revisions.
- **B + C → [DIM](../../../../../../canon/dev-methodology/development-infrastructure-management/DIM.md).** A developer can select a target and perform an operation without reconstructing its environment. Startup, use and teardown must select the same target. The environment and command techniques can each have a concrete child, Docker and Make respectively. CI automates a provided operation.
- **D → [DTV](../../../../../../canon/dev-methodology/development-testing-and-verification/DTV.md).** The author chose one methodology for testing and verification across domains. Tests can reveal unfamiliar behavior, and verification can use existing observations. For DevArtifacts, invocation records can show whether an AI followed the distributed instructions. For a game, saved items can show whether a data conversion preserved inventory. DIM provides the operations used in these checks.

The author supported this balance. DIM takes responsibility for making the selected environment and operations work together, including the path from checkout to a usable check. This addresses the practical need behind E. A separate methodology coordinating all four would need a further responsibility of its own. DIM remains a working name. The existing Docker adoption rule stands. The author settled [DTV adoption](../../../../../../canon/dev-methodology/development-testing-and-verification/DTV.md#採用条件と採用依存). The scope of the first distribution remains open.

## Working hypotheses

| Ref | What a subject wants to achieve | Example |
| --- | --- | --- |
| A | Maintain the product and the means of developing it as one project. Identify what the project owns, where to change it and which revisions work together. | Coordinate independent repositories, shared configuration and local inputs. |
| B | Establish, use and restore the conditions for an activity. Control effects on the host and concurrent activities. | Recreate an environment on another host, retain editor support and withdraw only the selected environment on demand. |
| C | Offer an operation whose target, conditions, effects and result a caller can understand and rely on. | A person, an agent and CI can use the same verification entry point without assembling its internal steps. |
| D | Determine whether the intended outcome holds and what evidence supports that judgment. | A successful test of new saves leaves compatibility with old saves unverified. |

A and B can concern the same resource. A project can maintain a definition while a third party runs the shared service used in B. Docker can implement several contracts. CI, README, agent instructions and secret handling are cases to examine across these boundaries.

## Cases to test

- **Scope.** A script using only existing host tools could occupy a shared port or leave a process running. Check whether the current adoption condition for Docker covers all the effects B should govern.
- **Correspondence.** In a [parallel Work evaluation](./EARLIER-PRACTICES.md), startup and stop used different settings. Isolation passed and teardown failed review. Compare the [teardown trial](./TEARDOWN.md) and [environment operations decisions](./ENVIRONMENT-OPERATIONS.md). Ask who keeps the intended target, actual resources and observed result aligned.
- **Practical grouping.** For both a Docker user and a developer setting up the whole project, identify which steps need a single contract and which need to be found together. Apply [SCB D5.4](../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d5-4) and [D5.5](../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d5-5) at each level.

## Threshold for changing SERA

The author requires both applicability to development in general, including work outside programming, and a reason to state the principle in the philosophy. Even folder structures are domain-specific. The current assessment finds sufficient guidance in [EIC on management](../../../../../../canon/dev-philosophy/eic/PHILOSOPHY.md#環境と管理責務), [EIC on actions](../../../../../../canon/dev-philosophy/eic/PHILOSOPHY.md#operations-and-effects) and [AJF on parts and the whole](../../../../../../canon/dev-philosophy/ajf/PHILOSOPHY.md#部分の履行と全体の充足). Revisit this judgment if a case reveals a gap. [Relative abstraction in methodologies](../philosophy/METHODOLOGY-BOUNDARIES.md)
