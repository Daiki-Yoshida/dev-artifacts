# DIM commands and CI

- updated_at: 2026-12-18-09-05-55

```yaml
importance: 4
```

[DIM-CENTER](../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-CENTER.md) allows a person to operate a tool directly in another environment. Which operations also need a reusable project entry point, and who may add one? The [command proposal](../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-COMMAND.md) covers how callers select a target, request an operation and interpret its result.

[DIM-ENVIRONMENT](../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-ENVIRONMENT.md#開発環境を任意のタイミングで一括展開撤収できるようにする) lets operators choose when to withdraw an environment and defines what to stop and what to keep. Whether to offer that operation through Make, which projects must use CI and which checks CI runs remain open.

For example, [PSM-SECRETS](../../../../canon/dev-methodology/project-structure-management/TECHNIQUE-PSM-SECRETS.md#署名を依頼する場合の例) separates requesting a signature from reading the key. Check whether the command limits the caller to authorized artifacts and protects the signing process and output destination.

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md) collected [examples of the same verification operation in local development and CI](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EARLIER-PRACTICES.md). [discussion/software-verification](../software-verification/INDEX.md) covers what the resulting evidence establishes.

[Environment operations](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/ENVIRONMENT-OPERATIONS.md) · [Design discussion, messages 24–25](../../../records/dev-methodology-self-inclusive-project-management/2026-12-18-02-structure-infrastructure-and-verification/DIALOGUE.md)
