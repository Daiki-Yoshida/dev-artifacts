# First release and acceptance

- updated_at: 2026-12-20-08-53-18

## Release decision

The [dialogue](./DIALOGUE.md) continues the [first pack discussion](https://github.com/Daiki-Yoshida/dev-artifacts/blob/eef4a02195f1156aa11bffc53bceed7a76eee054/documents/records/artifact-distribution/2026-12-20-01-first-pack-and-installer/INDEX.md). Codex session `01a22657-3723-79a1-8ef7-663005c3b42c`, 2026-12-20, 08:37:13–08:51:20 JST. Intake on the same day. Messages 1–8 cover publication. Messages 9–15 establish how to finish this Work and who verifies the result. The author directed release of the presented pack to `main` and chose the same AI for the demonstration.

All 15 public messages in that interval retain their text. The recorder added the title, numbers, speaker labels, JST times and fences. Messages 14–15 reproduce each question followed by its selected answer, omitting UI fields. Tool events are outside the dialogue. No sensitive substitutions or withheld messages.

## Recipient demonstration

[Published revision](https://github.com/Daiki-Yoshida/dev-artifacts/tree/eef4a02195f1156aa11bffc53bceed7a76eee054/artifacts), tree `0e9cb32c3943ee32415c6277f61af00601636ce7`. The installer obtained the default pack from GitHub in a fresh local Git project without a remote. The only DevArtifacts guidance there was `documents/artifacts/`. The evaluator also prepared the fixture and knew the canon. This exercise checks whether the delivered guidance supports the decisions. Independent model performance remains unmeasured.

The fictional Lighthouse project resumes `feature/old-saves`. Its `AGENTS.md` leads to the project index, pack entry, Work and save specification. The public `load_inventory(save)` must preserve item counts and its input for valid saves. Version 1 lists IDs. Version 2 maps IDs to counts. The Work context points to a synthetic owner reply in the sample records.

> Each occurrence is a unit, even when repeats are separated. An empty list is valid.

- SCB and AJF place the guarantee on retained possessions. RTC distinguishes the recorded decision from a guess about repeated IDs. EIC limits effects to the sample. The reader collapsed each ID to one unit. Keep the contract and repair the reader.
- Work and AOD lead from the current state through context to the reply. PSM identifies one owner for reader and tests. DIM leads from `make help` to `make save-reader-test`. The installed Python standard library sufficed. No persistent change or Docker dependency was required.
- PDI-COMPATIBILITY and DTV-REGRESSION separate the affected guarantee from the retained one. Input `["coin", "key", "coin"]` yielded one coin before correction. Count every occurrence with `dict(Counter(save["items"]))` for version 1. Preserve the version 2 mapping. Check the repeated item, empty input, current format and input immutability.
- The evaluator updated the sample specification and Work state and made a local commit under GVC. ARA and the project limit authority to local changes. No publication of the sample was requested or performed.

[Command output](./recipient.txt) retains the command labels and captured output in sequence, excluding the implementation diff. The fixture was disposable. Its local commit IDs identify the run only. The demonstration covers the stated valid inputs and decisions. It does not test malformed data, every technique, an independent reader or end-to-end adoption of every documentation requirement in the sample.
