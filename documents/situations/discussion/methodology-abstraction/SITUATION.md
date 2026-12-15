# Practical guidance and abstraction in methodology rules

- updated_at: 2026-12-16-03-37-38

```yaml
importance: 4
```

The author clarified that a methodology is concrete relative to the philosophy it applies and can itself define an abstraction for another practice. Earlier drafts left readers unable to act. We overgeneralized that problem into a requirement for every technique to specify concrete technology. How to express this distinction in `METHODOLOGY.md` remains open.

Compare two useful promises. An operator can take down the entire environment at a time of their choosing. A Docker implementation leaves no containers from that environment in `docker ps -a` and preserves reusable data. Consider how the rules can make each promise usable at its own level while retaining the concrete procedures that DevArtifacts exists to share.

The author concluded that SCB D0.5 and D1.3 already support abstraction within methodologies. [discussion/sipm-responsibilities](../sipm-responsibilities/INDEX.md) tests the distinction when organizing Docker practices.

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md) — [Design context](../../../works/refactor/rebuild-dev-artifacts/context/philosophy/METHODOLOGY-BOUNDARIES.md) (`2026-12-16-03-37-38`) summarizes the reasoning and open questions from this Work.

[Original discussion, messages 10 and 17–20](../../../records/dev-methodology-common-rules/2026-12-16-01-relative-abstraction/DIALOGUE.md) · [Common rules](../../../../canon/dev-methodology/METHODOLOGY.md) (`2026-12-13-21-22-55`) · [SCB D0.5](../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d0-5) (`2026-12-16-03-37-38`) · [SCB D1.3](../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d1-3) (`2026-12-16-03-37-38`)
