# TECHNIQUE-AOD-VERSIONING

- updated_at: 2026-12-20-07-25-19

Every managed document except original evidence carries its own last edit time, including indexes, recorder notes, Work documents and translations. Immediately after the title add a blank line and one line like:

```markdown
- updated_at: 2026-12-02-03-50-30
```

Use `YYYY-MM-DD-HH-mm-ss`, 24-hour JST (UTC+09:00). Set on creation and replace on every edit. Keep this field only at the file head. It signals possible divergence. A recent edit alone cannot establish accuracy.

When recording a decision's source, link the file and cite the timestamp observed then. Retain the citation when the source changes. Distinct edits can share a second. Preserve the actual version via [RECORDS](./TECHNIQUE-AOD-RECORDS.md) when exact wording must remain verifiable.
