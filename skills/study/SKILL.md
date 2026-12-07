---
name: study
description: '[core] v2.0.0 | Human-in-the-Loop (HITL) Iterative Study, Multi-Mode Ground-Truthing & Learning Accelerator. Supports NotebookLM, Open-Web, and Hybrid workflows with micro-query discipline, staged ψ/lab/ outputs, and verification gates.'
trigger: /study
argument-hint: "<notebook_id | name | topic> [--mode notebooklm|open-web|hybrid] [--source-ids <ids>]"
metadata:
  origin: oracle-shared-skills
  installer: project
  version: 2.0.0
---

# /study — Human-in-the-Loop Study, Ground-Truthing & Learning Accelerator

Iterative study maps reality and accelerates Boss's understanding rather than producing one-shot summaries. Follow a progressive zoom-in rhythm across three supported modes (`notebooklm`, `open-web`, `hybrid`).

---

## Core Protocol Locks (Strictly Mandatory)

1. **[Lock] Staged Exploration vs. Human Promotion Gate**:
   - During active exploration, the agent may execute read-only queries and write staging artifacts inside `ψ/lab/<topic>/` (`research-spec.md`, `notebooklm_runs/`, `source-briefs/`, `notes/`, `index.md`, `references.md`, draft `study-report.md`).
   - Keep `ψ/inbox/` clean for MAW tickets and `/forward` handoffs.
   - Once the report and notes are compiled and verified, **stop, present the summary and open questions, and ask for Boss's judgment**. Do **not** promote to `ψ/memory/knowledge/`, call `oracle_learn`, or modify target deliverables until approved.
2. **[Lock] Decision Log Freeze (Anti-Ledger Mutation)**:
   - Never directly write findings into `ψ/incubate/<PROJECT>/` ledgers. Formal ledger commits occur only when Boss invokes `/seal`.

---

## Step 0: Corpus Resolution & Mode Routing (Sensing)

1. **Boss-Pointed Fast Path (Default)**:
   - If Boss supplies a `<notebook_id>` or alias, skip all library scanning; inspect only that notebook (`nlm source list <notebook_id> --json`).
   - If Boss supplies a **notebook name** or **relevant topic**, run at most **1 O(1) lookup** (`ψ/memory/knowledge/*-notebook-catalog.md` + `nlm notebook list --title` + local `nlm tag select "<topic>"` + `oracle_search`) to confirm the matching notebook. **Never** crawl `describe` or `source list` across the whole library inside `/study`.
2. **Abstracted Curation Handoff & Open-Web Fallback**:
   - `/study` accepts either:
     - **Notebook Contract**: `<notebook_id>` (plus optional `ψ/lab/<topic>/notebooklm.config.json` and `source-register.csv` from `/notebooklm-curate` — see [references/notebooklm-manifest-schema.md](references/notebooklm-manifest-schema.md)), OR
     - **Open-Web Contract**: `ψ/lab/<topic>/references.md` (from external curation or Step 0 discovery).
   - If no notebook exists for a new topic and Boss wants a curated NotebookLM notebook first, hand off to `/notebooklm-curate --discovery`. Otherwise, for `open-web` fallback, run parallel 1-ask native Google `search_web` queries across 3–5 topic pillars (plus optional Boss-approved capped `<= 4` `pplx` escalation if gaps remain), screening strictly for primary URLs/DOIs (no bare homepage links) into `ψ/lab/<topic>/references.md`.
3. **Select Mode & Preflight**:
   - `notebooklm`: NotebookLM sources only (`nlm login --check` + `nlm source list <id> --json`).
   - `open-web`: Primary web sources in `ψ/lab/<topic>/references.md`.
   - `hybrid`: NotebookLM PDFs paired with local structured data (`.xlsx`, `.csv`, `.sqlite`) audited via deterministic Python `--verify` scripts (`/ponytail`).

---

## Step 0.5: Research Spec Gate (`ψ/lab/<topic>/research-spec.md`)

**Mandatory before running extraction queries** (unless Boss has already specified all four items explicitly in the prompt):

1. Ask Boss to clarify and confirm:
   - **Output**: Target deliverable shape, audience, and tone (e.g., narrative `study-report.md` + atomic `notes/`, policy memo input, technical teardown).
   - **Scope**: Core questions, geographical/temporal boundaries, depth, and explicit out-of-scope items.
   - **Constraints**: Mode (`notebooklm`, `open-web`, `hybrid`), allowed/excluded sources, query/quota limits, or deadlines.
   - **Verification Method**: How claims and numbers will be grounded (e.g., cold read-only audit, `--verify` script on local tables, page-level PDF spot checks).
2. Write the confirmed answers to `ψ/lab/<topic>/research-spec.md` using [references/atomic-note-template.md](references/atomic-note-template.md) before entering Step 1.

---

## Step 1: Progressive Extraction (Forge)

All NotebookLM CLI operations MUST follow `.agents/skills/notebooklm-ops/SKILL.md`:

1. **Iteration 1 — High-Level Discovery**:
   - Map terminology, document boundaries, existing vs. missing companion documents, and key tensions inside the scope defined in `research-spec.md`. Do not extract granular table cells yet.
2. **Iteration 2+ — Micro-Query Refinement (Anti-Bundling Threshold)**:
   - **Rule**: `1` micro-query = max **`1` table, `1` document section, or `1` focused sub-question**. Never bundle unrelated tables into a broad prompt.
   - **Execution**: Run queries **serially** (1 at a time per notebook), pinning `--source-ids <single-uuid>` (`-s`) and `--new-conversation` (`-c` only for same-topic drill-down), with `--timeout 180` for heavy/Thai PDFs.
   - **Verbatim Capture**: Save every raw JSON output in UTF-8 to `ψ/lab/<topic>/notebooklm_runs/` before local extraction.
   - **Open-Web Parallelism**: For `open-web` fetches, parallel `flash_lite` subagents may run 1-ask `search_web` queries per pillar, verifying primary URLs before drafting notes.

---

## Step 2: Harvest — Study Deliverable Pack (`ψ/lab/<topic>/`)

Design every deliverable backward from `research-spec.md` using [references/atomic-note-template.md](references/atomic-note-template.md):

1. **Narrative Study Report (`study-report.md`)**:
   - Cohesive prose written for **human reading**, answering the questions in `research-spec.md` with clear narrative flow, inline primary citations, and transparent coverage of source limits, conflicting editions, or any unreadable PDF tables needing visual inspection.
   - Avoid turning the primary report into fragmented telemetry dashboards; keep it readable end-to-end.
2. **Notes Overview & Obsidian Atomic Notes (`index.md` + `notes/*.md`)**:
   - **`index.md`**: Structured overview of `notes/*.md` organized by theme or reading order, linking each atomic note (`[[notes/<slug>|Title]]`) with a 1-line takeaway.
   - **`notes/*.md`**: One concept per note with `> [!summary]`, mechanism + primary citations, `> [!note]` limits/counter-evidence, and `[[wikilinks]]` (never `file:///` links inside `ψ/` notes).
3. **Source Register (`references.md`)**:
   - Verified primary URLs/DOIs or NotebookLM source IDs (`<source_uuid>` / citations) supporting `study-report.md` and `notes/*.md`.
4. **Optional NotebookLM Studio Study Kit (Mode `notebooklm` / `hybrid`)**:
   - When Boss wants rapid personal comprehension over an existing notebook, check `nlm usage --json` and offer lightweight Studio outputs (`Study Guide`, `Briefing Doc`, `Interactive` report, `mindmap`, `quiz`, `flashcards`) per `notebooklm-ops` Tier 3.

---

## Step 3: Post-Harvest Verification Gate

Before presenting outputs to Boss, run [references/verification-checklist.md](references/verification-checklist.md):
- Cold read-only audit (or subagent check) for `research-spec.md` scope compliance, primary-URL specificity, grounded numbers, and transparent treatment of conflicting editions.
- Deterministic hygiene verification: every `notes/*.md` file indexed in `index.md`, zero bare homepage URLs in `references.md`, zero `file:///` links inside `ψ/` notes, zero open `# To do` markers, UTF-8 validity, and zero banned AI filler (`WP:AISIGNS`).

---

## Step 4: Review, Iteration & Promotion (Rhythm)

1. Present `study-report.md`, `index.md`, and any open caveats or visual check pointers to Boss.
2. If Boss redirects scope or identifies gaps, update `research-spec.md` and loop back to Step 1 with refined source UUIDs or targeted queries.
3. Only upon explicit Boss approval: promote vetted atomic notes to `ψ/memory/knowledge/`, register durable learnings via `oracle_learn`, or run `/seal` for formal `ψ/incubate/` ledger commits.
