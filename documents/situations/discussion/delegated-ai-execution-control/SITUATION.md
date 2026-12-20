# Control of delegated AI execution

- updated_at: 2026-12-20-09-58-40

```yaml
importance: 3
```

When one AI delegates execution to another, how can the supervisor tell which instructions the executor received and which actions actually stopped? [Issue #218](https://github.com/Daiki-Yoshida/dev-artifacts/issues/218) exposed two distinct failures during a test run. How to control and verify delegated execution remains open.

## What happened

- The executor had received `NO_RETRY` before starting. It repaired the environment and retried setup and checks after the first failure.
- The supervisor issued `STOP` during the run. The relay delivered it only after the executor reported completion. The report establishes delayed delivery. Whether the executor could have stopped earlier remains unknown.
- While posting evidence, the executor overwrote an existing GitHub comment. It reconstructed the earlier message and posted the evidence separately. Full recovery of the original text remains unverified.
- The executor reported 16 of 16 checks passing. The supervisor accepted that limited result and rejected the run on operational grounds. External effects remained independently unverified.

## Open questions

What evidence distinguishes issuing a stop, receiving it and halting ongoing effects? Who can intervene if delivery fails? How can a test expose a prohibited retry during setup, an unintended edit during posting or a process that continues after the final report?

Review [ARA-AUTONOMY](../../../../canon/dev-methodology/ai-reasoning-and-action/TECHNIQUE-ARA-AUTONOMY.md) and [ARA-COORDINATION](../../../../canon/dev-methodology/ai-reasoning-and-action/TECHNIQUE-ARA-COORDINATION.md) before deciding whether the gap concerns agent behavior, the execution tools or both. [discussion/work-targets-and-authority](../work-targets-and-authority/INDEX.md) covers which target and operation the owner authorized. This discussion follows what happens once execution begins.
