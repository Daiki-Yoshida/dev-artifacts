# DevArtifacts record intake rules

- updated_at: 2026-12-14-17-16-56

For a DevArtifacts intake, use TECHNIQUE-AOD-RECORDS together with the repository conventions below. [Intake procedure](../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md#記録を始めて取り込む) · [Record thread index](INDEX.md)

## Threads and intakes

Use the thread specified by the requester. The same collection holds original discussions and materials for the philosophy, methodologies and the operation of DevArtifacts. Choose a thread by the development or decision it traces. A discussion that moves between a technique and its application here can stay in one thread when both belong to the same inquiry. For philosophy and methodology threads, prefix the English thread name with `dev-philosophy-` or `dev-methodology-` according to the subject of the thread as a whole. For example, a methodology example in `dev-philosophy-environment-and-independence` stays in that philosophy thread.

Create the intake under `documents/records/<thread-name>/YYYY-MM-DD-NN-<short-name>/`. Use the intake date and a short, hyphenated English name for the material captured. For each thread and date, start at `01` and use the next number after the largest existing sequence. A historical path ending at the sequence number identifies the intake with that prefix in the same thread. Earlier-format records are in `legacy-format/` under the records root.

## Captured folders and editorial notes

When adding a catalog for a captured folder, link it from the intake index. Follow TECHNIQUE-AOD-RECORDS for the treatment of captured folders and editorial additions. [Preserving originals](../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md#原記録を保つ)

Apply TECHNIQUE-AOD-NOTATION and TECHNIQUE-AOD-VERSIONING to the indexes, catalogs and provenance notes created by the recorder. [TECHNIQUE-AOD-NOTATION](../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NOTATION.md) · [TECHNIQUE-AOD-VERSIONING](../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-VERSIONING.md)

Apply the [AOD-RECORDS rules for protecting sensitive information](../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md#秘密情報の抽象化置換) before writing the intake. In the provenance note, distinguish source dates from the intake date, identify any formatting changes and locate substitutions or withheld passages without disclosing protected values. For errors found after intake, follow the [TECHNIQUE-AOD-RECORDS correction rules](../../canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md#取り込み後に誤りが見つかったとき).
