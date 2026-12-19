# TECHNIQUE-PDI-DEPENDENCY

- updated_at: 2026-12-20-07-29-50

Trace actual reliance from the use site through calls, data, implicit clocks, configuration and resource lifetimes. Identify the guarantee required, when it is needed and who supplies it. Prefer the operation already promising that meaning. Resolve reliance on incidental order or private representations by arranging it locally, agreeing on a guarantee or changing the dependency.

## Crossing a boundary

Pass through a shared representation when the meaning matches. Retain the stable save ID when reordering display rows. Where representations differ, assign transformation according to who owes the guarantee. Display rounding belongs with presentation. Encoding for persisted compatibility belongs with the owner of that promise. Check units, timing, loss and failure. If the provider lacks necessary information, request more, choose another source or revisit the consumer contract.

## Dependency injection

When selection or creation belongs outside the consumer, supply the needed collaborator through its contract. Identify who selects, creates, supplies, uses, keeps available and releases it. Pass a determined value when only that value is required. For continuing service use construction-time injection where appropriate. Supply per-operation dependencies as arguments. Respect borrowing and release boundaries. A writer can borrow a stream while the caller retains ownership of closing it.
