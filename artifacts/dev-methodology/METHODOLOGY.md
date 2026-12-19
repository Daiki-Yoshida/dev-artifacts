# Adoption and application

- updated_at: 2026-12-20-07-22-50

## Responsibility

A methodology defines a bounded responsibility and how to fulfill it. A technique is an actionable practice within that scope. A child can make part of a technique concrete. Another methodology can supply a necessary practice without becoming a child. For example, Work relies on AOD for preserving dialogue. Follow these relationships until you have the instructions needed for the action.

## Resolve adoption locally

1. Evaluate the stated project and environment conditions. A technique inherits its parent's conditions and dependencies. Require all inherited and additional conditions together. Keep operation-specific dependencies local to the operation.
2. When conditions hold, adoption is mandatory. Maintain the required structures and behavior. Create missing materials and correct gaps in existing ones. Determine which dependencies the target environment permits and obtain missing ones within authorized scope.
3. If a required dependency is unavailable, follow an applicable defined alternative. Otherwise disclose the constraint and affected work. Decide separately for each installation or execution target. Permission on WSL does not grant permission on Windows.
4. At use time, select the procedures covering the actual action and its effects. Preserve their requirements and exceptions. Treat drafts as proposals and examples as illustrations. Use judgment under SERA for remaining choices.

## AI actions

Use [ARA](./ai-reasoning-and-action/INDEX.md) throughout. Discretion defaults to A2. Local coordination blocks identify reporting, notice and agreement requirements. Existing authority, explicit restrictions and applicable procedures always bound execution. Before operating, identify [published procedures](./development-infrastructure-management/TECHNIQUE-DIM-PROCEDURE.md) and keep [protected inputs](./ai-reasoning-and-action/TECHNIQUE-ARA-SECRETS.md) out of AI access.

## Naming a technique

Use an uppercase English methodology identifier and one uppercase English word for the responsibility. The formal English name is `TECHNIQUE-<METHOD>-<WORD>`. Append `.md` for the file. A child retains its methodology identifier.
