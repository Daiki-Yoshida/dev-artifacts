# Development environment aims and practices

- updated_at: 2026-12-09-03-03-37

The author is considering a single methodology for PWS and the topics provisionally called A. APWS is the working name for this option. Its formal name, scope and techniques remain open.

## What the project should manage

The author wants the project itself to be part of what it manages. This includes the product under development and the development environment in which the project lives. The project defines and maintains its own structure, how its environment is built, and the rules by which development takes place. For example, changing how the game is built or tested is a change to the game project even when the game code stays the same. Easier handoff to another person or AI is one benefit.

## Why consider one methodology?

The author observes that placing something in the workspace already reflects how the project intends to maintain and use it. For example, shared configuration examples belong with the repository that maintains the settings, while local secrets are collected in one protected location for the project. Placement expresses those two different commitments. The existing root and layout techniques and a possible `APWS-DOCKER` technique could retain distinct responsibilities within one methodology. Use the author's desired outcome for a project and its developers to assess that grouping. The proposed name and technique prefix remain provisional.

## Why the author chose Docker

The author wants the project repository on GitHub to be the source of truth for the development target, including the definition of its development environment. Project-specific dependencies belong to the Docker environment. Git tracks the files that define how to build and run it. A developer can obtain the definition for a given revision without reconstructing the setup of the machine on which it was last used.

## Other questions the author wants to settle

The author also wants to define how projects use `AGENTS.md` and similar AI instructions, what form `README.md` takes, and how Make and the implementations in `scripts/` work together. CI and the management of environment resources are further examples. These examples leave room for other needs. The file formats, the division of responsibilities, and which methodology owns each rule are open.

## Open design question: PWS and project-provided operations

The author proposes that AI use the project's established entry for operations within its scope. When the operation is missing, prior or case-specific user approval can authorize creating an entry. The entry can produce the relevant logs. The earlier guidance allowed direct tool use when a suitable public operation was missing. The scope of the new rule and the choice between separate and combined methodologies are open. [Earlier rule for public operations](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/COMMANDS_AND_CI.md#public-commands-are-the-execution-interface)

Use a CI signing job to test the boundary. PWS-SECRETS defines what the project protects and the allowed disclosure. A proposed responsibility for A is to provide a signing operation with specified inputs, execution authority, effects and outputs. Permission to request a signature can be distinct from permission to read the key or alter the signing code. Also test independent uses: changing repository ownership while keeping the same public operation, and providing a common local/CI check in a single repository. [PWS-SECRETS](../../../../../knowledge/canon/dev-methodology/project-workspace-structure/TECHNIQUE-PWS-SECRETS.md)

## Evidence from the earlier distribution

The earlier pack kept project runtimes in a repository-managed execution environment, exposed operations through Make or an equivalent public interface, and had local development and CI use the same final check. It reused shareable resources and kept the identity of a selected mutable resource consistent through startup, verification, stop and cleanup. [Earlier execution model](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/EXECUTION_MODEL.md) · [Commands and CI](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/COMMANDS_AND_CI.md) · [Host and container resources](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/HOST_AND_CONTAINER.md)

Two cases provide concrete starting points. In one, both local and CI callers ran `make verify` in the managed environment. In another, the startup and stop commands resolved different Compose configurations for the same Work. Current Work guidance already covers deciding when one Work needs a dedicated resource and what happens to it at closure. The resource example raises one question for A: how the project supplies operations that act on the chosen resource throughout its lifetime. [Historical evaluations](EARLIER-PRACTICES.md#what-the-historical-evaluations-establish) · [Current Work resource rules](../../../../../knowledge/canon/dev-methodology/work/RESOURCES.md)
