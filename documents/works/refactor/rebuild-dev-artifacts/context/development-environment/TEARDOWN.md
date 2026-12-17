# Execution environment teardown trial

- updated_at: 2026-12-18-03-11-58

[DIM-ENVIRONMENT](../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-ENVIRONMENT.md) defines the outcome of withdrawing one environment. The [DIM-DOCKER example](../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md#一括展開撤収の実装例) shows how to include containers created outside Compose.

## Reproduce the trial

Run `bash tests/execution-environment/teardown.sh` from the project root. The [test](../../../../../../tests/execution-environment/teardown.sh) uses a local Docker socket, Compose and a cached `alpine:3.20` image. It creates two isolated Compose projects whose names share a prefix. Each has an application container, a dedicated network, a named volume with a distinct marker and two workers created separately with `docker run`. One worker runs and the other has exited. The test assigns the full environment name as the value of the `dev-artifacts.dim.worker` label.

## Observations on 2026-12-18

Docker Engine 29.9.3 and Compose v5.7.0 on one host.

| Operation | Observed result |
| --- | --- |
| Apply Compose down to the first project | Both of its workers remained, one running and one stopped. |
| Stop the application, remove workers by exact label value and take down the same Compose project | Zero target containers and zero dedicated networks remained. The second project kept its application ID, worker states and data. |
| Bring the first project back up | The marker persisted across teardown and restart. |
| Retry after removing the main service first | The same withdrawal operation removed both remaining workers. |

The test discarded its volumes during fixture cleanup, after checking retention. The workers simulate an external tool. The trial covers resource selection and retention on one host. Integration with a real generator, host-to-host reproduction and editor integration remain open.

## Design consequence

A project can replace the tool that creates workers while retaining its promise to withdraw one environment. Require the project to identify and account for those workers even if the main service is gone. An exact label match is one implementation. The [two earlier examples](./EXECUTION-ENVIRONMENT.md#starting-and-taking-down-an-environment-on-demand) also explain why a required management CLI may need to stay available until a dependent service has stopped.
