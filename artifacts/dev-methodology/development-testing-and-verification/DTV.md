# Development Testing and Verification

- updated_at: 2026-12-20-07-29-50

Verify fulfillment of the contract presented across the chosen boundary. Center testing on those promises. Include internal behavior when explicitly desired or needed for assurance of critical mechanisms.

A test selects conditions and actions to observe behavior, including unknown behavior. Verification compares evidence to a contract and determines how far it is fulfilled. An exploratory timing study can precede a limit. A suitable prior measurement may establish a limit without rerunning a test.

## Choose evidence and timing

Determine the subject, exact version, applicable conditions and promised results. Choose review, observation, measurement, static reasoning or execution according to what each can establish. Check the evidence actually distinguishes fulfillment from plausible divergence. State what holds, what failed and what remains unverified. Passing component checks can leave the overall purpose unmet. Assess [actual fulfillment](../../dev-philosophy/AJF.md) and [Work criteria](../work/LIFECYCLE.md) as well.

Integrate testing and verification into the development cycle. Choose scope and timing from impact, risk, cost, available evidence and commitments. A coherent change, handoff, commit or publication can provide a useful checkpoint. Honor explicit gates. Use [published operations](../development-infrastructure-management/TECHNIQUE-DIM-PROCEDURE.md) for execution.

Example: a v1 save restores three potions and assigns normal difficulty. That observation covers those properties for that case. Report support for v2 as unverified if the necessary evidence is missing.
