# Knowledge maintenance terms

- updated_at: 2026-12-08-19-15-07

## Record

An original preserved under TECHNIQUE-AOD-RECORDS. Japanese: 原記録. [Intake source](#intake-source) · [Source preservation](../../knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md#原記録を保つ) · [DevArtifacts record conventions](../../knowledge/records/RECORDS.md)

## Intake source

The conversation history or version of a document from which a particular intake was captured. To verify a transcription, compare the record with that source. If the chat says "30秒" and the transcript says "3秒", correct the transcript. [Record](#record) · [TECHNIQUE-AOD-RECORDS correction rules](../../knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md#取り込み後に誤りが見つかったとき)

- `intake source` / `取り込み元`

## Record thread

The unit of continuity in TECHNIQUE-AOD-RECORDS. Japanese: 記録スレッド. [Thread scope](../../knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md#threadと配下のフォルダを選ぶ) · [Local thread prefixes](../../knowledge/records/RECORDS.md#threads-and-intakes)

## Intake

One capture in an AOD record thread. Japanese: 取り込み回. [Scope of a capture](../../knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-RECORDS.md#記録を始めて取り込む) · [Local intake names](../../knowledge/records/RECORDS.md#threads-and-intakes)

## CANON

The body of Japanese texts that constitutes the DevArtifacts development philosophy and methodologies. The author develops and revises these texts directly. The relevant texts are the source for AI-facing artifacts. [Canon definition and editing rules](../../knowledge/canon/CANON.md)

## Subject in SCB

In the name of the SCB philosophy (Subject / Contract / Boundary), “subject” means the standpoint from which something is perceived, defined and judged (主体). [Subject in SCB](../../knowledge/canon/dev-philosophy/scb/PHILOSOPHY.md#d2-1)

## Artifact

A distributed document derived from the canon for an AI in a consuming project. Its applicable context and dependencies are available in the pack. Japanese: 配布物. [Consuming project](#consuming-project) · [Distribution boundary](../AOD_APPLICATION.md#knowledge-and-distribution)

## Consuming project

A project that receives and uses DevArtifacts artifacts. Its AI receives only the distributed pack, so the pack must contain the context, definitions, dependencies, conditions, exceptions and instructions the AI needs. [Artifact](#artifact) · [Distribution boundary](../AOD_APPLICATION.md#knowledge-and-distribution)

- `consuming project` / `利用先プロジェクト`

## Canonical document

The document used to check or revise the current guidance. For maintenance documents under `documents/repository/`, the English document is canonical and the corresponding file under `ja/` is its Japanese translation. To establish what was expressed at a particular time, RTC refers to the original expression (原本). [TECHNIQUE-AOD-TRANSLATION](../../knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-TRANSLATION.md) · [Originals and interpretation in RTC](../../knowledge/canon/dev-philosophy/rtc/PHILOSOPHY.md#original-and-meaning)

- `canonical document` / `正本`

## Document folder

A folder that organizes development documents by topic. Under AOD it has an `INDEX.md` that guides readers to its immediate contents. Determine each child folder’s role separately. For example, the recorder maintains the index for an intake, while an index already present in a captured draft is preserved as part of that draft. [Index placement in AOD](../../knowledge/canon/dev-methodology/ai-oriented-documentation/TECHNIQUE-AOD-NAVIGATION.md#索引を配置し直下の対象を案内する) · [Captured folders](../../knowledge/records/RECORDS.md#captured-folders-and-editorial-notes)

- `document folder` / `文書フォルダ`
