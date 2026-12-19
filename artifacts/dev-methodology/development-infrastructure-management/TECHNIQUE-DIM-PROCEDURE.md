# TECHNIQUE-DIM-PROCEDURE

- updated_at: 2026-12-20-07-28-03

## Use an existing operation

Humans, AI and CI must know the relevant public entries and their coverage. Use the designated entry whenever it covers the intended action, including one-off use. Follow help to lower entries before deciding coverage. Check purpose, target and effects, then verify where the operation acted and the result. This applies even when debugging a failed entry or developing its internals.

Bypass only within an explicit instruction identifying the operation and alternative method. An instruction in the Work can suffice. Even A4 requires this specificity. For AI bypass:

```ara-coordination
L3-Confirm
Announce the action and effects in advance, confirm explicit agreement covers them, act and report the result.
```

## Missing entry

As a rule publish a procedure likely to be needed on at least two future occasions. Several retries in one investigation count as one occasion. Before acting, tell the user which operation lacks coverage and what existing entries can do. Follow instructions and authority to choose or combine:

- Temporarily supply the missing part only. Use available entries for covered portions. State the temporary method, target, result and remaining need.
- Establish and announce the procedure first, then use it.
- Defer. Record scope, reason and remaining work. Follow [Situation registration](../ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md) if tracking across activities.

For an authorized one-off AI supplement where the required entry is missing:

```ara-coordination
L2-Notify
Announce the action and effects in advance, act autonomously and report the result.
```

## Publish and maintain

For AI creating or retiring a public procedure or changing the promised invocation, scope of effects or result:

```ara-coordination
L3-Confirm
Announce the action and effects in advance, confirm explicit agreement covers them, act and report the result.
```

Define purpose, target and completion. Separate caller choices from internal responsibilities. Specify location, versions, inputs, authority, order, actual destination, retention, logs and result. Group public entries by responsibility, route to lower ones and delegate through their published procedures. Choose a concise name identifying target, action and scope. Use the same name for the same contract across boundaries. Expose discovery without executing operations.

Keep internals structured and reusable. Resolve actual effects before mutation and stop if the target is unclear. Propagate failure, completed scope, remaining actions and retry conditions. Improve internals under the existing promise and verify through the public entry. Update guidance and check actual calls whenever the surface changes.
