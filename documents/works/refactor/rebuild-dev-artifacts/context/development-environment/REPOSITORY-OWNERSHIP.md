# Project and repository ownership and placement

- updated_at: 2026-12-07-05-40-30

The author selected this topic as methodology B and wants to discuss it first. B is a working label. The formal name, definition and procedures are open.

## Starting point for discussion

Proposed responsibility: when organizing a project, establish which repository maintains each part of the project and its Git history, and how a contributor can find the checkout that owns a change from the project entry point.

Consider a game with project-wide instructions and two components, the game itself and a physics engine. The earlier guidance let one repository own the whole project. With independent repositories, the management root owned shared coordination, and each component owned its source and history. A physics checkout could sit under the project root while changes to the engine were committed in the physics repository. These examples let the author test the proposed responsibility before choosing names or standard paths. [Earlier workspace model](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/project/WORKSPACE.md) · [Single- and multi-repository cases](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/documents/knowledge/subjects/workspace-structure/S001_PROJECT_AND_REPOSITORY_MODEL.md)

The current Work methodology uses Project Root and a repository selector to choose a checkout for a particular Work. Consult its current text when deciding which project-wide ownership and placement rules B should supply. [Work workspace](../../../../../knowledge/canon/dev-methodology/work/WORKSPACE.md)
