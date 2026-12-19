# TECHNIQUE-PDI-PERFORMANCE

- updated_at: 2026-12-20-07-29-50

Identify which operation needs headroom and why. Keeping a foundation lightweight for future growth can be a present goal before precise targets exist. Judge each optimization against [AON](../../dev-philosophy/AJF.md).

Trace frequency, bursts and input size through computation, memory, communication and latency. Choose structure, algorithm and timing while accounting for displaced costs. State guaranteed bounds and conditions at the entry. Preserve behavioral guarantees.

For repeated pathfinding occupancy checks, compare a scan per candidate with building a set once per search. Include setup, memory and freshness costs. Estimate operation counts where sufficient. Measure under relevant conditions for claims depending on hardware or contention. Recheck after changes.
