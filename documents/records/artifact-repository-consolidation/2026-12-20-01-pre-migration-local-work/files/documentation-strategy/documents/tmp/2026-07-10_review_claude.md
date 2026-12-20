# Artifacts Review — 2026-07-10

```yaml
reviewer: "claude"
date: "2026-07-10"
strategy_version_reviewed: "2.1.0"
files_reviewed:
  - "artifacts/INDEX.md"
  - "artifacts/DOCUMENTATION_PHILOSOPHY.md"
  - "artifacts/FILE_AND_STRUCTURE.md"
  - "artifacts/DOCUMENT_WORKFLOW.md"
```

## Summary

```yaml
total_findings: 15
by_severity:
  critical: 0
  major: 4
  minor: 7
  suggestion: 4
overall_assessment: "The artifact set is coherent, well-routed, and internally version-consistent (2.1.0 across all four files); no contradictions would cause outright agent failure. The main weaknesses are SSOT violations between FILE_AND_STRUCTURE.md and DOCUMENT_WORKFLOW.md (the two-phase workflow and bump criteria are duplicated in full), an ambiguous artifacts/ placement path, and version-bump criteria that conflate document-level and registry-level semantics."
```

## Findings

### Finding 1: Contradictory placement of artifacts/ (project root vs documents/artifacts/)

```yaml
severity: "major"
criterion: "cross_file_consistency"
location: "artifacts/FILE_AND_STRUCTURE.md, §1 (line 29) vs artifacts/DOCUMENTATION_PHILOSOPHY.md, §Relationship to design-principles → Usage Patterns"
description: "FILE_AND_STRUCTURE.md §1 lists artifacts/ as a top-level project directory ('Exported strategy files (this set) — copied into target projects'). DOCUMENTATION_PHILOSOPHY.md's pattern_2_combined example references '@documents/artifacts/' — implying the strategy is copied UNDER documents/ in target projects. An agent performing brownfield adoption cannot determine where the copied strategy should live, and §1 also implies documents/artifacts/ would violate the 'everything under documents/ is AI-facing project documentation' framing (INDEX.md must register every file under documents/)."
suggestion: "Pick one canonical location for the copied strategy in target projects and state it in FILE_AND_STRUCTURE.md §1. If it is documents/artifacts/, fix §1's layout and explicitly exempt it from the INDEX.md registry requirement; if it is top-level artifacts/, fix the example path in DOCUMENTATION_PHILOSOPHY.md."
```

### Finding 2: SSOT violation — two-phase workflow and bump criteria duplicated in full

```yaml
severity: "major"
criterion: "cross_file_consistency"
location: "artifacts/FILE_AND_STRUCTURE.md, §4 (Version Format; Commit Hash: Two-Phase Workflow) and artifacts/DOCUMENT_WORKFLOW.md (Version Bumping Workflow → When to Bump / How to Bump)"
description: "DOCUMENTATION_PHILOSOPHY.md's SSOT rule allows 'at most one sentence + a link to the owner', and INDEX.md's Ownership Map says 'Link, never duplicate'. Yet the major/minor/patch criteria are duplicated verbatim (FILE_AND_STRUCTURE §4 'Version Format' vs DOCUMENT_WORKFLOW 'When to Bump'), and the full two-phase commit procedure — including the identical 'alternative: git commit --amend' clause — appears in both files. The Ownership Map even assigns overlapping owners: 'Two-phase commit hash workflow' to FILE_AND_STRUCTURE.md and 'Version bumping workflow (two-phase commit)' to DOCUMENT_WORKFLOW.md. If one copy is edited later, the two will silently diverge."
suggestion: "Make DOCUMENT_WORKFLOW.md own the executable two-phase procedure (it is FLOW) and reduce FILE_AND_STRUCTURE.md §4 to the format/registry definitions plus a one-sentence link — or vice versa. Update INDEX.md's Ownership Map so the two entries no longer overlap."
```

### Finding 3: Version-bump 'major' criteria describe registry changes, not document changes

```yaml
severity: "major"
criterion: "clarity"
location: "artifacts/FILE_AND_STRUCTURE.md, §4 Version Format (lines 166–171); artifacts/DOCUMENT_WORKFLOW.md, When to Bump"
description: "The per-document version scheme defines major as 'Structural change — file added, removed, renamed, or routing significantly changed'. For a single document's version, 'file added/removed' is meaningless — those are registry-level (index_version) events. Meanwhile DOCUMENT_WORKFLOW's Staleness Update Flow says needs_full_rewrite is 'a major version bump', but a full rewrite of one document matches none of the listed major criteria. An agent following the criteria literally would never have grounds to major-bump a document version except on rename."
suggestion: "Redefine document-level major as e.g. 'the document is restructured or rewritten such that prior readers' understanding is invalidated (section reorganization, scope change, full rewrite)', and leave file-add/remove semantics exclusively to index_version_bump."
```

### Finding 4: PHILOSOPHY's Scope section conflicts with its own Domain Boundary

```yaml
severity: "major"
criterion: "internal_consistency"
location: "artifacts/DOCUMENTATION_PHILOSOPHY.md, §Scope (governs list) vs §Relationship to design-principles → Domain Boundary"
description: "The Scope section's governs list covers only documents/, documents/INDEX.md, git message conventions, and versioning. But the Domain Boundary later claims the domain is 'documents (documents/, docs-jp/, agent entry files)', and FILE_AND_STRUCTURE.md in fact defines rules for docs-jp/, CLAUDE.md/AGENTS.md/GEMINI.md, and README.md. An agent asked 'does this strategy govern CLAUDE.md?' gets 'no' from the Scope section and 'yes' from the Domain Boundary and FILE_AND_STRUCTURE.md."
suggestion: "Extend the governs list in §Scope to include docs-jp/, agent entry files, and README.md's routing role, so it matches the Domain Boundary and the actual content of FILE_AND_STRUCTURE.md."
```

### Finding 5: Broken git command: `git log --onance`

```yaml
severity: "minor"
criterion: "executability"
location: "artifacts/FILE_AND_STRUCTURE.md, §4 Staleness Detection in Practice, step_2 (line 249)"
description: "step_2 reads 'git log --onance <last_updated_commit>..HEAD -- <relevant_code_paths>'. --onance is not a git flag; running it fails with 'unrecognized argument'. The example block below and DOCUMENT_WORKFLOW.md step_1_detect use the correct --oneline, so an agent will likely recover, but the canonical step is not runnable as written."
suggestion: "Change --onance to --oneline in step_2."
```

### Finding 6: index_version minor-bump definition omits file removal

```yaml
severity: "minor"
criterion: "cross_file_consistency"
location: "artifacts/FILE_AND_STRUCTURE.md, §4 INDEX.md Version Bumping vs §9 Document Deletion Rules step 4; artifacts/DOCUMENT_WORKFLOW.md, Document Deletion Workflow step 4"
description: "index_version_bump defines minor as 'New file registered, or a file's routing entry changed'. Both deletion procedures instruct 'Bump index_version (minor — a file was removed from the registry)', but removal is not covered by the minor definition — while the major definition mentions 'many files added/removed', leaving a single removal formally unclassified."
suggestion: "Amend the minor definition to 'File registered or removed, or a file's routing entry changed'."
```

### Finding 7: Deletion commits use `refactor:` but the type table does not cover deletion

```yaml
severity: "minor"
criterion: "internal_consistency"
location: "artifacts/FILE_AND_STRUCTURE.md, §5 (refactor definition) vs §9 step 5; artifacts/DOCUMENT_WORKFLOW.md, Document Deletion Workflow step 5"
description: "The commit type table defines refactor as 'Documentation restructuring (moving files, reorganizing sections)' — deletion is not listed under any type. Both deletion workflows nonetheless mandate 'refactor: <document>を削除'. An agent cross-checking the type table could reasonably choose docs: or chore: instead."
suggestion: "Add deletion to the refactor definition ('moving, reorganizing, or deleting files') in §5."
```

### Finding 8: Quick Task Routing uses section names that do not match actual headings

```yaml
severity: "minor"
criterion: "structural_integrity"
location: "artifacts/INDEX.md, Quick Task Routing"
description: "Several routing targets are paraphrases rather than real headings: 'File Role Definitions' (actual: '2. File Roles'), 'Versioning System' (actual: '4. Document Versioning System'), 'Commit Hash Workflow' (actual: 'Commit Hash: Two-Phase Workflow'), 'INDEX.md Role' (actual: 'documents/INDEX.md (Required)'), 'Two-Phase Commit' in DOCUMENT_WORKFLOW.md (actual: 'How to Bump (Two-Phase Commit Workflow)'). Agents can fuzzy-match, but the mismatch defeats the point of precise routing and will rot further as headings evolve."
suggestion: "Align each routing target with the exact section heading (or §number) in the target file, and adopt a convention of §-numbered references."
```

### Finding 9: 'still_accurate' hash refresh is underspecified

```yaml
severity: "minor"
criterion: "completeness"
location: "artifacts/DOCUMENT_WORKFLOW.md, Staleness Update Flow, step_4_act → still_accurate"
description: "'Optionally update last_updated_commit to HEAD to confirm the document was reviewed' leaves open: whether the document_version is bumped (no content changed — patch? nothing?), whether the INDEX.md registry entry is also updated, and whether this itself follows the two-phase workflow (the refresh commit changes HEAD, so the recorded hash is again one behind). An agent has no defined procedure for this review-only refresh."
suggestion: "Specify: no version bump; update last_updated_commit and last_updated_date in both the header and the INDEX.md entry; commit as 'chore: <document>のレビュー済みコミットハッシュを更新'; note that the phase-2 pattern applies."
```

### Finding 10: Ambiguity about INDEX.md's own version metadata and registry self-entry

```yaml
severity: "minor"
criterion: "completeness"
location: "artifacts/FILE_AND_STRUCTURE.md, §4 (opening paragraph and Version Registry in INDEX.md)"
description: "§4 opens with 'Every document under documents/ has a version and tracks the git commit at which it was last updated. This includes INDEX.md itself.' But the registry example shows only index_version for INDEX.md — no last_updated_commit/date for INDEX.md, and no registry entry for INDEX.md itself. It is unclear whether INDEX.md carries document_version in addition to index_version, whether it lists itself in the registry, and how its commit hash is tracked."
suggestion: "State explicitly: INDEX.md uses index_version as its document version, carries its own last_updated_commit/last_updated_date at the top of the registry block, and does not list itself as a registry entry."
```

### Finding 11: Document Creation Decision Tree question_4 'no' branch has no concrete action

```yaml
severity: "minor"
criterion: "executability"
location: "artifacts/DOCUMENT_WORKFLOW.md, Document Creation Decision Tree, question_4"
description: "If information is AI-facing (q1 yes) but not project-level (q2 no), not reference material (q3 no), and not a 3+ file topic (q4 no), the tree ends with 'Re-evaluate — it likely belongs in project/ or reference/ as a single file.' But q2/q3 were already answered 'no' for those placements, so the branch loops without a decision. Also, q4 asks about '3+ files' for what is typically a single new piece of information, which can rarely be answered 'yes' at creation time."
suggestion: "Give the q4-no branch a definitive default (e.g., 'place in documents/reference/<topic>.md and revisit when a third related file appears — Rule of Three') and rephrase q4 to ask whether the topic already has, or will imminently have, 3+ cohesive files."
```

### Finding 12: No proportionality guidance for minimal projects despite the universality claim

```yaml
severity: "suggestion"
criterion: "completeness"
location: "artifacts/DOCUMENTATION_PHILOSOPHY.md, §Universality; artifacts/DOCUMENT_WORKFLOW.md, Use Case 1"
description: "Universality claims 'From a single-script repo to a multi-service monorepo', but New Project Setup prescribes the full apparatus (entry file, INDEX.md with version registry, project/, two-phase commits) with no minimum viable variant. For a single-script repo, the strategy's own YAGNI stance suggests a lighter setup, but nothing defines one — an agent would either over-build or improvise."
suggestion: "Add a short 'minimal setup' note to Use Case 1: e.g., a single-file project may start with just an entry file + documents/INDEX.md + one project overview document, growing structure per the Rule of Three."
```

### Finding 13: Setup step order references INDEX.md before it exists

```yaml
severity: "suggestion"
criterion: "executability"
location: "artifacts/DOCUMENT_WORKFLOW.md, Use Case 1, Steps 1–3"
description: "Step 1 creates agent entry files whose primary_ref is documents/INDEX.md, which is only created in Step 3. This is acknowledged in Step 2's comment and causes no hard failure (all steps run in one session), but a strictly sequential agent creates dangling references for two steps."
suggestion: "Reorder to: create documents/ tree → INDEX.md → project documents → entry files, or add a note that Steps 1–3 are committed together so the dangling reference never lands in git."
```

### Finding 14: Registry paths and cross-reference paths use different conventions without comment

```yaml
severity: "suggestion"
criterion: "clarity"
location: "artifacts/FILE_AND_STRUCTURE.md, §3 Reference Format (path_note) vs §4 Version Registry example"
description: "§3 mandates relative paths from the referencing file (from INDEX.md: 'project/overview.md'), while the §4 registry example uses repo-root-relative paths ('documents/project/overview.md') inside INDEX.md itself. Both are defensible (links vs identifiers), but the divergence is unexplained and an agent generating INDEX.md must guess which convention the registry uses."
suggestion: "Add a one-line note in §4: registry 'path' fields are repo-root-relative identifiers, distinct from markdown links which follow §3's relative-path rule."
```

### Finding 15: Quick Task Routing lacks entries for several defined mechanisms

```yaml
severity: "suggestion"
criterion: "structural_integrity"
location: "artifacts/INDEX.md, Quick Task Routing"
description: "The routing table has no entries for: the Confirmation Gate (L0–L3) — needed before any structural change; the Brownfield Guard / local-convention precedence rule; 'adding a new agent entry file'; and 'resolving an INDEX.md merge conflict' (FILE_AND_STRUCTURE.md §10). These are all mechanisms an agent must find mid-task."
suggestion: "Add routing rows: 'is this change safe to make without asking' → DOCUMENT_WORKFLOW.md (Confirmation Gate); 'project convention conflicts with this strategy' → DOCUMENT_WORKFLOW.md (Brownfield Guard); 'adding an agent entry file' → FILE_AND_STRUCTURE.md (Agent Entry Files); 'INDEX.md merge conflict' → FILE_AND_STRUCTURE.md (§10)."
```

## Strengths

```yaml
- "Clear three-way separation of WHY / HOW+WHERE / FLOW with an explicit Ownership Map and ownership_split blocks in every file — an agent can locate authority quickly."
- "strategy_version 2.1.0 is consistent across all four files, and the Read Order matches the logical dependency chain (philosophy → structure → workflow)."
- "The Common Misreadings section preemptively disarms the most likely misinterpretations of each slogan — a genuinely effective guard for AI readers."
- "Staleness detection is concrete and mechanical (commit hash + git log on code paths), turning 'is this doc stale?' into a runnable check rather than a judgment call."
- "The Confirmation Gate (L0–L3) and Brownfield Guard give proportionate, explicit escalation rules instead of a blanket 'ask the user'."
- "Two-phase commit hash workflow honestly addresses the hash-unknowable-before-commit problem, including the --amend alternative."
- "Consistent YAML-block style with surrounding one-line prose keeps the files machine-parsable without losing context."
```

## Overall Recommendations

```yaml
- "Resolve the SSOT overlap between FILE_AND_STRUCTURE.md §4 and DOCUMENT_WORKFLOW.md's Version Bumping section: assign the executable two-phase procedure to exactly one owner, reduce the other to a link, and update INDEX.md's Ownership Map accordingly (Findings 2, 3)."
- "Decide and document the canonical placement of the copied strategy in target projects (top-level artifacts/ vs documents/artifacts/) and reconcile all references (Finding 1)."
- "Align DOCUMENTATION_PHILOSOPHY.md's Scope governs-list with the actual coverage of FILE_AND_STRUCTURE.md (docs-jp/, entry files, README.md) (Finding 4)."
- "Sweep for mechanical correctness: fix --onance, align Quick Task Routing targets with real headings, and close the small definition gaps around deletion (index_version minor, refactor: type) (Findings 5–8)."
- "Harden the workflows' edge branches: the still-accurate hash refresh, the decision tree's q4-no branch, and a minimal-setup variant for tiny projects (Findings 9, 11, 12)."
```
