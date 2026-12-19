# TECHNIQUE-DIM-MAKE

- updated_at: 2026-12-20-07-31-20

Adopt PROCEDURE and MAKE wherever Make is usable, including authorized installation in the execution environment. Make is the required entry for this edition.

Use lowercase English hyphenated targets, broadly scoped prefix first and consistent action suffixes. Distinguish `backend-unit-test`, `backend-integration-test` and `frontend-unit-test`. Keep the target name including scope identical at both root and component when they offer the same operation.

Give every public Makefile an unprefixed `make help` showing operation names, purposes, arguments, invocation and subordinate discovery without starting work. Example root:

```makefile
.PHONY: help backend-unit-test
help:
	@printf '%s\n' 'make backend-unit-test  Run backend unit tests' 'make -C backend help  List backend operations'
backend-unit-test:
	$(MAKE) -C backend backend-unit-test
```

The component can delegate to `scripts/verify/backend-unit.sh`. Keep the wrapper thin. Structure scripts as a program with shared modules, sequencing, target checks, cleanup and failure propagation. A combined check may call several operations. A withdrawal entry must honor the chosen environment and retention contract.
