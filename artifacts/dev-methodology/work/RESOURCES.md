# Work runtime resources

- updated_at: 2026-12-20-07-26-48

Identify owner, purpose, lifetime and actual resolved target before startup, verification, stopping or removal. Use the same identifiers throughout and check the effective configuration against the selected checkout. Follow [DIM](../development-infrastructure-management/INDEX.md).

- Project resources such as reusable images remain with the project.
- Work resources such as an isolated database, ports and comparison logs last across runs. Release them at closure or report the target, purpose and receiving owner.
- Run outputs belong to one execution within a Work. Normally release them with the run. Capture needed evidence in Work records before cleanup.

Reconcile actual allocations with planned ones. Use published operations and release only your allocations on shared services.
