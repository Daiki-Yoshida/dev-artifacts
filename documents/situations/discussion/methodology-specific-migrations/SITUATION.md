# Change and migration procedures by methodology

- updated_at: 2026-12-20-02-21-09

```yaml
importance: unknown
```

The author adopted [PDI-COMPATIBILITY](../../../../canon/dev-methodology/programming-design-and-implementation/TECHNIQUE-PDI-COMPATIBILITY.md) for programming and deferred deciding whether other development methodologies need their own change and migration procedures.

Examples to revisit include moving a document in AOD, transferring maintenance to a different repository in PSM and switching published procedures in DIM. Who needs continued access to what during each transition? How long must earlier entry points or references work, and when can they be retired? Compare each case with the existing techniques in that methodology to decide whether any additional procedure is warranted.

[SCB D6.4](../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d6-4) ties the continuation, revision or termination of an earlier contract to its terms, relationships and agreements. The Work [`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md) considers this question as part of the [methodology review for the first pack](../../../works/refactor/rebuild-dev-artifacts/context/distribution/METHODOLOGY-REVIEW.md#review-order). [Initial discussion and deferral, messages 19–20](../../../records/dev-methodology-programming-design-and-implementation/2026-12-20-01-pdi-foundations-and-techniques/DIALOGUE.md)
