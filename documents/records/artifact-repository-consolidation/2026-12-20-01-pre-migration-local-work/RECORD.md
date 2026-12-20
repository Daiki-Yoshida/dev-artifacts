# Local work before consolidation

- updated_at: 2026-12-20-09-38-52

## Source and scope

Intake on 2026-12-20 from the local checkouts under DevArtifacts `tmp/`. The three original documents under `files/` retain their paths relative to that directory. They were ignored in their source repositories. The review filename and the five commits date to 2026-07-10. The two design notes have no confirmed authoring date. All three copies match the source bytes, including the original spacing. No protected values required substitution. Editor settings, agent state and tool caches were outside the intake.

[Issue #5](https://github.com/Daiki-Yoshida/dev-artifacts/issues/5) identified these notes and commits. [Consolidation](https://github.com/Daiki-Yoshida/dev-artifacts/commit/eeb2363) incorporated the tracked artifact modules. [PR #9](https://github.com/Daiki-Yoshida/dev-artifacts/pull/9) subsequently selected glossary and directory guidance. The intake preserves the original proposals independently of their adoption.

## Restore the local documentation history

The [incremental Git bundle](./documentation-strategy.bundle) carries the five commits from `517c909` through `3b582831fea0a03b67378210c0c9c2eced835168`. Its prerequisite is `2b6530a0314df3d1dbc5948d7881adee88f4753a` in [documentation-strategy](https://github.com/Daiki-Yoshida/documentation-strategy). The bundle's source ref is `refs/heads/main`.

From the DevArtifacts root, use a fresh temporary directory. Fetch the prerequisite from the original upstream and restore the local commits to a separate branch.

```sh
mkdir -p ./tmp
scratch=$(mktemp -d "$PWD/tmp/restore-XXXXXXXX")
bundle="$PWD/documents/records/artifact-repository-consolidation/2026-12-20-01-pre-migration-local-work/documentation-strategy.bundle"
git init --bare "$scratch"
git -C "$scratch" fetch --no-tags https://github.com/Daiki-Yoshida/documentation-strategy.git refs/heads/main:refs/heads/upstream
git -C "$scratch" bundle verify "$bundle"
git -C "$scratch" fetch --no-tags "$bundle" refs/heads/main:refs/heads/recovered
git -C "$scratch" log --reverse --oneline 2b6530a0314df3d1dbc5948d7881adee88f4753a..recovered
```

At intake, restoration from upstream and the bundle reproduced all five commit IDs and every changed file at each revision. Git object verification passed.
