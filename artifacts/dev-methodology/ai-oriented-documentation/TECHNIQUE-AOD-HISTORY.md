# TECHNIQUE-AOD-HISTORY

- updated_at: 2026-12-20-07-25-19

Use Git for revision history. If an uncommitted version must survive replacement or deletion, commit that version first. Keep earlier editions in Git without archive or backup directories.

Replace superseded content in place. Remove abandoned wording. Include earlier decisions when explicitly requested or materially important to understanding the present circumstances. Identify the relevant time and conditions. Preserve original evidence under [RECORDS](./TECHNIQUE-AOD-RECORDS.md).

Commit revised documents and affected indexes together. Trace revisions with `git log --follow -p -- <path>` and inspect a historical version with `git show <commit>:<path-at-that-time>` within access rules.
