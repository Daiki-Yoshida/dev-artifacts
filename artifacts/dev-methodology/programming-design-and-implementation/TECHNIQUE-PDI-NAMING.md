# TECHNIQUE-PDI-NAMING

- updated_at: 2026-12-20-07-29-50

Determine what the containing module, namespace or folder means and which responsibility the member has there. Membership helps define the context of the grouping. Read the full name at the point of use.

- Name modules, classes and types by the concept a consumer can use, e.g. `TilePosition` and `ScreenPosition`.
- Name operations for the result or effect, e.g. `preview_equipped_stats` versus `equip`.
- Name values by role. Include units, time, basis or adjustment state where the surrounding type and scope leave room for confusion.

If a name cannot account for the actual responsibility, reassess both name and grouping. See [structure](./TECHNIQUE-PDI-STRUCTURE.md).
