# TECHNIQUE-PDI-STRUCTURE

- updated_at: 2026-12-20-07-29-50

## Grouping and membership

Work from the desired whole. Identify processing, state, relationships and likely boundaries using the available programming constructs. Give independent responsibilities their own contracts and connect them through calls, types and public surfaces. Where both sides must dictate each other's intermediate state, reconsider whether to regroup, revise the boundary or keep one operation together. Apply the same reasoning recursively. Implementation depth can differ by branch.

Module membership conveys ownership. `Dungeon.Stairs` might judge whether progress permits a floor change. `Structure.Stairs` might own connected endpoints. The dungeon can request a destination by stair ID after permission succeeds. Make this dependency visible through the published entry. Choose layers by responsibility and what each may rely on. Share a unit when its users can depend on the same meaning and guarantees. Similar code can encode separately evolving rules.

## Delegation

Identify the subordinate guarantee needed, including inputs, effects and failure. Prepare the conditions, use its public interface and leave internal decisions there. Assign ownership of order, combination and partial failure. A purchase service can delegate debit and delivery but still owes the outcome. Depending on the guarantee, arrange atomic commitment, compensation or recoverable status keyed by purchase ID. After an uncertain reply determine the committed result before repeating an effect.

## Implementation inheritance

Choose inheritance with implementation when every subtype can honor the parent contract and there is a meaningful structural reason to impose a shared way of fulfilling it. For shared promises with independent means use an [interface](./TECHNIQUE-PDI-CONTRACT.md). Consider a function or delegation for sharing processing alone.

1. Exercise each subtype under the parent's accepted inputs. Preserve promised results, effects and failure behavior.
2. Put mandatory steps and order in a protected common entry. Restrict overriding and access where supported.
3. Define precisely when variation hooks run, their inputs and guarantees. Expose only what they need.
4. Check for bypasses through overrides, alternate entries and shared state. Verify the guarantees left to subtype behavior. Revisit the structure if a subtype needs an exception.
