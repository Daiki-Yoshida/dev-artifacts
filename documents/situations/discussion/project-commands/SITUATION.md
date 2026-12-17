# Project commands and CI

- updated_at: 2026-12-18-03-11-58

```yaml
importance: 4
```

The [DIM drafts](../../../../canon/dev-methodology/development-infrastructure-management/INDEX.md) group public commands, Make and CI with the environment they operate on. The scope of Make, which checks to automate and how to approve a new command remain open.

PSM-SECRETS already separates permission to request signing from permission to read the key. The general command procedure needs to preserve this distinction when a program uses protected values.

The execution environment under discussion in [discussion/execution-environment](../execution-environment/INDEX.md) affects the behavior of shared commands. If a check runs in a container, how should the command behave on a host where Docker is unavailable?

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md) — The rebuild collected examples of shared local and CI checks and operations spanning repositories.

[Project-provided operations](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EXECUTION-ENVIRONMENT.md#project-provided-operations-under-discussion) (`2026-12-16-19-21-17`) · [Signing example](../../../../canon/dev-methodology/project-structure-management/TECHNIQUE-PSM-SECRETS.md#署名を依頼する場合の例) (`2026-12-16-19-20-01`) · [Operational examples](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EXECUTION-ENVIRONMENT.md#evidence-from-the-earlier-distribution) (`2026-12-16-19-21-17`)
