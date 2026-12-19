# Extensibility, ease of change and maintainability in PDI

- updated_at: 2026-12-20-08-55-09

```yaml
importance: 2
```

While reviewing individual SOLID principles through SERA, the author deferred deciding how much practical guidance to add to PDI on extensibility, ease of change and maintainability.

[PDI](../../../../canon/dev-methodology/programming-design-and-implementation/PDI.md#技法の適用) lets programmers draw on existing design knowledge to choose implementations that fulfill the applicable contracts. Drawing on [SCB’s approach to division](../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d5-4), the [current techniques](../../../../canon/dev-methodology/programming-design-and-implementation/INDEX.md) cover separating and combining responsibilities, guarantees that derived types must preserve, interface scope and dependence on independent contracts.

When revisiting this question, compare a game that manages physical and magical attacks together with one that promises mod authors can add attack types. When a programmer wants to make future extensions easier, which changes should each boundary accommodate? Check whether the existing techniques leave gaps in deciding when different reasons for change warrant revisiting responsibilities or when to provide an extension mechanism.

The Work [`refactor/rebuild-dev-artifacts`](https://github.com/Daiki-Yoshida/dev-artifacts/blob/1096b91063b6418ec7b842e3644b70502ce2da2f/documents/works/refactor/rebuild-dev-artifacts/INDEX.md) used the [PDI review criteria](https://github.com/Daiki-Yoshida/dev-artifacts/blob/1096b91063b6418ec7b842e3644b70502ce2da2f/documents/works/refactor/rebuild-dev-artifacts/context/distribution/METHODOLOGY-REVIEW.md#how-the-author-approaches-pdi) to assess the need for additional practices. [Earlier discussion of existing design knowledge, messages 113–127](../../../records/dev-methodology-programming-design-and-implementation/2026-12-20-01-pdi-foundations-and-techniques/DIALOGUE.md)
