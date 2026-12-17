# DIM commands and CI

- updated_at: 2026-12-18-03-40-28

```yaml
importance: 4
```

The [DIM drafts](../../../../canon/dev-methodology/development-infrastructure-management/INDEX.md) connect public operations to their execution environment. The author wants a project to supply reusable entry points. Which projects must use Make or CI, which checks CI runs and when a new operation needs approval remain open.

For example, [PSM-SECRETS](../../../../canon/dev-methodology/project-structure-management/TECHNIQUE-PSM-SECRETS.md#署名を依頼する場合の例) separates requesting a signature from reading the key. Check whether the command limits the caller to authorized artifacts and protects the signing process and output destination. [discussion/execution-environment](../execution-environment/INDEX.md) covers the process and its inputs.

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md) collected [examples of the same verification operation in local development and CI](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EARLIER-PRACTICES.md). [discussion/software-verification](../software-verification/INDEX.md) covers what the resulting evidence establishes.

[Proposed operations](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EXECUTION-ENVIRONMENT.md) · [Design discussion, messages 24–25](../../../records/dev-methodology-self-inclusive-project-management/2026-12-18-02-structure-infrastructure-and-verification/DIALOGUE.md)
