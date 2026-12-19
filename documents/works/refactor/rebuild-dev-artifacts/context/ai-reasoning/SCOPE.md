# Scope of AI decisions and actions

- updated_at: 2026-12-20-06-03-54

## Direction agreed with the author

State explicitly that [SERA](../../../../../../canon/dev-philosophy/SERA.md) is the highest standard for development decisions by an AI acting as a developer. Within the responsibility it has accepted, the AI decides and acts autonomously in light of the project's purpose, contracts and current context. The [common methodology rules](../../../../../../canon/dev-methodology/METHODOLOGY.md#方法論を適用する範囲) already leave decisions beyond the scope of individual methodologies to the AI.

Reserve mandatory rules for cases that warrant explicit treatment, such as precedence between competing instructions and exceptions requiring the user’s direction. Offer guidance on reasoning as perspectives the AI can use when relevant. For example, it may help to ask whether a design discussion concerns the boundary of a responsibility or its implementation. This illustrates optional guidance. It creates no recurring step. Follow [AOD-COMPOSITION](../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-COMPOSITION.md) to express the useful perspective directly and avoid NAL.

ARA makes [keeping its understanding current](../../../../../../canon/dev-methodology/ai-reasoning-and-action/ARA.md#自身の認識の維持と更新) an ongoing responsibility of the AI. To check the basis for a decision, use existing practices such as WORK-CONTEXT and AOD. Consider a procedure specific to ARA if applying those practices leaves a concrete problem unresolved.

## Cases for testing the boundary

- **Bug investigation.** A report of the findings can satisfy a request to investigate. If the delegation includes ongoing tracking, explain which situations warrant attention and why, then [register them](../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md#制定の契機). [The author’s example of delegation](../self-application/AOD.md#project-situations)
- **Public procedures.** An AI asked only to run a check needs separate agreement to create a new entry point. Where delegation includes maintaining public procedures, the AI can create a procedure, change its public contract or retire it under [DIM-PROCEDURE](../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-PROCEDURE.md#手順を制定し入口を通じて公布する).

L3 applies to registering a Situation and to creating a public procedure, changing its public contract or retiring it. When [broad prior delegation under A4](../../../../../../canon/dev-methodology/ai-reasoning-and-action/TECHNIQUE-ARA-AUTONOMY.md#主体間の調整と組み合わせる) covers the action and its effects, the AI gives advance notice, proceeds without renewed approval and reports the result.

## Name and current rules

The author chose [AI Reasoning and Action (ARA)](../../../../../../canon/dev-methodology/ai-reasoning-and-action/ARA.md). The name covers how an AI thinks through a decision and how it acts on that decision. Autonomy within the accepted responsibility is part of the definition. [SCB on the unity of definition](../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d1-2)

[ARA-COORDINATION](../../../../../../canon/dev-methodology/ai-reasoning-and-action/TECHNIQUE-ARA-COORDINATION.md) defines notification, agreement and reporting. Each methodology specifies the actions covered. For example, [GVC-PUSH](../../../../../../canon/dev-methodology/git-version-control/TECHNIQUE-GVC-PUSH.md#aiがpushするときの合意) assigns L3 to every push by an AI. When the current instruction or prior delegation covers the push and its effects, the AI gives advance notice, proceeds without renewed approval and reports the result.

## Five questions from the documents-artifacts review

The review compared `artifacts/design-principles/AI_WORKFLOW.md` at `7bc486d` with `artifacts/operation/`, `artifacts/safety/` and the evaluation scenarios at `9ba7a43`.

1. **Request and scope.** [The five ARA responsibilities](../../../../../../canon/dev-methodology/ai-reasoning-and-action/ARA.md#開発主体としての責務) span concurrent activities and sessions. Distinguish the entire Work from the part entrusted to the AI and update that understanding as instructions and circumstances change. Apply Work to manage the job and AOD-SITUATION to track continuing situations.
2. **Ambiguity.** The author adopted [ARA-AUTONOMY](../../../../../../canon/dev-methodology/ai-reasoning-and-action/TECHNIQUE-ARA-AUTONOMY.md). A1 follows settled instructions, A2 draws on established contracts and context, A3 covers new decisions and A4 grants broad prior delegation for decisions and actions. A2 is the default.
3. **Completion and reporting.** Work closure and document updates make outcomes, evidence and remaining responsibilities traceable. [ARA-COORDINATION](../../../../../../canon/dev-methodology/ai-reasoning-and-action/TECHNIQUE-ARA-COORDINATION.md#相手に直接伝える) covers what to communicate directly and in how much detail. During an investigation, the AI can share reproduction conditions as soon as it identifies them and explain what remains unverified.
4. **Authority.** A4 covers necessary and appropriate actions and effects within the entrusted responsibility without listing them individually. It satisfies L3 agreement within that scope. Advance notice and reporting still apply. Permissions and prohibitions hold at every level. Follow the latest explicit instruction from a user with authority over the matter. Report unresolved conflicts, pause only affected actions and seek a decision and permission.
5. **Diagnosis and recovery.** These practices also serve human developers. Defer the choice of where to specify them.
