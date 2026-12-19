# TECHNIQUE-PDI-COMPATIBILITY

- updated_at: 2026-12-20-07-29-50

Where updates occur independently or data outlives code, define the boundaries that must work across versions. Include deployed binaries and stored inputs.

1. Trace callers and implementers or subclasses, senders and receivers, writers and readers. A required `health()` can break providers even if all `send()` callers still work.
2. Identify supported combinations before, during and after transition, including duration, outcomes, effects and failure guarantees. Establish who may change or end previous commitments.
3. Choose adapters, separate capabilities, coexisting entries or conversion. Order cutovers to preserve the required combinations. For saves distinguish retaining the old format from preserving the player's progress through conversion. Address interruption and failure under the agreed retention guarantee.
4. Verify retained guarantees and the new outcome separately on required combinations. Retire earlier entries or converters only when dependence and obligations allow. See [regression](../development-testing-and-verification/TECHNIQUE-DTV-REGRESSION.md).
