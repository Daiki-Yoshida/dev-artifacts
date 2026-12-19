# TECHNIQUE-PDI-STATE

- updated_at: 2026-12-20-07-29-50

Define what each state represents and when, valid combinations and the source of truth. For cached derivations specify consistency and invalidation. Align construction, restoration and update paths on the same invariants. Define who may change which fields and when a change becomes effective.

Check preconditions, form the complete next state and expose it when valid. Protect the interval from check to publication against conflicting updates. For example, if current health must never exceed the maximum, reducing that maximum must implement the agreed adjustment and expose a consistent pair.
