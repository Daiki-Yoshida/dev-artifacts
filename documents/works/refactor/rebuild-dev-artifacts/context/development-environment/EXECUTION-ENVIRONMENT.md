# Development environment aims and practices

- updated_at: 2026-12-09-03-30-01

The author chose "自己包含型プロジェクト管理方法論" (Self-Inclusive Project Management, SIPM, `self-inclusive-project-management`) as the name for the methodology bringing together workspace structure and development environment practices.

## What the project should manage

The author wants a project to manage the development of its product and to include the project itself within that responsibility. In a game project, implementing and testing a change to the save system is part of the development being managed. The same project also defines and maintains the repository structure, environment and operations used to make and verify that change. Easier handoff to another person or AI is one benefit.

## How placement expresses management

The author observes that placing something in the workspace already reflects how the project intends to maintain and use it. For example, shared configuration examples belong with the repository that maintains the settings, while local secrets are collected in one protected location for the project. Placement expresses those two different commitments. SIPM-ROOT, SIPM-LAYOUT and SIPM-SECRETS cover ownership, file placement and protection within that management scope. Docker is a candidate for a separate technique within SIPM.

## Why the author chose Docker

The author wants the project repository on GitHub to be the source of truth for the development target, including the definition of its development environment. Project-specific dependencies belong to the Docker environment. Git tracks the files that define how to build and run it. A developer can obtain the definition for a given revision without reconstructing the setup of the machine on which it was last used.

## Other questions the author wants to settle

The author also wants to define how projects use `AGENTS.md` and similar AI instructions, what form `README.md` takes, and how Make and the implementations in `scripts/` work together. CI and the management of environment resources are further examples. These examples leave room for other needs. The file formats, the division of responsibilities, and how SIPM techniques will cover these operations are open.

## Project-provided operations under discussion

The author proposes that AI use the project's established entry for operations within its scope. When the operation is missing, prior or case-specific user approval can authorize creating an entry. The entry can produce the relevant logs. The earlier guidance allowed direct tool use when a suitable public operation was missing. The scope of this rule within SIPM remains open. [Earlier rule for public operations](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/COMMANDS_AND_CI.md#public-commands-are-the-execution-interface)

In the CI signing example, SIPM-SECRETS separates permission to request a signature from permission to read the signing key. The general protocol for providing and approving project commands remains open. Test that protocol against a common local/CI check in a single repository as well as an operation spanning several repositories. [Signing example in SIPM-SECRETS](../../../../../knowledge/canon/dev-methodology/self-inclusive-project-management/TECHNIQUE-SIPM-SECRETS.md#署名を依頼する場合の例)

## Evidence from the earlier distribution

The earlier pack kept project runtimes in a repository-managed execution environment, exposed operations through Make or an equivalent public interface, and had local development and CI use the same final check. It reused shareable resources and kept the identity of a selected mutable resource consistent through startup, verification, stop and cleanup. [Earlier execution model](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/EXECUTION_MODEL.md) · [Commands and CI](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/COMMANDS_AND_CI.md) · [Host and container resources](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/HOST_AND_CONTAINER.md)

Two cases provide concrete starting points. In one, both local and CI callers ran `make verify` in the managed environment. In another, the startup and stop commands resolved different Compose configurations for the same Work. Current Work guidance already covers deciding when one Work needs a dedicated resource and what happens to it at closure. The resource example leaves open how SIPM will supply operations for the chosen resource throughout its lifetime. [Historical evaluations](EARLIER-PRACTICES.md#what-the-historical-evaluations-establish) · [Current Work resource rules](../../../../../knowledge/canon/dev-methodology/work/RESOURCES.md)
