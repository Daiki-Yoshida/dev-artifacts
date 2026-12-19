# TECHNIQUE-DTV-SOFTWARE

- updated_at: 2026-12-20-07-29-50

Adopt when developing or maintaining software. Apply [TEST](./TECHNIQUE-DTV-TEST.md), [FIXTURE](./TECHNIQUE-DTV-FIXTURE.md) and [REGRESSION](./TECHNIQUE-DTV-REGRESSION.md) as needed. Use [PDI](../programming-design-and-implementation/INDEX.md) to design test code.

- Separate test-only entry points, code and data from production responsibilities and artifacts. Organize tests by their own contracts, fixtures and helpers. For example, separate status computation from movement tests, with independent setup. Keep production builds clean.
- Exercise the published behavior. Derive expected results independently. For base attack 10 and bonus 5, assert 15. Calling the implementation to compute both sides would hide a missing bonus.
- Run one contract suite against several implementations by supplying a fresh provider per case. Share only common guarantees. A cloud store acknowledging receipt may require a separate completion check before testing last-write visibility.
- Track versioned fixed inputs. For automatic migration use an independent copy each run. Verify repeated execution starts identically. Check the effective test database before writing, isolate parallel data and restore or discard owned state safely.
- Automate valuable recurrence checks. Demonstrate failure on the affected revision and success on the fix where possible. Verify added or moved cases are discovered, actually run and identify their failing condition.
- For type or static checks identify the property, revision, configuration, scope, exclusions and overrides. Required fields in a type can establish presence while leaving recovered values unverified. Check those through behavior.
