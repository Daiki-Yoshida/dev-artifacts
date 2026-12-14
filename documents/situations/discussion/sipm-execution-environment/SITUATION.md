# SIPM execution environment

- updated_at: 2026-12-14-06-24-07

```yaml
importance: 4
```

The author wants the definition of the development environment to travel with the product in Git. SIPM uses Docker as an example. The conditions for requiring Docker and the concrete steps for an environment where Docker is unavailable remain open.

The common rules already cover permission to install dependencies and the use of designated alternatives. Work defines which resources belong to the project, a Work or a run. SIPM still needs to specify how the chosen environment provides and releases those resources.

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md) — The rebuild collected examples of environment constraints and resource lifetimes.

[Why the author chose Docker](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EXECUTION-ENVIRONMENT.md#why-the-author-chose-docker) (`2026-12-09-03-30-01`) · [Conditions and dependencies](../../../knowledge/canon/dev-methodology/METHODOLOGY.md#方法論と技法の採用条件採用依存) (`2026-12-13-21-22-55`) · [Work resource ownership](../../../knowledge/canon/dev-methodology/work/RESOURCES.md) (`2026-12-13-21-15-19`) · [Current SIPM techniques](../../../knowledge/canon/dev-methodology/self-inclusive-project-management/INDEX.md) (`2026-12-13-18-14-25`)
