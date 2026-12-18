# AI reasoning and delegated decisions

- updated_at: 2026-12-19-01-07-18

```yaml
importance: 3
```

The author chose autonomous judgment grounded in SERA, with explicit exceptions for decisions requiring user direction. The scope of delegation remains open. One concrete case is the difference between asking for a bug investigation and also asking the investigator to register findings that warrant continued attention.

AOD-SITUATION covers how to record and maintain an entry.

A second case concerns public procedures under [DIM-PROCEDURE](../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-PROCEDURE.md). An AI asked to run a check may find that the project needs a new entry point. Who decides whether to establish it? Consider when the AI can act under prior delegation and when it should refer the decision to another actor. The same question applies to changing or retiring an existing procedure.

[`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md) — The rebuild identified this question while defining AOD-SITUATION and is examining [the scope of delegation under ARA](../../../works/refactor/rebuild-dev-artifacts/context/ai-reasoning/INDEX.md).

[Author’s delegation decision](../../../works/refactor/rebuild-dev-artifacts/context/self-application/AOD.md#project-situations) (`2026-12-14-06-24-07`) · [When to establish a Situation](../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md#制定の契機) (`2026-12-14-06-18-39`)
