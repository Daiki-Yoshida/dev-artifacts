# TECHNIQUE-PSM-LAYOUT

- updated_at: 2026-12-20-07-23-44

Draft layout. Create locations as needed. Resolve the maintaining repository separately from Project Root.

```yaml
repository:
  config/: shared settings and defaults
  config/<filename>.example: shareable names, formats and dummy values
  tests/<target>/: repeatable tests
  tests/<target>/fixtures/: tracked fixed inputs
  tests/fixtures/: tracked shared inputs
  scripts/: reusable operations and their internal modules
project:
  ./tmp/<purpose>/: temporary files and one-off results
  ./.worktrees/: additional checkouts managed by their owning repositories
  ./.secrets/: protected local values
```

Use `tools/scripts/` if the framework claims `scripts/` for product code. Prefer project-local `./tmp/` over OS `/tmp/`. Promote reusable inputs or scripts to their owner, update references, track them and keep per-run output temporary.

Keep only items requiring root placement there, including hidden and ignored files. Inspect root entries after tool changes within access limits, redirect configurable output and verify the original location stays clear. Check tracked files before adopting exclusions. Move reusable material and update references. Set project-root `.gitignore` patterns:

```gitignore
/tmp/
/.worktrees/
/.secrets/
```

Verify an untracked result with `git check-ignore -v -- tmp/test-run/result.json`. Ignore rules leave existing tracked files tracked.
