# Programming Design and Implementation

- updated_at: 2026-12-20-07-29-50

Apply [SERA](../../dev-philosophy/INDEX.md) as the basis for programming judgment. Design establishes the meaning, contracts, relationships and boundaries to realize. Implementation brings those into actual code. Designing smaller units inside an implementation can expose a reason to revise the larger design.

Work at any scale from whole programs and modules to functions, expressions and variables. Consider actual language mechanisms and constraints while identifying meaningful groupings. Use expertise and additional practices whenever they serve the contracts. Evaluate the particular guarantee and tradeoff under SERA. Follow required mechanisms where specified. Otherwise select the implementation freely. Examples illustrate reasoning within their assumptions.

Check the result at the boundaries relied upon and against the purpose. A purchase can debit funds and grant an item through separate providers. Whoever promises a complete purchase must still address partial execution, recovery and what can be reported to the caller.
