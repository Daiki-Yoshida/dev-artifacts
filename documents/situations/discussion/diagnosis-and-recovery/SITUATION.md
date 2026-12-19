# Diagnosis and recovery after a failure

- updated_at: 2026-12-20-08-55-09

```yaml
importance: unknown
```

During the [methodology review for the first pack](https://github.com/Daiki-Yoshida/dev-artifacts/blob/1096b91063b6418ec7b842e3644b70502ce2da2f/documents/works/refactor/rebuild-dev-artifacts/context/distribution/METHODOLOGY-REVIEW.md#review-order), the author deferred adding a shared procedure for diagnosis and recovery. [SERA's EIC](../../../../canon/dev-philosophy/eic/PHILOSOPHY.md#safety-and-recovery) guides developers in tracing the effects of a failure and deciding what to protect, change or discard. Each methodology defines the response within its scope. For example, [DIM-ENVIRONMENT](../../../../canon/dev-methodology/development-infrastructure-management/TECHNIQUE-DIM-ENVIRONMENT.md#中断した操作から復旧する) covers recovery from interrupted environment operations. AOD covers recording and preservation, and DTV covers testing and verification.

If the same gap recurs across domains, reconsider whether a shared procedure would help. For example, fixing a purchase bug can leave players who already lost money affected. Can the existing methodologies guide developers in identifying and remedying those effects?
