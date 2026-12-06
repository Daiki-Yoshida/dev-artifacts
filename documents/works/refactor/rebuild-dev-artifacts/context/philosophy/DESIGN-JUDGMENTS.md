# Design judgments and source texts

- updated_at: 2026-12-07-02-44-35

The author chose SERA as the highest criterion for designing, implementing and reviewing DevArtifacts itself. When considering an object-oriented convention or YAGNI, identify whose need it serves and what this Work has undertaken. If the convention conflicts with that responsibility, follow SERA. For example, when deciding whether to ship an AOD dependency with Work, judge whether the recipient can carry out the promised operation using the pack alone. [SERA](../../../../../knowledge/canon/dev-philosophy/SERA.md) · [Discussion of the limits of YAGNI](../../../../../knowledge/records/dev-methodology-yagni-and-encapsulation-horizon/INDEX.md)

| Decision in this Work | Where to check the reasoning |
| --- | --- |
| Which responsibility does a name commit us to, and which decisions can its owner make independently? | [SCB on boundaries](../../../../../knowledge/canon/dev-philosophy/scb/PHILOSOPHY.md#chapter-5) |
| Which revision and environment can the next agent actually use? | [EIC on environment](../../../../../knowledge/canon/dev-philosophy/SERA.md#environment) |
| What was said at the time, what has since been adopted, and which conditions must survive compression? | [RTC on records and communication](../../../../../knowledge/canon/dev-philosophy/SERA.md#record) |
| Does the assembled pack fulfill the recipient's need, including dependencies between its parts? | [AJF on purpose and responsibility](../../../../../knowledge/canon/dev-philosophy/ajf/PHILOSOPHY.md#purpose-and-responsibility) |

The author provisionally adopted the four philosophy texts as a basis for developing methodologies. The system names and responsibilities were settled. When rebuilding the Japanese texts, the author chose the four November 26 drafts as the semantic baseline and drew supplements from the current record threads. When a passage is disputed, compare its wording, scope and strength with the relevant draft and decision. Use the records entry instructions to select permitted sources. [Current philosophy index](../../../../../knowledge/canon/dev-philosophy/INDEX.md) · [Drafts and accompanying material](../../../../../knowledge/records/dev-philosophy-sera-drafts/2026-11-28-01-four-philosophy-drafts/RECORD.md) · [Provisional adoption](../../../../../knowledge/records/dev-philosophy-sera-review-and-provisional-adoption/2026-11-28-03-provisional-adoption/INDEX.md) · [Rebuild decision](../../../../../knowledge/records/dev-philosophy-sera-subject-rebuild/INDEX.md) · [Records access rules](../../../../../knowledge/records/INDEX.md)
