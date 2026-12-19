# EIC

- updated_at: 2026-12-20-07-21-39

## Define the environment relative to an activity

An environment is the grouping of entities, states and relationships a subject treats as the basis for an activity pursuing a desire. It can include people, services, rules and physical resources. Apply [SCB](./SCB.md) to the grouping. Distinguish the environment the activity needs, the part you undertake to manage and the external commitments you rely on.

A definition describes the intended basis. Check whether that basis actually exists and whether it fulfills its contract during use. The subject shapes the environment and is affected by it. Independence is relative to the guarantees each side retains under interaction. An external dependency can sustain independence when its contract preserves the required freedom on both sides.

## Control in both directions

Track what can alter conditions inside and what the activity can change outside. Cleanliness means honoring the boundary while preserving internal freedom. Pollution occurs when a state, change or effect that should stay internal appears or persists outside. A harmless change can violate a boundary. Something physically inside one environment can cross another grouping's boundary.

If an environment offers an operation, publish its purpose, allowed inputs, affected targets, effects and limits. Build the guarantees into the environment. For example, give a test operation access only to its test data. Check the actual destination and resulting state even when the invocation succeeds. If users need private implementation details for ordinary safe use, revisit the offered operation and dependencies.

## Reproduction and resumption

Define sameness by the responsibility at stake. Determine what must persist, what can be rebuilt, what external conditions must still hold and how to detect drift. The reproduction activity has its own environment and prerequisites. Control can rely on a committed provider outside your possession. Containing the materials alone cannot ensure reproduction.

To resume, inspect current state before reusing or restoring it. Recover the reasons for prior choices through [RTC](./RTC.md). Use [AJF](./AJF.md) to check whether the restored conditions suffice for the desired activity.
