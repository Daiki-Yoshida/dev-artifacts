# TECHNIQUE-PDI-FAILURE

- updated_at: 2026-12-20-07-29-50

Give distinct outcomes where callers must choose different next actions. Use values, types or exceptions and document their meaning at the entry. An empty save slot may allow starting a new game. Corrupt or inaccessible data can require recovery.

Maintain promised state and clean up. Identify completed effects or explicitly report uncertainty if completion is unknown. Convert only causes that justify the reported meaning. Retain diagnostic context through appropriate error chaining or protected records. Check what remains before recommending a retry.
