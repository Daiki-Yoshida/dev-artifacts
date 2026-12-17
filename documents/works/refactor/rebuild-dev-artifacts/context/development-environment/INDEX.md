# Development environment research

- updated_at: 2026-12-18-03-11-58

- [Responsibilities in project development](./RESPONSIBILITIES.md) — How A–D map to PSM, DIM and SV, why DIM covers the need behind E and when to revisit SERA.
- [Execution environment teardown trial](./TEARDOWN.md) — A two-environment test of the proposed DIM-DOCKER technique, including leftover workers, isolation, restart and retry.
- [Workspace structure and repository ownership](./REPOSITORY-OWNERSHIP.md) — The design cases behind PSM-ROOT, including why nesting independent checkouts can help an AI work across components and why one project consolidated repositories.
- [Workspace layout and management root findings](./WORKSPACE-LAYOUT.md) — Observed test, tool and scratch paths, the directory layout draft, and the evidence behind the management root's checkout and documentation ownership rules.
- [Development environment aims and practices](./EXECUTION-ENVIRONMENT.md) — Reproduction on another host, coexistence and resource naming on a shared host, and questions on mounts, instructions and commands.
- [Development environment operations](./ENVIRONMENT-OPERATIONS.md) — Agreed startup and teardown capabilities, six proposals including diagnostics and updates, and the open question of how to divide responsibilities.
- [Docker boundaries in three recent projects](./DOCKER-BOUNDARIES.md) — Reassessment of host execution, editor inputs and effects on shared resources under SERA.
- [Docker development across projects](./DOCKER-PRACTICES.md) — Startup, host dependencies, mounts and data lifetimes in seven projects, with proposals for DIM-DOCKER.
- [Practices in the earlier distribution](./EARLIER-PRACTICES.md) — Repository ownership, runtime and command contracts, setup, diagnostics and recovery. Includes historical evaluations and the boundary with current Work guidance.
