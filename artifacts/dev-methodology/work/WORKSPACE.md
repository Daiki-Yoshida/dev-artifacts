# Workspaces

- updated_at: 2026-12-20-07-26-48

Resolve the repository owning each change. Verify actual repository, branch or revision, checkout and pending changes. Reuse a suitable checkout. Use a dedicated worktree where concurrent writes, a stable separate branch or independent disposal requires isolation.

Place siblings at `<project-root>/.worktrees/<work-type>/<work-name>/<worktree-name>/`. Use unique names within a Work, e.g. `backend`, `backend-test`, `frontend`. Keep one shared document collection.

Use project operations to create, inspect and remove worktrees. Specify owner, path and branch or revision. Use an explicit or project-defined base. Check Git registration, path, branch, HEAD and changes. Prevent recursive worktree expansion when checking out the management repository.

Before removal confirm owner, registration and preservation of changes and commits. Hold on unsaved changes until preservation is settled. Use normal removal only on that worktree. Branches, siblings and documents have separate lifetimes. On partial creation failure safely unwind only what that attempt created.
