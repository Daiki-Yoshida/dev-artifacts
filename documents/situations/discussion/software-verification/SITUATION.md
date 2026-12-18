# Software verification scope

- updated_at: 2026-12-18-14-06-22

```yaml
importance: 4
```

The [SV proposal](../../../../canon/dev-methodology/software-verification/INDEX.md) covers test cases, fixtures, regression and static checks. The author supported the split between project structure, development infrastructure and verification. The name, scope, adoption conditions and dependencies of SV and its techniques remain provisional.

A successful run against current saves can leave old formats untested. The author deferred deciding when CI should run the public verification procedure in [discussion/continuous-integration](../continuous-integration/INDEX.md). SV identifies the inputs, expected behavior and evidence needed to assess compatibility. [Work](../../../../canon/dev-methodology/work/LIFECYCLE.md#成果を確かめ仕事を終える) uses that assessment alongside the other acceptance criteria.

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md) drafted the [save compatibility example](../../../../canon/dev-methodology/software-verification/SV.md). [Discussion of the split and provisional names, messages 20–25](../../../records/dev-methodology-self-inclusive-project-management/2026-12-18-02-structure-infrastructure-and-verification/DIALOGUE.md)
