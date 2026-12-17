# Development environment operations under discussion

- updated_at: 2026-12-18-05-44-21

## Current scope

[DIM-ENVIRONMENT](../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-ENVIRONMENT.md) covers reproducing the environment for a revision, coexistence on one host and everyday development tools. [On-demand startup and teardown](./EXECUTION-ENVIRONMENT.md#starting-and-taking-down-an-environment-on-demand) are agreed capabilities. The operator chooses when to use them.

The discussion used `Setup` for initial provisioning, `Up` for bringing the environment up and `Down` for taking it down while preserving reusable resources. Provisioning procedures are partly drafted. These labels describe effects. Command names and the choice of Make remain open.

## Six proposals awaiting a decision

| Candidate | Proposed behavior |
| --- | --- |
| Inspect and diagnose | `Status` shows actual services, versions, ports and mounts. `Diagnose` identifies failures and differences from the selected revision’s definition. [foodcome-fomac status script](https://github.com/Daiki-Yoshida/foodcome-fomac/blob/f7c74eb434eb2939009a72bec65c51b76f2b9404/scripts/status.sh#L5-L56) |
| Apply changes | `Update` brings an existing environment into line with a changed image, dependency or service definition. |
| Recover | `Recover` retries interrupted provisioning or rebuilds the affected component while preserving persistent data. |
| Preserve prior state | A temporary operation leaves a pre-existing service running and releases resources it started for its own use. [Worker startup in money-mira](./DOCKER-PRACTICES.md#execution-and-retained-files) |
| Access external resources | Connect the devices, displays or shared datasets needed for an operation. Check the effect on the owner when an input is missing or writable. [GUI and shared models](./DOCKER-BOUNDARIES.md#what-crosses-each-boundary) |
| Release unused resources | `Clean` targets unused images, caches, volumes or logs belonging to the selected environment. Deletion requires a separate decision from routine teardown. |

## Open design question

For each practice, separate the effect required of [DIM-ENVIRONMENT](../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-ENVIRONMENT.md), its Docker implementation and the operation offered to callers. Check whether the same target can be used throughout.
