# Continuous integration in DIM

- updated_at: 2026-12-18-23-03-36

```yaml
importance: 1
```

The author has given CI guidance low priority and deferred deciding whether DIM needs a dedicated technique. Their development environment is not fully set up for GitHub Actions, and they have yet to set up another CI system.

If the discussion resumes, consider which projects need CI, whether a particular service is required, and which changes should trigger which checks against which revision. [DIM-PROCEDURE](../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-PROCEDURE.md#公開された入口を利用する) already covers how CI uses published operations. [discussion/dtv-scope](../dtv-scope/INDEX.md) tracks the adoption conditions and dependencies for DTV techniques that CI may use.

The Work [`refactor/rebuild-dev-artifacts`](../../../works/refactor/rebuild-dev-artifacts/INDEX.md) collected [examples of local and CI runs using the same verification entry point](../../../works/refactor/rebuild-dev-artifacts/context/development-environment/EARLIER-PRACTICES.md). [Design discussion, messages 24–25](../../../records/dev-methodology-self-inclusive-project-management/2026-12-18-02-structure-infrastructure-and-verification/DIALOGUE.md)
