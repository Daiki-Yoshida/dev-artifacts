# Scope of Development Testing and Verification

- updated_at: 2026-12-18-23-03-47

```yaml
importance: 4
```

[Adoption conditions and dependencies for DTV and its four techniques](../../../../canon/dev-methodology/development-testing-and-verification/DTV.md#採用条件と採用依存) remain open. Which projects must adopt each, and which dependencies must they provide when they do?

## Proposal under discussion

| Scope | Proposed adoption condition | Proposed dependencies |
| --- | --- | --- |
| DTV | Required for every project | No common dependency |
| DTV-TEST, DTV-FIXTURE and DTV-REGRESSION | Inherit DTV’s condition | No additional dependencies |
| DTV-SOFTWARE | Required when the project develops or maintains software | No additional dependencies. Use cross-domain techniques as each operation requires. |

Under this proposal, a documentation project that also maintains a distribution script would apply DTV-SOFTWARE to testing and verifying that script. The [common methodology rules](../../../../canon/dev-methodology/METHODOLOGY.md#方法論と技法の採用条件採用依存) distinguish techniques and tools used for particular operations from dependencies needed whenever a project adopts a technique.

## Agreed scope

The author chose one methodology across development domains with [four techniques directly under DTV](../../../../canon/dev-methodology/development-testing-and-verification/DTV.md#技法の責務と関係). Tests can explore unfamiliar behavior. [Verification](../../../../canon/dev-methodology/development-testing-and-verification/DTV.md#検証の対象) addresses commitments made across the boundary of the object under review.

The author chose to [integrate testing and verification into the development cycle](../../../../canon/dev-methodology/development-testing-and-verification/DTV.md#開発サイクルにテストと検証を組み込む). The person or agent doing the work selects the timing and scope. They use SERA and the contract to [choose a method and assess whether the evidence suffices](../../../../canon/dev-methodology/development-testing-and-verification/DTV.md#検証方法と根拠の判断), following applicable techniques within their scope.

## Related decisions and evidence

[discussion/continuous-integration](../continuous-integration/INDEX.md) tracks the deferred question of CI automation. [Work](../../../../canon/dev-methodology/work/LIFECYCLE.md#成果を確かめ仕事を終える) weighs verification results alongside the other acceptance criteria.

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md) drafted [examples for distributed guidance and save compatibility](../../../../canon/dev-methodology/development-testing-and-verification/DTV.md). [Discussion of the split and provisional names, messages 20–25](../../../records/dev-methodology-self-inclusive-project-management/2026-12-18-02-structure-infrastructure-and-verification/DIALOGUE.md)
