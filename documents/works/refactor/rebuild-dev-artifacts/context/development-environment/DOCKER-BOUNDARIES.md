# Docker boundaries in three recent projects

- updated_at: 2026-12-15-15-12-21

The 2026-12-15 reassessment uses only the default branches of three projects created in the preceding two months with Docker configurations. Dates below identify the last changes to the corresponding configuration files in JST. This was a static review. Runtime behavior remains unverified.

## What crosses each boundary

- **plaru_root_local (Compose, November 18).** The checkout keeps `node_modules` visible to VSCode Remote WSL completion, ESLint and TS Server. Metro normally shares a named cache volume. A namespace selects an isolated bind under `tmp/metro-cache/`. The local AWS startup script also invokes host `python3` for template processing. [documents/project/environment.md L111–140](https://github.com/Daiki-Yoshida/plaru_root_local/blob/9059aa0ceb53309f3da549c94aa235f66497aa71/documents/project/environment.md#L111-L140) · [scripts/docker/dev-up.sh L14–42](https://github.com/Daiki-Yoshida/plaru_root_local/blob/9059aa0ceb53309f3da549c94aa235f66497aa71/scripts/docker/dev-up.sh#L14-L42) · [scripts/docker/local-aws-all-up.sh L92–103](https://github.com/Daiki-Yoshida/plaru_root_local/blob/9059aa0ceb53309f3da549c94aa235f66497aa71/scripts/docker/local-aws-all-up.sh#L92-L103)
- **kotoba-rogue (base configuration, October 21, GUI, October 28).** Work and repository identify the persistent runtime. `DIR` selects the checkout. The GUI operation adds display mounts through an extra Compose file and separates the image tags of default and Work checkouts. [dev.sh L73–100](https://github.com/Daiki-Yoshida/kotoba-rogue/blob/f58a837099e61a5a3ab6409b9964a7918fa4b153/dev.sh#L73-L100) · [scripts/gui-run.sh L45–67](https://github.com/Daiki-Yoshida/kotoba-rogue/blob/f58a837099e61a5a3ab6409b9964a7918fa4b153/scripts/gui-run.sh#L45-L67) · [docker/gui/compose.gui.yml L16–21](https://github.com/Daiki-Yoshida/kotoba-rogue/blob/f58a837099e61a5a3ab6409b9964a7918fa4b153/docker/gui/compose.gui.yml#L16-L21)
- **comfy-ui (Compose, November 3).** The image supplies Python and ROCm, and verification runs inside the container. The Windows model collection is mounted read-only. Annotator storage and the project’s `data/` have separate writable mounts. [README.md L4–6](https://github.com/Daiki-Yoshida/comfy-ui/blob/8248a5423b3a5f29ac7b65aee32747d518c28363/README.md#L4-L6) · [compose.yaml L25–43](https://github.com/Daiki-Yoshida/comfy-ui/blob/8248a5423b3a5f29ac7b65aee32747d518c28363/compose.yaml#L25-L43) · [verify.sh L4–7](https://github.com/Daiki-Yoshida/comfy-ui/blob/8248a5423b3a5f29ac7b65aee32747d518c28363/verify.sh#L4-L7)

## Proposal for SIPM-ENVIRONMENT

Use [SCB on division of responsibilities](../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d5-4) and [EIC on contamination relative to a boundary](../../../../../../canon/dev-philosophy/eic/PHILOSOPHY.md#境界に相対する汚染) to distinguish who performs an operation from the resources it reads and writes.

Run project-specific tools in Docker, including setup and diagnostics. Identify the files and output paths a host tool needs and share them. Check mount scope, permissions, consumers and retention for each operation. For example, a checkout can hold dependencies needed for WSL editor completion. Investigate moving the template processing currently delegated to host Python into the development container.
