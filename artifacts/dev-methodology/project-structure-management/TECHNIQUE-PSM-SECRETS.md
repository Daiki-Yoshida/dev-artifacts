# TECHNIQUE-PSM-SECRETS

- updated_at: 2026-12-20-07-23-44

Require an access-control mechanism in environments handling real secrets. Track shareable keys, formats, input locations and dummy templates in the maintaining repository. Administrators protect all of `<project-root>/.secrets/` before putting real values there. Consolidate passwords, tokens, private and encryption keys and complete environment-specific files under that directory. Retain filenames, e.g. provision `.secrets/.env.local` from `config/.env.local.example`.

- Put `/.secrets/` in the root `.gitignore`. An authorized administrator verifies no files there are tracked.
- Deny AI and helpers listing, reading, writing, deletion, execution and traversal. Exclude monitoring, indexing, search, generated scripts and context collection. Apply [AI restrictions](../ai-reasoning-and-action/TECHNIQUE-ARA-SECRETS.md) even outside protected storage.
- Block every unauthorized path to people, services or storage before use, including new integrations. Inspect package contents and transfer or sync plans safely.
- Allow a designated program only the inputs and outputs required for its operation. Constrain logs, diagnostics and generated assets. An authorized caller can request signing through a published operation and receive the signed artifact while only the signer accesses the key.
