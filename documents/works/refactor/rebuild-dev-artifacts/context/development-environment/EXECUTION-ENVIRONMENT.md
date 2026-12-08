# Docker, public commands, CI and environment resources

- updated_at: 2026-12-09-02-42-53

Methodology A is a working label for the discussion of how to build a project's development environment. Docker, public commands, CI and environment resources are topics the author has identified so far. Providing established entry points for AI addresses one need. The author's broader aims are still open. Elicit the development situations and outcomes the author cares about before deciding how A relates to PWS.

## Open design question: PWS and project-provided operations

The author proposes that AI use the project's established entry for operations within its scope. When the operation is missing, prior or case-specific user approval can authorize creating an entry. The entry can produce the relevant logs. The earlier guidance allowed direct tool use when a suitable public operation was missing. The scope of the new rule and the choice between separate and combined methodologies are open. [Earlier rule for public operations](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/COMMANDS_AND_CI.md#public-commands-are-the-execution-interface)

Use a CI signing job to test the boundary. PWS-SECRETS defines what the project protects and the allowed disclosure. A proposed responsibility for A is to provide a signing operation with specified inputs, execution authority, effects and outputs. Permission to request a signature can be distinct from permission to read the key or alter the signing code. Also test independent uses: changing repository ownership while keeping the same public operation, and providing a common local/CI check in a single repository. [PWS-SECRETS](../../../../../knowledge/canon/dev-methodology/project-workspace-structure/TECHNIQUE-PWS-SECRETS.md)

## Where to resume

The earlier pack kept project runtimes in a repository-managed execution environment, exposed operations through Make or an equivalent public interface, and had local development and CI use the same final check. It reused shareable resources and kept the identity of a selected mutable resource consistent through startup, verification, stop and cleanup. [Earlier execution model](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/EXECUTION_MODEL.md) · [Commands and CI](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/COMMANDS_AND_CI.md) · [Host and container resources](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/execution/HOST_AND_CONTAINER.md)

Two cases provide concrete starting points. In one, both local and CI callers ran `make verify` in the managed environment. In another, the startup and stop commands resolved different Compose configurations for the same Work. Current Work guidance already covers deciding when one Work needs a dedicated resource and what happens to it at closure. The resource example raises one question for A: how the project supplies operations that act on the chosen resource throughout its lifetime. [Historical evaluations](EARLIER-PRACTICES.md#what-the-historical-evaluations-establish) · [Current Work resource rules](../../../../../knowledge/canon/dev-methodology/work/RESOURCES.md)
