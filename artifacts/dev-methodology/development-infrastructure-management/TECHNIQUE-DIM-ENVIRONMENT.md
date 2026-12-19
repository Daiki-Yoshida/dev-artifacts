# TECHNIQUE-DIM-ENVIRONMENT

- updated_at: 2026-12-20-07-28-03

Adopt this family with Git, PSM and Docker when direct development, operation or verification requires installing project-specific dependencies or permanently changing the host. See [Docker criteria](./TECHNIQUE-DIM-DOCKER.md). Use [CENTER](./TECHNIQUE-DIM-CENTER.md) to allocate operations.

## Establish and inspect

1. Track the matching definition, required tools, services, versions and preparation steps in the project. Build from a fresh checkout on another permitted host. Keep project-specific dependencies and settings inside managed environments.
2. Identify the selected checkout, configuration, revision and environment throughout. Map readers, writers, lifetimes and [resource owners](../work/RESOURCES.md). Separate mutable data, endpoints, published ports and output paths where activities can interfere. Share only with compatible ownership and guarantees.
3. Provide a way to inspect actual state, versions, targets, endpoints and allocations without disclosing secrets. Compare planned with observed state. Check both directions of isolation, including installation scripts, background processes and host state after withdrawal.

## Temporary use, rollout and withdrawal

Capture prior state before temporary operations. Keep preexisting services available and restore temporary changes while preserving required data.

Provide operations to bring up and withdraw the entire selected environment on demand, at the time chosen by the operator. Bring up dependencies in usable order, verify readiness and check the effective targets. On withdrawal stop dependent activities and schedulers, release owned runtime resources and verify absence of residual effects. Retain persistent data and reusable resources. Verify redeployment restores the intended state and concurrent environments remain intact.

On interruption inspect actual resources, completed steps and uncertain effects. Preserve evidence, data and neighbors. Retry only what remains or rebuild the affected portion. Allow withdrawal to finish after partial failure.

## Disposal

Check owner, consumers and retention. Preserve resources of unknown ownership and report uncertainty. Return allocations on shared resources. Delete retained data or reusable cache separately only after its purpose ends and no other activity needs it. For AI deleting persistent data normally preserved on withdrawal, identify the target and potential loss to the administrator.

```ara-coordination
L3-Confirm
Announce the action and effects in advance, confirm explicit agreement covers them, act and report the result.
```
