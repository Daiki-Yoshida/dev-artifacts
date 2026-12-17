# Development execution environment

- updated_at: 2026-12-18-03-13-01

```yaml
importance: 4
```

Project requirements determine when DIM-DOCKER applies. The first version specifies Docker. Review the checks for reproduction on another host and coexistence on a shared host. Check whether Docker names identify their projects and whether stopping or removing one project leaves the other unaffected. Defer handling hosts without Docker until the needs behind the Docker workflow are clear.

The common rules already cover permission to install dependencies and the use of designated alternatives. Work defines which resources belong to the project, a Work or a run. Two isolated Compose projects on one host confirmed that host outputs survive container and volume removal. Review the proposed treatment of temporary outputs and retained results. Reproduction on another host and integration with a native editor remain unverified.

The [teardown trial](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/TEARDOWN.md) removed workers outside Compose while preserving the other environment and the data needed for restart. Check how DIM should handle host effects even when a script needs only existing tools.

Review [six proposed environment practices](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/ENVIRONMENT-OPERATIONS.md) against actual operations. [discussion/psm-responsibilities](../psm-responsibilities/INDEX.md) tracks which methodology or technique should own each practice.

[discussion/project-commands](../project-commands/INDEX.md) covers how local checks and CI might share an operation. Which operations they share affects which tools and resources both environments need to provide.

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md) — The rebuild collected examples of environment constraints and resource lifetimes.

[Why the author chose Docker](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EXECUTION-ENVIRONMENT.md#why-the-author-chose-docker) (`2026-12-16-19-21-17`) · [Conditions and dependencies](../../../../canon/dev-methodology/METHODOLOGY.md#方法論と技法の採用条件採用依存) (`2026-12-16-19-20-01`) · [Work resource ownership](../../../../canon/dev-methodology/work/RESOURCES.md) (`2026-12-13-21-15-19`) · [DIM-DOCKER](../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md#dockerを使った開発手順仕様案) (`2026-12-18-03-08-43`)
