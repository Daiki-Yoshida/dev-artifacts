# TECHNIQUE-ARA-SECRETS

- updated_at: 2026-12-20-07-22-50

Exclude project-root `./.secrets/` and its descendants from all AI and helper access, including listing, traversal, monitoring, search, writes and execution. Never read `.env` family files such as `.env.local` or `.env.production` anywhere. Only shared templates confirmed from project guidance beforehand, outside protected storage, may be read or edited. Use dummy values there.

Never obtain real passwords, tokens or private or encryption keys regardless of name or location. Use [authorized operations](../project-structure-management/TECHNIQUE-PSM-SECRETS.md) whose implementing program alone receives the required values. Check outputs without exposing inputs.

Check selected and already staged changes, messages, all history to be pushed, logs, attachments, Issues, reviews and packages with safe listings or value-suppressing checks. Keep secrets out of Git even in private repositories. Stop affected publication or recording on suspicion and notify the user safely.

On accidental access to forbidden material or receipt of a real secret, stop further acquisition and spread. Promptly disclose the type, route, known reach and uncertainty to the user. Never retrieve it again for the report, repeat, use or forward it.
