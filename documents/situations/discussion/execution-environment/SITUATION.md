# DIM environment scope and isolation

- updated_at: 2026-12-18-05-44-21

```yaml
importance: 4
```

The author requires [DIM-DOCKER](../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md#採用条件と採用依存) when direct development, execution or verification would require project-specific dependencies or persistent host changes. The parent technique now covers reproduction, isolation and teardown. Its child specifies the Docker implementation. The adoption scope outside that Docker condition remains open for [DIM-ENVIRONMENT](../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-ENVIRONMENT.md). Even an existing shell can occupy a shared port or leave a process running. The author deferred other execution platforms.

PSM assigns ownership and [permitted access](../../../../canon/dev-methodology/project-structure-management/TECHNIQUE-PSM-SECRETS.md). DIM configures the actual mounts and processes. Check whether changing the mount or container preserves permitted readers, writers and destinations, including the host path reached through a link. [SCB D4.4](../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d4-4) applies when a change internal to one party affects the other's contract. [discussion/project-commands](../project-commands/INDEX.md) covers the caller's authority.

In [`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md) the [teardown trial](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/TEARDOWN.md) removed running and stopped workers, preserved a parallel environment and restored data after restart on one host. Reproduction on a second host and native editor integration remain unverified. In a [separate mount check](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EXECUTION-ENVIRONMENT.md), host outputs remained after removing the containers and volumes. The [six proposed operations](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/ENVIRONMENT-OPERATIONS.md) remain under review, including when to release resources and which outputs to retain.

[Scope discussion, messages 8–13](../../../records/dev-methodology-self-inclusive-project-management/2026-12-18-02-structure-infrastructure-and-verification/DIALOGUE.md) · [Work resource ownership](../../../../canon/dev-methodology/work/RESOURCES.md) · [Dependency permissions](../../../../canon/dev-methodology/METHODOLOGY.md#方法論と技法の採用条件採用依存)
