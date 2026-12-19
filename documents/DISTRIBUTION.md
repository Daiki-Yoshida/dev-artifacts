# Distribution

- updated_at: 2026-12-20-08-54-22

## Install or update in a recipient project

The [installer](../install.sh) replaces the entire managed `documents/artifacts/` directory. Keep project instructions, local notes and edits outside it. Preserve any local changes before updating. The recipient controls its Git commits and publication.

1. Choose a trusted copy of this installer. Use a local checkout or download the script from a reviewed revision containing this version of the installer. In the recipient project root, prepare a regular `documents/` directory. Use a POSIX shell, standard Unix utilities and Git with partial clone support.
2. Run one command below in that root. Replace the script path with the path to the reviewed copy. The script always reads the pack from GitHub. Its own checkout and the selected pack revision are independent.
3. Check the source commit and `artifacts/` tree ID in the success message. Record them with the recipient's update. Inspect the changes and direct the recipient AI to `documents/artifacts/INDEX.md`. Apply adoption conditions in that project and select guidance for the current action.

```sh
sh /path/to/dev-artifacts/install.sh
sh /path/to/dev-artifacts/install.sh --ref refactor/rebuild-dev-artifacts
sh /path/to/dev-artifacts/install.sh --ref "$commit"
```

The first command follows `main`. The second follows the published development branch. For the third, set `commit` to the full 40-character lowercase commit ID to reproduce a revision. A tag can be selected as `refs/tags/<tag>`. Use `--help` to inspect usage. Unpublished worktree changes are available only to local tests.

After committing the installed files unchanged in the recipient, compare `git rev-parse HEAD:documents/artifacts` with the printed tree ID to verify the recorded contents.

## Obtaining a published installer

To download only the installer, set `installer_commit` to a reviewed full commit ID containing this installer. Run the following in the recipient project. Use the downloaded script path in the commands above.

```sh
mkdir -p ./tmp
curl -fsSL "https://raw.githubusercontent.com/Daiki-Yoshida/dev-artifacts/${installer_commit:?}/install.sh" \
  -o ./tmp/dev-artifacts-install.sh
sh ./tmp/dev-artifacts-install.sh --help
```

## What changes during installation

The installer requests Git metadata without file bodies, resolves a single revision and checks out only its `artifacts/` tree in a temporary repository. The installed directory contains only the pack's files. The current format uses regular Markdown files, a root index and entrances for SERA and the methodologies. The installer checks reachability through index labels and relative Markdown file links. It checks the previous format by its section indexes and prevents replacing a SERA pack with that format.

A failed fetch or validation leaves the installed pack in place. If `documents/.dev-artifacts-install/` already exists, check for an active installation. After an interruption, inspect the current pack and any preserved `previous/` copy before recovering or clearing the staging area.

## Test delivery in DevArtifacts

Run `make distribution-test` from the DevArtifacts root with Make, Bash and Git. The test uses a local Git server via the file protocol and a disposable recipient under `./tmp/`. It checks the current working pack byte for byte, ref selection, updates, rejected inputs and preservation of the recipient's files and Git index. For a delivery check against GitHub, use the published commit in a separate recipient and record the result. Evaluating how an AI applies the guidance is a separate check.

## Maintain the pack in DevArtifacts

1. Use the [Japanese canon](../canon/INDEX.md) and [self-application rules](./SELF-APPLICATION.md) for all editing decisions. Preserve the responsibility, rationale, adoption status, prerequisites, exceptions and actions a recipient needs. Apply AOD-NOTATION and AOD-COMPOSITION.
2. Keep the SERA entry and four texts aligned with the philosophy. Match methodology paths to the source and maintain links within the pack. Keep coordination requirements with their actions. Update labels, references, timestamps and translations of the project documentation together.
3. Check the changed decisions against the canon. Test the exact version to be released. Supply a recipient project with the pack alone as DevArtifacts guidance. Record the revision, scenario, instructions reached, actual outcome and limits. For example, check that a reader preserves the number of items in a saved game even when loading already succeeds.
