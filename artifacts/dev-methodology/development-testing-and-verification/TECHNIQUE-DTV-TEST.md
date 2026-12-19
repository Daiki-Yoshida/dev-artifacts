# TECHNIQUE-DTV-TEST

- updated_at: 2026-12-20-07-29-50

Tests are development targets. Give each an explicit purpose, boundary, assumptions and observable result. Choose a boundary where the relevant promise is visible. Test the combination when component evidence cannot show the outcome.

1. For exploration identify the variable and response. For a promised behavior derive expected results from the agreement and inputs independently of the implementation.
2. Specify revision, starting state, operation and observation point. Control relevant differences via [fixtures](./TECHNIQUE-DTV-FIXTURE.md).
3. Exercise the target and relate actual observations to conditions. Compare against expectations where defined. Preserve relevant evidence and limitations.
4. Check the test itself. Show it can distinguish a relevant violation, e.g. using a known defective version. Revisit test assumptions as contracts change.

To test an instruction pack, offer a project where only a component publishes integration testing. Observe how the reader finds and invokes it. Directly running an internal script can pass its tests while leaving the routing promise unfulfilled.
