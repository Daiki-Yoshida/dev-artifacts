# Work practices under review

- updated_at: 2026-12-07-04-03-53

These are findings for discussion with the author. The current rules for carrying out a Work and confirming its outcome are in the [Work lifecycle](../../../../../knowledge/canon/dev-methodology/work/LIFECYCLE.md).

## Delegating part of an active Work

In one feasibility investigation, the executor received a bounded assignment and returned a conditional recommendation. The author changed who communicated directly while the same Work continued. The former distribution described how to recognize authorized scope. The current lifecycle explains how to hand over a Work when its holder changes. The open case is a holder who retains responsibility and delegates part of the work to someone else. [Earlier scope and authority guidance](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/operation/SCOPE_AND_AUTHORITY.md)

Decide what the parties need to know when commissioning the task, returning the result and determining who may act on it. For example, a request for a feasibility recommendation can end when the recommendation is returned. Permission to implement the recommendation depends on what the parties agreed.

## Accepting a result within its observed scope

In a game project, an executor delivered a fix and tests. Review found that a test could pass even if the town whose reachability mattered was missing. The same Work received a focused follow-up. The integrated result was later accepted, with closure still pending. Another project passed functional checks against a provisional specification before the party responsible for it supplied a different requirement.

The former distribution distinguished contract conformance from the requested outcome. The current lifecycle requires evidence against the Work's acceptance criteria. The open question is how the recipient of a partial result expresses which condition it establishes, what remains open and who takes it up. This can occur during the Work, well before closure. [Earlier verification guidance](https://github.com/Daiki-Yoshida/dev-artifacts/blob/9ba7a43970aeb4eb5fca3be3510bcb09b9c8bc49/artifacts/operation/VERIFICATION_AND_DONE.md)

## Additional cases for the existing techniques

- **Correcting an instruction.** An AI added an implementation restriction based on an assumption about the checkout. The author confirmed the existing checkout and intended implementation. Discuss how to correct the current instruction and reach anyone already acting on it while preserving the original agreement. [Divergence](../../../../../knowledge/canon/dev-methodology/work/DIVERGENCE.md) · [Work Issue](../../../../../knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-ISSUE.md)
- **Connecting independently owned outcomes.** A coordination issue tracked several implementation results and an outstanding real-environment acceptance check. Decide how a Work that consumes another Work's result identifies the outcome it relies on and who verifies the combined result. [Work Identity](../../../../../knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-IDENTITY.md)
- **Keeping one place to resume.** One project replaced an overloaded Issue to continue communicating about the same Work. The current design addresses that pressure by keeping the contract in the Issue body, current progress in the Work state and topic-specific knowledge in its context. [Work documents](../../../../../knowledge/canon/dev-methodology/work/TECHNIQUE-WORK-DOCUMENTS.md)
- **Confirming checkout removal.** In cleanup, removing the Git registration could leave the checkout directory on disk. Consider confirming both states after removal in the existing workspace procedure. [Workspace](../../../../../knowledge/canon/dev-methodology/work/WORKSPACE.md)
