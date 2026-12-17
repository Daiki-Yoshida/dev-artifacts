# DIM environment scope and isolation

- updated_at: 2026-12-18-06-23-35

```yaml
importance: 4
```

The author currently limits [DIM-ENVIRONMENT adoption](../../../../canon/dev-methodology/development-infrastructure-management/DIM.md#採用条件と採用依存) to projects meeting the [Docker adoption condition](../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md#採用条件と採用依存). Direct development, execution or verification would require a project-specific dependency or a persistent change to the host. Other execution platforms remain deferred.

## Established responsibilities

[DIM-ENVIRONMENT](../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-ENVIRONMENT.md) covers reproduction, isolation, resource retention and on-demand startup and teardown. [DIM-CENTER](../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-CENTER.md) establishes where the project manages development and how delegated operations return results. DIM-DOCKER implements the environment procedures with Docker. [Discussion of the Docker implementation](../../../records/dev-methodology-self-inclusive-project-management/2026-12-18-03-environment-and-docker/DIALOGUE.md)

## Open questions about isolation and operations

- **Shared resources.** PSM defines ownership and [permitted access to secrets](../../../../canon/dev-methodology/project-structure-management/TECHNIQUE-PSM-SECRETS.md). DIM configures processes and mounts. Which checks establish that the actual readers, writers and destinations still match those permissions after a change, including paths reached through links? [SCB D4.4](../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d4-4)
- **Operations and resource retention.** The [six proposals](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/ENVIRONMENT-OPERATIONS.md#six-proposals-awaiting-a-decision) cover diagnosis, updates, recovery, preserving prior state, external resources and cleanup. Which actions should be required, especially for releasing temporary resources and retaining outputs? [Work resource ownership](../../../../canon/dev-methodology/work/RESOURCES.md)

[discussion/project-commands](../project-commands/INDEX.md) covers who may request or add an operation. [Dependency permissions](../../../../canon/dev-methodology/METHODOLOGY.md#方法論と技法の採用条件採用依存) govern installing its dependencies.

## Evidence from the rebuild

In [`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md), the [teardown trial](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/TEARDOWN.md#observations-on-2026-12-18) on one host left two simulated workers after Compose shutdown alone. Selecting the target by its exact Docker label value removed both running and stopped workers, preserved the parallel environment and allowed the saved data to be read after restart. A [separate mount trial](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EXECUTION-ENVIRONMENT.md#host-dependencies-and-data-placement) showed that host outputs survived removal of the containers and volumes.

Reproduction on a second host, native editor integration and teardown with a real worker generator remain unverified.

[Original scope discussion, messages 8–13](../../../records/dev-methodology-self-inclusive-project-management/2026-12-18-02-structure-infrastructure-and-verification/DIALOGUE.md)
