# Division of responsibilities in SIPM

- updated_at: 2026-12-16-03-37-38

```yaml
importance: 4
```

SIPM currently includes ROOT, LAYOUT, SECRETS and ENVIRONMENT. The author questioned whether ENVIRONMENT belongs within the same boundary. The options include keeping it together, separating child techniques and defining a Docker methodology that relies on contracts for execution, layout and secret handling. The choice remains open.

Work manages a unit of work and delegates document handling to AOD. Use this example to examine whether Docker can rely on a contract without dictating how each provider works. For a shared mount, identify who determines placement, who permits access and who configures the running container. Check whether those responsibilities can change independently.

[SCB D4.4](../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d4-4) (`2026-12-16-03-37-38`) gives a test case. What happens to the other responsibilities when a provider changes its internals while honoring its contract? [discussion/methodology-abstraction](../methodology-abstraction/INDEX.md) examines the relationship between a contract and its implementation. [discussion/sipm-execution-environment](../sipm-execution-environment/INDEX.md) tracks the Docker behavior to preserve and verify under any arrangement.

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md) — [Design context](../../../works/refactor/rebuild-dev-artifacts/context/philosophy/METHODOLOGY-BOUNDARIES.md) (`2026-12-16-03-37-38`) summarizes the reasoning and open questions from this Work.

[Original discussion, messages 1–18](../../../records/dev-methodology-common-rules/2026-12-16-01-relative-abstraction/DIALOGUE.md) · [SIPM](../../../../canon/dev-methodology/self-inclusive-project-management/SIPM.md) (`2026-12-15-02-30-07`) · [SIPM-ENVIRONMENT](../../../../canon/dev-methodology/self-inclusive-project-management/TECHNIQUE-SIPM-ENVIRONMENT.md) (`2026-12-16-01-04-33`) · [SCB D5.4](../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d5-4) (`2026-12-16-03-37-38`)
