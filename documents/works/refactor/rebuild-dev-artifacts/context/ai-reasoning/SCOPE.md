# Scope of AI decisions and actions

- updated_at: 2026-12-19-01-07-18

## Direction agreed with the author

State explicitly that [SERA](../../../../../../canon/dev-philosophy/SERA.md) is the highest standard for development decisions by an AI acting as a developer. Within the responsibility it has accepted, the AI decides and acts autonomously in light of the project's purpose, contracts and current context. The [common methodology rules](../../../../../../canon/dev-methodology/METHODOLOGY.md#方法論を適用する範囲) already leave decisions beyond the scope of individual methodologies to the AI.

Reserve mandatory rules for cases that warrant explicit treatment, such as precedence between competing instructions and exceptions requiring the user’s direction. Offer guidance on reasoning as perspectives the AI can use when relevant. For example, it may help to ask whether a design discussion concerns the boundary of a responsibility or its implementation. This illustrates optional guidance. It creates no recurring step. Follow [AOD-COMPOSITION](../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-COMPOSITION.md) to express the useful perspective directly and avoid NAL.

## Cases for testing the boundary

- **Bug investigation.** Compare a request for a report with one that also delegates the decision to register findings worth tracking after investigation. [AOD-SITUATION](../../../../../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md) covers how to define and maintain each entry.
- **Public procedures.** When an AI asked to run a check discovers a missing entry point, has it already been entrusted with the decision to establish one? The same question arises when changing or retiring a procedure. [DIM-PROCEDURE](../../../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-PROCEDURE.md#必要な公開手順がないとき) covers disclosure to the user and responses to a missing entry point.

## Name and open decisions

The author chose [AI Reasoning and Action (ARA)](../../../../../../canon/dev-methodology/ai-reasoning-and-action/ARA.md). The name covers how an AI thinks through a decision and how it acts on that decision. Autonomy within the accepted responsibility is part of the definition. [SCB on the unity of definition](../../../../../../canon/dev-philosophy/scb/PHILOSOPHY.md#d1-2)

The [Situation on delegated decisions](../../../../../situations/request/ai-reasoning-methodology/INDEX.md) tracks the cases above. Specific precedence rules, prior delegation, exceptions requiring user direction, adoption conditions and dependencies, and the organization of techniques and guidance remain open.
