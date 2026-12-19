# Development Infrastructure Management

- updated_at: 2026-12-20-07-28-03

Make a promised activity usable end to end. Resolve the corresponding product, environment definition and verification procedure from [PSM](../project-structure-management/INDEX.md) and Git. Establish the needed environment, connect the public operation to the intended target and verify from a fresh checkout. Where environments coexist, demonstrate isolated teardown and preservation of neighbors.

For an older-save test, infrastructure ensures the selected version actually exercises the intended test against the intended data. [DTV](../development-testing-and-verification/INDEX.md) determines what constitutes evidence of compatibility.

## Existing project example

Suppose unit tests and builds use host Node.js. Trace `make backend-unit-test`, runtime version, selected cases, writes, shared preparation and failure propagation. Reuse a suitable Compose runtime, isolate test inputs and output, and redirect that operation internally. From the same entry without host Node.js, verify the same tests run and both success and failure propagate. Check the shared preparation still supports the build. Identify the build's remaining dependency separately. Apply [procedure change rules](./TECHNIQUE-DIM-PROCEDURE.md) if altering the promise.
