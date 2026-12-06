# Records in DevArtifacts

- updated_at: 2026-12-06-10-41-56

Use AOD to select the thread and scope, capture and verify the sources, and report the intake. For a new intake, open the records index and use the repository conventions below. [AOD intake procedure](../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-RECORDS.md#記録を始めて取り込む) · [DevArtifacts records index](../../knowledge/records/INDEX.md)

## Threads and intakes

Use the thread specified by the requester. For philosophy and methodology threads, prefix the English thread name with `dev-philosophy-` or `dev-methodology-` according to the subject of the thread as a whole. For example, a methodology example in `dev-philosophy-environment-and-independence` stays in that philosophy thread.

Create the intake under `documents/knowledge/records/<thread-name>/YYYY-MM-DD-NN-<short-name>/`. Use the intake date and a short, hyphenated English name for the material captured. For each thread and date, start at `01` and use the next number after the largest existing sequence. A historical path ending at the sequence number identifies the intake with that prefix in the same thread. Earlier-format records are in `legacy-format/` under the records root.

## Captured folders and editorial notes

Preserve each captured folder with its original structure, indexes and links. Keep editorial links and new catalogs outside the captured material and link catalogs from the intake index. Apply AOD Notation to the indexes, catalogs and provenance notes that the recorder creates. Preserve quoted source wording and identifiers used for comparison. [Notation](../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-NOTATION.md)

When creating or editing an index, catalog or provenance note for records, put the file’s last edit time in `updated_at` immediately after its title. The intake date and the dates of the original material identify separate events. [Versioning](../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-VERSIONING.md)

In the provenance note, distinguish source dates from the intake date and identify any formatting changes made during transcription. For errors found after intake, follow the [AOD RECORDS correction rules](../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-RECORDS.md#取り込み後に誤りが見つかったとき).
