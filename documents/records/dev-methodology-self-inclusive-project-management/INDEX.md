# Self-Inclusive Project Management

- updated_at: 2026-12-18-14-08-30

This thread follows how DevArtifacts defines what a project manages about itself, including its workspace, environment and operations.

- [SIPM adoption and the Docker environment](./2026-12-16-01-docker-environment/INDEX.md) — How SIPM came to depend on Git, when Docker applies, how projects coexist on a host and why the operator chooses when to start or remove the environment.
- [Project structure and the runtime experiment](./2026-12-18-01-project-structure-and-runtime/INDEX.md) — The move from SIPM to PSM, the Docker teardown trial and the provisional EEM design.
- [Project structure, development infrastructure and software verification](./2026-12-18-02-structure-infrastructure-and-verification/INDEX.md) — The A–D hypotheses, the possible role of E, and the choice to bring environment and operations together in DIM while distinguishing PSM and SV.
- [Environment management and its Docker implementation](./2026-12-18-03-environment-and-docker/INDEX.md) — The choice to place common environment procedures in DIM-ENVIRONMENT and keep Docker-specific steps in its child technique.
- [Development center and environment operations](./2026-12-18-04-center-and-environment-operations/INDEX.md) — How DIM-CENTER handles delegation, why inspection belongs in DIM-ENVIRONMENT, and how the Docker procedure was adopted and the isolation discussion closed.
- [Public procedures, Make and the CI decision](./2026-12-18-05-public-procedures-and-make/INDEX.md) — How DIM-PROCEDURE and DIM-MAKE define and expose operations, when callers must use them and why the author deferred CI guidance.
