# TECHNIQUE-DIM-DOCKER

- updated_at: 2026-12-20-07-28-03

Use Docker when direct development, execution or verification requires a project-specific runtime, package, service or persistent host change. Already having Python 3.12 or PostgreSQL installed leaves that requirement intact. Editing Markdown or using only standard commands without lasting changes does not itself trigger it. For unavailable dependencies apply [adoption rules](../METHODOLOGY.md).

## Build and store

Keep project-specific initialization, builds, runtime, checks and scheduled helpers with their schedules in managed containers. Track image definitions and compatible versions. Resolve paths from the selected checkout. Keep host user settings and default runtime untouched.

Choose storage by consumers and lifetime. Use disposable container state for transient internals, project-managed named volumes for retained data and bind mounts under Project Root for files needed on both sides. Check actual writes, permissions and install hooks. For editor completion, install in the container and expose `./node_modules/` in the checkout while retaining tool settings and caches inside Docker. Check updated definitions reach the editor.

## Identify and operate

Prefix containers, volumes and networks with the recognizable project name. Include role and parallel scope as needed. Use the same working tree, Compose files, project name and configuration across operations. A distinct Compose name alone still permits collisions through host paths or ports. Give concurrent writes distinct destinations, prefer internal networks and publish nonconflicting ports only where needed.

For example, a project operation can use `docker compose -p maple-game-save-test -f compose.yaml ps -a`. Compare selected services, image IDs, mounts, networks and ports with effective configuration using secret-safe inspection. Preserve a previously active DB after temporary verification. If a rebuild fails, inspect running state before retrying the affected service.

## Verify on-demand withdrawal

Through the project operation stop helpers and schedules, remove scoped dynamic and stopped containers as well as Compose services and dedicated networks. Account for resources created outside Compose. Verify `docker ps -a` contains zero containers for that environment, even stopped ones. Preserve images, reusable caches, named data volumes and other environments. Verify retained data on recreation and redeployment. Test cold startup separately with no prior cache. Apply [retention and disposal](./TECHNIQUE-DIM-ENVIRONMENT.md#disposal) for any separate deletion.
