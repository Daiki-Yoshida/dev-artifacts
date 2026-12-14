# Project commands and CI

- updated_at: 2026-12-14-21-22-19

```yaml
importance: 4
```

The author proposed using project-provided commands to run operations and keeping their implementations in scripts. The scope of Make, how local checks and CI share an operation, and how to approve a new command remain open.

SIPM-SECRETS already separates permission to request signing from permission to read the key. The general command procedure needs to preserve this distinction when a program uses protected values.

The execution environment under discussion in [discussion/sipm-execution-environment](../sipm-execution-environment/INDEX.md) affects the behavior of shared commands. If a check runs in a container, how should the command behave on a host where Docker is unavailable?

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md) — The rebuild collected examples of shared local and CI checks and operations spanning repositories.

[Project-provided operations](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EXECUTION-ENVIRONMENT.md#project-provided-operations-under-discussion) (`2026-12-09-03-30-01`) · [Signing example](../../../../canon/dev-methodology/self-inclusive-project-management/TECHNIQUE-SIPM-SECRETS.md#署名を依頼する場合の例) (`2026-12-13-20-21-02`) · [Operational examples](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EXECUTION-ENVIRONMENT.md#evidence-from-the-earlier-distribution) (`2026-12-09-03-30-01`)
