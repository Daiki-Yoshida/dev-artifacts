# PSM and execution responsibilities

- updated_at: 2026-12-18-03-13-01

```yaml
importance: 4
```

PSM covers ownership, placement, revision relationships and protection of local secrets. The [DIM proposal](../../../../canon/dev-methodology/development-infrastructure-management/DIM.md) covers runtime behavior and public operations. Check whether the handoff preserves permitted access when a program uses a shared mount or a protected input.

Work manages a unit of work and delegates document handling to AOD. Test whether the same division works for a shared mount. Who determines placement, who permits access and who configures the running container? Check what each can change independently.

[SCB D4.4](../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d4-4) (`2026-12-16-03-37-38`) gives a test case. What happens to the other responsibilities when a provider changes its internals while honoring its contract? [discussion/methodology-abstraction](../methodology-abstraction/INDEX.md) examines the relationship between a contract and its implementation. [discussion/execution-environment](../execution-environment/INDEX.md) tracks the Docker behavior to preserve and verify under any arrangement.

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md) — [Design context](../../../works/refactor/rebuild-dev-artifacts/context/philosophy/METHODOLOGY-BOUNDARIES.md) (`2026-12-16-19-21-17`) summarizes the reasoning and open questions from this Work.

[Original discussion, messages 1–18](../../../records/dev-methodology-common-rules/2026-12-16-01-relative-abstraction/DIALOGUE.md) · [PSM](../../../../canon/dev-methodology/project-structure-management/PSM.md) (`2026-12-16-19-20-01`) · [DIM-DOCKER](../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-DOCKER.md) (`2026-12-18-03-08-43`) · [SCB D5.4](../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d5-4) (`2026-12-16-03-37-38`)
