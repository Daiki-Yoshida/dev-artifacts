# TECHNIQUE-PSM-ROOT

- updated_at: 2026-12-20-12-01-17

Draft adoption and procedure. Use this arrangement when both independent history for shared infrastructure or contracts and one entry for navigating the project are required. Even a single product can meet both. When maintained as one unit, one repository can separate locations.

For example, the management root can maintain shared Situations independently of client and server releases. [AOD-SITUATION](../ai-oriented-documentation/TECHNIQUE-AOD-SITUATION.md) locates their authoritative collection in either arrangement.

For AI moving an existing management root or changing a component's standard location, include effects on checkout and operation.

```ara-coordination
L2-Notify
Announce the action and effects in advance, act autonomously and report the result.
```

1. Use the reference checkout of the Management Root Repository as Project Root. Track common environment, cross-component contracts, integration checks and navigation here.
2. Give each component its own repository and ordinary checkout inside Project Root. Track component code, tests, build and release settings there. Ignore independent child clones in the parent.
3. Expose role, identifier, origin, normal relative checkout path, revision selection, document owner and routes to component and combined operations.
4. Verify each checkout's `git rev-parse --show-toplevel` resolves to that directory itself. Check origin against the intended repository or authorized mirror without disclosing credentials. Compare `git rev-parse HEAD` with the selected version. Verify each change is tracked by its owner.
