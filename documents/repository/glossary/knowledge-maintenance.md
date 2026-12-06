# Knowledge maintenance terms

- updated_at: 2026-12-06-12-09-00

## Record

An original preserved under AOD RECORDS. Japanese: 原記録. [Intake source](#intake-source) · [Source preservation](../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-RECORDS.md#原記録を保つ) · [DevArtifacts record conventions](../../knowledge/records/RECORDS.md)

## Intake source

The conversation history or version of a document from which a particular intake was captured. To verify a transcription, compare the record with that source. If the chat says "30秒" and the transcript says "3秒", correct the transcript. [Record](#record) · [RECORDS correction rules](../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-RECORDS.md#取り込み後に誤りが見つかったとき)

- `intake source` / `取り込み元`

## Record thread

The unit of continuity in AOD RECORDS. Japanese: 記録スレッド. [Thread scope](../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-RECORDS.md#threadと配下のフォルダを選ぶ) · [Local thread prefixes](../../knowledge/records/RECORDS.md#threads-and-intakes)

## Intake

One capture in an AOD record thread. Japanese: 取り込み回. [Scope of a capture](../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-RECORDS.md#記録を始めて取り込む) · [Local intake names](../../knowledge/records/RECORDS.md#threads-and-intakes)

## Subject

A Japanese text that sets out one topic in the development philosophy or methodologies. These texts constitute the philosophy and methodologies themselves. The author discusses and revises their current content here, and they are the source for AI-facing artifacts. Japanese usage: `subjects/` の主題別本文. [Subject editing rules](../../knowledge/subjects/SUBJECTS.md)

In the name of the SCB philosophy (Subject / Contract / Boundary), “subject” means the standpoint from which something is perceived, defined and judged (主体). [Subject in SCB](../../knowledge/subjects/dev-philosophy/scb/PHILOSOPHY.md#d2-1)

## Artifact

A distributed document derived from subjects for an AI in a consuming project. Its applicable context and dependencies are available in the pack. Japanese: 配布物. [Consuming project](#consuming-project) · [Distribution boundary](../AOD_APPLICATION.md#knowledge-and-distribution)

## Consuming project

A project that receives and uses DevArtifacts artifacts. Its AI receives only the distributed pack, so the pack must contain the context, definitions, dependencies, conditions, exceptions and instructions the AI needs. [Artifact](#artifact) · [Distribution boundary](../AOD_APPLICATION.md#knowledge-and-distribution)

- `consuming project` / `利用先プロジェクト`

## Canonical document

The document used to check or revise the current guidance. For maintenance documents under `documents/repository/`, the English document is canonical and the corresponding file under `ja/` is its Japanese translation. To establish what was expressed at a particular time, RTC refers to the original expression (原本). [Translation in AOD](../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-TRANSLATION.md) · [Originals and interpretation in RTC](../../knowledge/subjects/dev-philosophy/rtc/PHILOSOPHY.md#original-and-meaning)

- `canonical document` / `正本`

## Document folder

A folder that organizes development documents by topic. Under AOD it has an `INDEX.md` that guides readers to its immediate contents. Determine each child folder’s role separately. For example, the recorder maintains the index for an intake, while an index already present in a captured draft is preserved as part of that draft. [Index placement in AOD](../../knowledge/subjects/dev-methodology/ai-oriented-documentation/TECHNIQUE-NAVIGATION.md#索引を配置し直下の対象を案内する) · [Captured folders](../../knowledge/records/RECORDS.md#captured-folders-and-editorial-notes)

- `document folder` / `文書フォルダ`
