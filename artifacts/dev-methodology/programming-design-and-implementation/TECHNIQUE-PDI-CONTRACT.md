# TECHNIQUE-PDI-CONTRACT

- updated_at: 2026-12-20-07-29-50

Identify the parties, required conditions and promised results, effects, order, completion and state on failure. Express distinctions at the entry through names, arguments, types and returns. Document remaining semantics there or point to their maintained specification. Establish which meaning both sides accept using concrete examples. An empty route can mean already at the destination. Give unreachable a distinct outcome if callers must react differently.

## Interface

As a rule give an independently responsible grouping exposing a contract outside its own boundary an explicit interface. This includes boundaries internal to a module. An inseparable helper serving only an internal step can stay internal.

Name the responsibility independently of its implementation. Reuse a declaration that already conveys those guarantees or express one accessible to consumer and provider, e.g. a protocol, interface or named callable type. Both depend on the contract. Locate implementation selection where the connection is made. Equal signatures alone leave semantics such as receipt versus completion open.

## Encapsulation

Restrict access paths to what each consumer needs. Keep helpers private to their users. Check passed and returned references for unintended mutation. Copy or expose controlled views where necessary. Replace direct access to internal files or orchestration of private steps with an adequate public operation.
