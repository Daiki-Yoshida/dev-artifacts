# Development environment aims and practices

- updated_at: 2026-12-18-14-06-22

The author chose "プロジェクト構造管理方法論" (Project Structure Management, PSM, `project-structure-management`). Its self-inclusive structure covers the product and the definitions and procedures for developing it.

## What the project should manage

The author wants a project to manage the development of its product and to include the project itself within that responsibility. In a game project, implementing and testing a change to the save system is part of the development being managed. The same project also defines and maintains the repository structure, environment and operations used to make and verify that change. Easier handoff to another person or AI is one benefit.

## How placement expresses management

The author observes that placing something in the workspace already reflects how the project intends to maintain and use it. For example, shared configuration examples belong with the repository that maintains the settings, while local secrets are collected in one protected location for the project. Placement expresses those two different commitments. PSM-ROOT, PSM-LAYOUT and PSM-SECRETS cover ownership, file placement and protection within that management scope.

## Technique name and execution platform

[DIM-ENVIRONMENT](../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-ENVIRONMENT.md) defines how to reproduce an environment, run it alongside others, withdraw it and check the results. Its children cover the center of development ([DIM-CENTER](../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-CENTER.md)) and the Docker implementation ([DIM-DOCKER](../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md)). PSM identifies the owner and revision of the definition.

The author wants to concentrate development where the project can consistently apply SERA and its methodologies. Platform capabilities and usability can each justify delegating an operation. The author cited Dunlyth’s game editor and Plaru’s use of ADB on Windows with development in WSL. The examples illustrate two ways to keep changes and results tied to the selected target. The project chooses the environments for its own activities.

## Why the author chose Docker

The author wants developers to retrieve the environment definition that corresponds to a given product revision from Git. Under the [PSM dependency rules](../../../../../../canon/dev-methodology/project-structure-management/PSM.md#採用条件と採用依存), a technique that designates a GitHub repository as the source of truth declares GitHub as its own dependency. Project-specific dependencies belong to the Docker environment. Git tracks the files that define how to build and run it. A developer can obtain the definition for a given revision without reconstructing the setup of the machine on which it was last used.

## Deriving requirements from Docker development

The author estimates that roughly 90% of development takes place in WSL. Another 9% involves Windows, with builds and most other work still in WSL and native tools such as game editors on Windows. The remaining 1% includes restricted environments where delivering an artifact built in WSL may suffice. These estimates explain the design context.

The author adopted the [Docker development procedure](../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md#dockerを使った開発手順). DIM-CENTER guides the division of operations. Operators choose independently when to start and withdraw an environment. Each project checks reproducibility, isolation, retention and complete teardown using its own resources. These outcomes can guide evaluation of other execution platforms later.

For this rebuild, the adoption review covered consistency across techniques, document references and the Compose configuration example. Reproduction on another host, Windows editor, ADB and debugger integration, and teardown of workers created by a real tool were outside this review. See the [environment operations decisions](./ENVIRONMENT-OPERATIONS.md) and [single-host teardown trial](./TEARDOWN.md) for the rationale and scope of testing.

[Scope discussion, messages 8–13](../../../../../records/dev-methodology-self-inclusive-project-management/2026-12-18-02-structure-infrastructure-and-verification/DIALOGUE.md) · [Docker implementation discussion](../../../../../records/dev-methodology-self-inclusive-project-management/2026-12-18-03-environment-and-docker/DIALOGUE.md)

## Host dependencies and data placement

The author wants a developer to clone the repository on another host and start working independently of the original developer’s memory and machine settings. The project must require no project-specific host dependencies or persistent host changes. Docker, Bash, SSH, Make and tmux are examples of common tools a project may assume are available for operations that use them. Check that the first verification, including setup and diagnostic helpers, can run without the original machine’s settings or caches.

The author gives equal weight to reproducing the environment on another host and [coexisting with other projects on the same host](../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-ENVIRONMENT.md#同じホストで複数のプロジェクトを並行して開発できるようにする). A project selects its Java version inside its container, keeps project-created host files under its root and manages scheduled jobs in containers. Making other users guess which project owns a container, volume or network in Docker listings is itself an effect on the shared host. Prefix these names with a recognizable project identifier.

The [three recent projects](./DOCKER-BOUNDARIES.md) helped separate execution from storage. The author agreed to check actual effects at the boundary, allow storage choices within it and preserve everyday development features. For example, installation scripts run in Docker while the editor can use a shared `./node_modules/` under the project root for completion and diagnostics. Check both the effects on shared host settings and the editor experience. The storage table gives examples.

We rendered the map conversion example with `docker compose config`. The volume and network names differed between `maple-game` and `maple-game-save-test`. Both outputs resolved to `./tmp/map-preview/` in the same checkout. Assigning a separate output per run produced distinct paths. We also tested the mounts at runtime.

We ran two isolated Compose projects on one host using a local Alpine image, sample data and the example’s three mounts. The input rejected writes. After we prepared the volume for the container user, that user could write a marker and generate output that the host user could edit, delete and regenerate through the container. The marker survived container replacement. Removing the first environment and its volume left the second running with its data intact. Both host outputs remained. We removed the test resources and temporary files.

## Starting and taking down an environment on demand

The operator chooses when to [bring up or take down the whole environment](../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-ENVIRONMENT.md#開発環境を任意のタイミングで一括展開撤収できるようにする). Keeping it running across sessions avoids repeated startup and teardown costs. Static review identified two implementations.

- [foodcome-fomac](https://github.com/Daiki-Yoshida/foodcome-fomac/blob/f7c74eb434eb2939009a72bec65c51b76f2b9404/scripts/local-lifecycle.sh#L38-L65) uses the CLI inside `app-dev` to stop local Supabase before removing the Compose runtime.
- [plaru_root_local](https://github.com/Daiki-Yoshida/plaru_root_local/blob/9059aa0ceb53309f3da549c94aa235f66497aa71/scripts/docker/local-aws-all-down.sh#L1-L36) includes the function containers spawned by SAM and helper processes in local AWS teardown. It retains named volumes.

## Development procedures and their implementation

The author treats procedures as part of the development environment and chose the name [DIM-PROCEDURE](../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-PROCEDURE.md). When people, agents and CI assemble steps independently, they can use the wrong version, affect production or omit logs. A common procedure helps reproduce failures under the same conditions and apply improvements to later runs.

In the [DIM-MAKE](../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-MAKE.md), the Makefile groups the entry points and calls implementations in `scripts/`. Develop the scripts as a program in its own right. One operation can involve several files, and multiple procedures can load common functions with `source`. Each public operation and each internal module has its own responsibility.

When a management root and a component expose the same contract, both use the same target-specific name. For example, `backend-unit-test` identifies the target and scope even in a log. Keep names concise while conveying the distinctions callers need to choose an operation. Each entry point must let callers inspect its operations before execution. Make uses the common name `make help` for this purpose. Directing callers to a component’s operations and offering to execute them at the root are separate commitments.

The author emphasized that people, agents and CI must know the entry points for their work and what each one undertakes. If coverage is unclear, follow the published guidance before acting. A general command runner may invoke the same test while omitting the test procedure’s database selection and logging. Choose the entry point by the contract it fulfills.

An explicit instruction can cover a single operation or be given in advance for a Work. For example, a Work may permit direct execution of a logging script to investigate its output in a test environment. The integration test itself still goes through its public entry point. The same rule applies when debugging a failed procedure or developing its implementation.

The author leaves the scope of a new procedure to the actor applying SERA. As a rule, publish it when at least two future occasions are expected. Repeating a test three times in one investigation requires using its existing entry point each time. The decision to publish the repeated investigation as a procedure depends on future use.

When a required procedure is missing, tell the user what is missing before acting. Execution and publication can happen at different times. For example, use existing entry points for a temporary run and record the missing batch procedure in a Situation. Publishing before execution or deferring and recording both are also options.

The first version follows the division of responsibilities between DIM-ENVIRONMENT and DIM-DOCKER. Projects must adopt DIM-PROCEDURE and DIM-MAKE together wherever Make can be used, including when it can be installed and used under the environment’s rules and permissions. The parent governs how to use and maintain entry points. The child specifies which environments require Make and declares the dependency on it.

## Open questions about public operations

The author deferred [CI guidance](../../../../../situations/discussion/continuous-integration/INDEX.md) because their GitHub Actions setup is incomplete and they have yet to set up another CI system. The author assigned decisions about [delegating authority to AI](../../../../../situations/request/ai-reasoning-methodology/INDEX.md) to the future methodology on AI reasoning and action. One case is whether a request to run a check also authorizes the AI to establish a missing entry point. [Earlier rule for public operations](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/COMMANDS_AND_CI.md#public-commands-are-the-execution-interface)

In the CI signing example, PSM-SECRETS separates permission to request a signature from permission to read the signing key. If the CI discussion resumes, consider how the public procedure preserves this separation for a common local/CI check in a single repository and for an operation spanning several repositories. [Signing example in PSM-SECRETS](../../../../../../canon/dev-methodology/project-structure-management/TECHNIQUE-PSM-SECRETS.md#署名を依頼する場合の例)

## Evidence from the earlier distribution

The earlier pack kept project runtimes in a repository-managed execution environment, exposed operations through Make or an equivalent public interface, and had local development and CI use the same final check. It reused shareable resources and kept the identity of a selected mutable resource consistent through startup, verification, stop and cleanup. [Earlier execution model](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/EXECUTION_MODEL.md) · [Commands and CI](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/COMMANDS_AND_CI.md) · [Host and container resources](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/HOST_AND_CONTAINER.md)

Two cases provide concrete starting points. In one, both local and CI callers ran `make verify` in the managed environment. In another, the startup and stop commands resolved different Compose configurations for the same Work. Current Work guidance already covers deciding when one Work needs a dedicated resource and what happens to it at closure. The resource example leaves open how the project will supply operations for the chosen resource throughout its lifetime. [Historical evaluations](EARLIER-PRACTICES.md#what-the-historical-evaluations-establish) · [Current Work resource rules](../../../../../../canon/dev-methodology/work/RESOURCES.md)
