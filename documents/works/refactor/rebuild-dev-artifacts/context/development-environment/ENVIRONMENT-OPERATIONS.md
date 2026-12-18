# Development environment operations

- updated_at: 2026-12-18-07-23-21

[DIM-ENVIRONMENT](../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-ENVIRONMENT.md) defines the required environment state. [DIM-DOCKER](../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md) shows how to achieve it with Docker. The operator chooses when to use [on-demand startup and teardown](./EXECUTION-ENVIRONMENT.md#starting-and-taking-down-an-environment-on-demand). A running environment can span sessions, so a returning operator needs to identify the actual target.

## Six operating decisions

| Scope | Decision and rationale |
| --- | --- |
| Inspection | Environment management includes checking the running services and actual connections without changing the environment. Choose how to investigate a failure according to the problem. [foodcome-fomac status script](https://github.com/Daiki-Yoshida/foodcome-fomac/blob/f7c74eb434eb2939009a72bec65c51b76f2b9404/scripts/status.sh#L5-L56) |
| Updates | Use the existing procedure to apply the selected revision’s definition and check the version actually running. |
| Recovery | After interrupted setup, updates or teardown, identify completed steps and remaining resources. Preserve data while retrying the affected part. |
| Temporary use | Use the initial state to determine what stays running, what returns to a stopped state and what the run releases. [Worker startup in money-mira](./DOCKER-PRACTICES.md#execution-and-retained-files) |
| External resources | [DIM-CENTER](../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-CENTER.md) covers delegation to other environments. At setup and after changes affecting shared access, DIM-ENVIRONMENT checks actual users and destinations against the owner’s permissions. [GUI and shared models](./DOCKER-BOUNDARIES.md#what-crosses-each-boundary) |
| Retention and release | Preserve resources of uncertain ownership and report what remains unverified. Separate deletion of data whose retention purpose has ended from routine teardown. [Teardown trial](./TEARDOWN.md) |

## Public operations under discussion

[Commands and CI](../../../../../situations/discussion/project-commands/INDEX.md) covers which entry points to provide, who may add them and when to use Make or CI.
