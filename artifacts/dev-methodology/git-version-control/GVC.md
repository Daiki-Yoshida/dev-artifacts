# Git Version Control

- updated_at: 2026-12-20-07-23-44

Identify a revision by repository and commit. Record which base and target define a change. Distinguish working tree, index, committed tree, shared history and integrated state. Branch names can move.

For each repository identified by [PSM](../project-structure-management/INDEX.md), know where changes belong, what depends on them and how to retrieve the required combination. A single [Work](../work/INDEX.md) can use several branches. Verify that reviewers can obtain the intended revision from the stated destination. Check the integrated result against the expected change, test assets and [required guarantees](../development-testing-and-verification/INDEX.md). Compare the state actually tested with the one delivered.

Use identical English type names across branches and commit subjects for the same kind of change. A branch describes the whole change. A commit describes its own unit. On `feature/load-v1-saves`, code might use `feature:` and a separate documentation change `docs:`. Keep additions consistent.
