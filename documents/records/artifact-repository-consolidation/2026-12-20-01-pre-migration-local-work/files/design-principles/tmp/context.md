````md
# Context Request: Further Align AI Agent Guidance Documents with My Refined Design Philosophy

## Purpose

The current AI agent guidance documents have already been updated to include:

- interface threshold rules
- external dependency containment
- mistake prevention priority
- responsibility/dependency pre-implementation scan
- boundary-oriented workflow

Now I want you to refine the documents further based on my more precise design philosophy.

Target documents are likely:

- `DESIGN_PHILOSOPHY.md`
- `CODING_STANDARDS.md`
- `AI_WORKFLOW.md`
- `INDEX.md`

Do not rewrite everything.
Preserve the existing direction.
Make focused edits that clarify how modules, responsibilities, mapping, and implementation-speed tradeoffs should be handled by CLI-based AI coding agents.

---

## Refined Core Philosophy

My design philosophy can be summarized as:

> Design the module shell / boundary / public contract precisely.
> Inside that shell, implementation may be flexible and fast as long as it obeys the boundary.

The outer boundary matters most.

I care deeply about:

- clear module ownership
- clear responsibility
- stable contracts
- controlled dependency direction
- preventing UI / Infrastructure / external library concerns from leaking inward
- keeping Domain/Core concepts clean
- allowing fast implementation inside a well-defined module shell

The goal is not abstract purity.
The goal is controlled change impact.

A good design is one where:

- the caller understands the module by its contract
- implementation details are hidden
- external dependencies are localized
- expected failures are represented explicitly
- changes do not ripple across unrelated modules
- AI agents cannot easily blur boundaries accidentally

---

## Module Boundary Philosophy

I prefer module boundaries to be decided primarily by:

1. Feature / functional area
2. Reason to change
3. Domain concept
4. Dependency direction

Technology-type separation such as `Controller`, `Service`, `Repository`, `DTO`, `Mapper` is useful, but it should usually happen **inside** a feature/module boundary, not as the top-level organizing principle.

Preferred mental model:

```text
coupon/
  domain/
  application/
  infrastructure/
  ui/
```

or, for smaller modules:

```text
coupon/
  CouponService
  CouponRepository
  CouponDto
  CouponMapper
```

The important thing is:

> A module should feel like its own small world.

If the module's outer shell is well-defined, its internal organization may start simple and evolve later.

---

## Module Shell vs Internal Implementation

The module shell is strict.

The module shell includes:

- public contract
- module-facing interfaces
- request/response DTOs
- public behavior
- side effects visible to callers
- dependency direction
- failure semantics
- boundary translation

The module internals are flexible.

Inside a module, the AI agent may use:

- private helper classes
- inline mapping
- procedural code
- functional pipelines
- small internal concrete classes
- temporary internal structure

as long as those details do not leak outside the module shell.

Preferred rule:

> Correctness and clarity are mandatory at the module shell.
> Speed and simplicity are acceptable inside the module shell.

This means:

- Be strict with public contracts.
- Be strict with Domain/Core boundaries.
- Be strict with cross-module dependencies.
- Be strict when external dependencies could spread.
- Be flexible with internal implementation details that remain private to the module.

---

## Responsibility Philosophy

Responsibility should be judged mainly by:

1. Reason to change
2. Meaning from the caller's perspective
3. Whether the description needs "and"
4. Size / number of methods
5. Test perspective

The most important criteria are:

> Why would this change?
> What capability does the caller think it provides?

A component can perform multiple internal steps and still have one responsibility if the caller sees it as one coherent capability.

Example:

A module that internally calls a clock, formats data, and returns a time value may still have the responsibility:

> "Tell the caller the current time."

The responsibility is not necessarily each internal technical step.
The responsibility is the coherent capability exposed to the caller.

Please update the documents to clarify that SRP is not just "small class" or "few methods".
SRP is primarily about reason to change and caller-visible capability.

---

## Responsibility Mistakes I Want AI Agents to Avoid

The most harmful responsibility mistakes are:

1. Controller / Page / UI layer directly holding business rules.
2. UI display concerns leaking into Domain/Core models.
3. Infrastructure exception types leaking into Application or Domain.
4. A Service knowing everything and becoming the center of the application.
5. DTOs being used as Domain models.
6. Utility / Helper classes becoming dumping grounds.
7. Config / Logger / HttpClient appearing everywhere.
8. `Any` / `object` / `dynamic` being used to escape modeling.
9. Manager classes becoming bloated with mixed logic.

Important nuance:

A large `Manager` is not automatically bad just because it is large.
It is bad when it mixes unrelated responsibilities, owns too much knowledge, or becomes a place where unrelated logic accumulates.

The most dangerous pattern is:

> A single Service knows too much and becomes the hidden center of the system.

Please strengthen the documents so AI agents actively avoid "god service" / "everything service" designs.

---

## UI and Domain Boundary

I strongly want to avoid UI concerns flowing inward.

Bad examples:

- Page / Controller directly applying business rules.
- Domain model having properties only for UI display convenience.
- Domain model depending on UI framework types.
- UI ViewModel being treated as Domain model.
- UI text, button labels, screen state, or formatting logic being embedded in Domain.

However, not every "display-like" value is automatically UI-only.

Some values may be true domain concepts depending on context.

Examples:

- Button color: usually UI concern.
- Rarity color in a game: may be Domain concept.
- Team color: may be Domain concept.
- Official product name: may be Domain concept.
- i18n display text: usually UI/Application concern.
- Contract/legal name: may be Domain concept.

Preferred rule:

> Decide whether the value exists because of the UI, or because of the domain itself.

If it exists because of the UI, keep it outside Domain.
If it exists as a business/game/world concept, it may belong in Domain.

---

## Domain Purity Nuance

I strongly dislike these in Domain/Core:

- DB / HTTP / filesystem I/O
- external API DTOs
- framework attributes / annotations
- vendor SDK types
- UI framework types

These should almost never enter Domain/Core.

Other concerns are more contextual:

- current time
- randomness
- settings
- logging
- display names
- colors
- textual labels

These should generally be avoided as direct dependencies, but they may be part of the domain depending on the business context.

Examples:

- `DateTime.Now` inside an Entity: avoid.
- `Clock` passed from Application when needed: acceptable.
- `ExpiresAt` as a domain value: valid.
- Entity directly using `Logger`: avoid.
- Domain event later logged by outer layer: acceptable.
- Audit log as a business requirement: may be Domain/Application concept.

Please make the documents reflect this nuance.
Do not express Domain purity as blind prohibition of every time/color/text/log concept.
Express it as:

> Do not let technical mechanisms enter Domain.
> Domain may still contain domain concepts that happen to involve time, names, colors, or records.

---

## Interface Philosophy Refinement

I am interface-friendly.

If a service or behavioral component is properly separated as part of a module, I am generally comfortable defining interfaces even when there is only one implementation.

The key distinction is:

- module-local interfaces are acceptable when they clarify the internal world of a module
- public/cross-module interfaces must be designed more carefully as stable contracts
- meaningless interfaces that merely mirror one concrete class should be avoided

Please refine the interface guidance to include this nuance.

Desired rule:

> Interfaces are welcome at architectural boundaries and meaningful module-local boundaries.
> They should represent cohesive capability, not merely shadow an implementation class.

Good interface reasons:

- caller-facing capability
- module shell
- volatile dependency
- DI/test substitution
- external dependency isolation
- meaningful internal role in a module
- future implementation replacement is plausible
- contract tests are useful

Bad interface reasons:

- every class must have an interface by habit
- `IUserService` exists only because `UserService` exists
- interface has no semantic documentation
- interface name and implementation name differ only by prefix
- no boundary or substitution value exists

---

## External Dependency Refinement

The current external dependency containment policy is good.
Please strengthen it with this nuance:

External dependencies are acceptable when localized.
The real problem is when an external dependency becomes the shared center of the architecture.

Use these rules:

- If the dependency is local to Infrastructure, direct use is fine.
- If it enters Domain/Application, wrap it.
- If it starts spreading across multiple unrelated modules, wrap it.
- If the module itself is depended on by many other modules, and that module relies on an external dependency, consider wrapping it earlier.
- If the dependency touches a core domain concept, consider wrapping it from the beginning.
- If vendor terminology starts replacing project/domain terminology, introduce an anti-corruption layer.

Important principle:

> The project owns the core language.
> External libraries may implement capabilities, but they should not define the domain vocabulary.

---

## UseCase / Application Service Philosophy

UseCases / Application Services should generally be orchestration boundaries.

They should:

- coordinate flow
- call Domain behavior
- call project-owned ports
- handle authorization when appropriate
- manage transactions when appropriate
- convert between Application request/response DTOs and Domain models
- translate expected application-level failures into Result errors
- keep Infrastructure details out

They should not become a place where all business logic is dumped.

Preferred rule:

> Put business rules in Domain when they are true domain rules.
> Put orchestration, boundary coordination, DTO mapping, transaction flow, and port calls in Application.

UseCases may contain application-specific policy, but they should not replace Domain modeling.

---

## Mapping / Conversion Policy

Please add or strengthen a section for mapping/conversion.

My preferred philosophy:

> Mapping is boundary translation.

Domain models should not know about outer DTOs.

Strong rule:

- Domain Entities and Value Objects should not expose `ToDto()`, `ToViewModel()`, `ToDbModel()`, or external-schema conversion methods.

Reason:

- This makes Domain know about Application/UI/Infrastructure concerns.
- It pushes outer boundary knowledge inward.
- It makes Domain depend on things it should not know.

Preferred placement:

- Application maps Domain models to UseCase Request/Response DTOs.
- Infrastructure maps DB/API/filesystem models to Domain models and back.
- UI maps Application responses to UI-specific ViewModels when needed.

Allowances:

- Small one-off mappings may be inline inside the owning UseCase or Adapter.
- Reused, complex, or semantically meaningful mappings should be extracted into a Mapper, Adapter, Assembler, Translator, or extension function.
- Infrastructure DTO `ToDomain()` is acceptable only if it remains inside Infrastructure, but a mapper or extension method is often cleaner.
- Extension methods are acceptable when they are defined in the owning boundary and do not make Domain depend on outer layers.

Naming guidance:

- `Mapper`: structural DTO ↔ Domain conversion.
- `Converter`: value/type conversion such as `string -> Money`.
- `Assembler`: builds response objects from multiple sources.
- `Adapter`: wraps external APIs/SDKs behind project-owned contracts.
- `Translator`: translates external/vendor concepts into domain concepts.

Preferred summary:

> Domain is something to be mapped from/to.
> Domain should not own knowledge of outer representations.

---

## Testing Philosophy Refinement

I value:

- Contract Tests
- Domain Unit Tests
- speed/benefit balance

But the priority depends on where the module sits.

Suggested guidance:

- Domain/Core: prioritize correctness and unit tests.
- Public interfaces / ports: prioritize contract tests.
- Infrastructure adapters: prioritize integration/contract tests against the external boundary or test double.
- Application UseCases: test orchestration and expected failure handling.
- UI: test pragmatically; do not over-invest unless behavior is complex or critical.
- Internal private helpers: test through public/module contracts unless the logic is complex and pure enough to justify direct tests.

Preferred rule:

> Test the most stable meaningful boundary.
> Do not test private implementation details unless doing so materially improves confidence.

---

## Accuracy vs Speed Tradeoff

Please add this design tradeoff explicitly.

My rule:

> Accuracy is mandatory for foundation design and module shell design.
> Speed is acceptable inside the shell once the shell is correct.

Foundation / shell areas where correctness wins:

- module boundaries
- public contracts
- Domain/Core models
- dependency direction
- external dependency isolation
- Result/error semantics
- DTO boundaries
- mapping boundaries
- public behavior
- side effects

Internal areas where speed/flexibility is acceptable:

- private helper structure
- internal algorithms
- temporary concrete classes
- one-off inline mapping
- local implementation details
- refactorable internal organization

In other words:

> Be precise where change impact escapes.
> Be fast where change impact is contained.

---

## Desired Additions to AI_WORKFLOW.md

Please strengthen the AI agent workflow with these checks.

### Module Shell Check

Before implementation, identify:

- What is the module?
- What is the module's outer contract?
- Who calls this module?
- What does the caller believe this module is responsible for?
- What can change internally without affecting callers?
- What must not leak outside this module?

### Responsibility Check

Ask:

- What is the main reason this component would change?
- What capability does the caller see?
- Is this component mixing Functional, Technical, and Orchestration responsibilities?
- Is it becoming a god service?
- Is it using DTOs as Domain models?
- Is UI or Infrastructure logic flowing inward?

### Dependency Spread Check

Ask:

- Does this change introduce an external dependency?
- Is the dependency local, or will many modules start depending on it?
- Does this dependency affect Domain/Core language?
- Should a project-owned port, adapter, facade, wrapper, or anti-corruption layer be introduced?
- Is the dependency acceptable because it remains in UI or Infrastructure?

### Mapping Check

Ask:

- Is this conversion crossing a boundary?
- Which boundary owns this translation?
- Is Domain being made aware of an outer DTO/ViewModel/DB model?
- Is the mapping small enough to inline?
- Is it reused or meaningful enough to extract?

### Accuracy vs Speed Check

Ask:

- Is this part of the module shell or foundation?
  - If yes, prioritize correctness.
- Is this private/internal implementation hidden behind a stable shell?
  - If yes, prioritize simplicity and speed.

---

## Desired Updates to INDEX.md

Please update the ownership map if new sections are added.

Suggested ownership:

`DESIGN_PHILOSOPHY.md` owns:

- module shell vs internal flexibility: principle
- responsibility as reason-to-change and caller-visible capability
- accuracy vs speed tradeoff: principle
- external dependency containment: principle
- domain purity nuance: principle

`CODING_STANDARDS.md` owns:

- mapping/conversion policy
- module-local vs public interface rule
- UseCase/Application Service responsibilities
- domain purity concrete rules
- testing-by-boundary guidance

`AI_WORKFLOW.md` owns:

- module shell check
- responsibility check
- dependency spread check
- mapping check
- accuracy vs speed check

---

## Preserve Existing Direction

Please preserve these existing ideas:

- Contract-Oriented design.
- Boundary Stability.
- Contract = Signature + Semantics + Constraints.
- OOP as Shell, not Core Logic.
- Internal paradigm flexibility.
- Composition over inheritance.
- Interface-first at meaningful boundaries.
- Rich Domain Model for complex domain logic.
- Lightweight/anemic model allowed for simple CRUD/data.
- Domain must not depend on outer layers.
- Application owns use-case orchestration and ports.
- Infrastructure implements technical details.
- External dependency containment.
- Result for expected business failures.
- Exceptions/panics for unrecoverable system failures.
- Boundary translation of infrastructure errors.
- Contract tests.
- Contract confirmation before public contract changes.
- No commit or push unless explicitly requested.

---

## Expected Output

Please update the documents with minimal but meaningful edits.

Do not bloat the documents.
Prefer concise, operational rules that an AI coding agent can actually follow.

After editing, report:

1. Which files changed.
2. What changed.
3. Why the change was made.
4. Whether any public contract or workflow behavior changed.
5. Any remaining ambiguity or recommendation.

Do not commit unless explicitly asked.
````
