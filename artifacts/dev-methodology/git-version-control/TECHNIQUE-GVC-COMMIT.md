# TECHNIQUE-GVC-COMMIT

- updated_at: 2026-12-20-07-23-44

Group what should be understood, handed over or reverted together. Include the test for a guarantee with the implementation where appropriate.

1. Confirm repository and branch. Account for existing staged, unstaged and untracked changes. Select only the intended portions, e.g. `git add -p -- <path>`. Preserve unrelated work.
2. For an index commit check the entire `git diff --cached` against the intended change and message. Use [secret-safe inspection](../ai-reasoning-and-action/TECHNIQUE-ARA-SECRETS.md).
3. Write `<type>: <subject>` with a single space after the colon. Use the English type vocabulary shared with branches, e.g. `feature`, `fix`, `docs`. Use one project-wide language for subjects and bodies across repositories. Keep identifiers exact. Identify what changed, add reasons, assumptions, impacts and relevant Work references when needed.
4. Check the resulting commit and message, e.g. `git show HEAD` within allowed inspection scope. Account for any difference from the tested tree.
