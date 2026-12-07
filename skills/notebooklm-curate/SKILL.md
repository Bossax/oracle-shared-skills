---
name: notebooklm-curate
description: >
  Curate, reorganize, deduplicate, tag, and catalog NotebookLM (Gemini Notebook) sources
  before running /study. Supports --discovery (new topic sourcing) and --reorganize
  (auditing and consolidating existing notebooks), with automatic mode selection,
  a human-approved curation-plan.md gate, and per-Oracle <prefix>-notebook-catalog.md routing.
trigger: /notebooklm-curate
argument-hint: "<topic | notebook_id | domain> [--discovery | --reorganize]"
metadata:
  origin: oracle-shared-skills
  installer: project
  version: 1.0.0
---

# /notebooklm-curate — NotebookLM Library Curation & Routing Catalog

`/notebooklm-curate` prepares clean, domain-isolated NotebookLM notebooks and local routing catalogs before `/study` runs. All `nlm` CLI calls MUST follow `notebooklm-ops` guardrails (auth check, UTF-8 capture, serial calls, Tier 1–4 gates).

---

## Core Protocol Locks (Strictly Mandatory)

1. **[Lock] Curation Plan Gate (`ψ/lab/<topic>/curation-plan.md`)**:
   - Never run Tier 2 (`notebook create/rename`, `source add`, `tag add`, `alias set`) or Tier 4 (`notebook delete`, `source delete`) commands until Boss approves `curation-plan.md`.
2. **[Lock] Verify Before Delete**:
   - Never delete an existing source or retire a notebook until the replacement source is confirmed indexed in the destination notebook (`nlm source list <dest_id> --json`).
3. **[Lock] Uncertain Filename Confirmation**:
   - When matching NotebookLM source titles to local PDFs (where filenames may differ from document titles), list candidate files and ask Boss to confirm before ingesting or deleting.
4. **[Lock] Division of Labor (Per-Oracle Catalogs)**:
   - Each specialist Oracle catalogs only its own domain notebooks in `ψ/memory/knowledge/<prefix>-notebook-catalog.md`. Never merge unrelated domains or leak another Oracle's notebooks into a shared catalog.
5. **[Lock] Soft Source Cap & Boundary Discipline**:
   - Keep each notebook at **20 to 30 sources** (soft cap) so retrieval stays sharp and leaves room to grow.
   - Separate **scientific studies and concepts** from **software toolboxes and code docs**.

---

## Step 0: Preflight & Automatic Mode Selection

1. **Preflight Auth**: Run `nlm login --check`. If expired, stop and follow `notebooklm-ops` auth recovery.
2. **O(1) Scope Check** (never crawl `describe` across all notebooks):
   - Run `nlm notebook list --title` and `nlm tag select "<topic or domain>"`.
   - Scan `ψ/memory/knowledge/*-notebook-catalog.md` (if present).
3. **Select Mode**:
   - If `--discovery` is passed -> use **Discovery** mode.
   - If `--reorganize` is passed -> use **Reorganize** mode.
   - If neither flag is passed -> auto-select:
     - Choose **Reorganize** if matching notebooks already exist for the domain/topic, or if the request asks to audit, merge, split, deduplicate, rename, tag, or catalog existing notebooks.
     - Choose **Discovery** if no matching notebook exists, or if the request asks to find and ingest sources for a new topic.
   - State the selected mode and candidate notebooks clearly to Boss before proceeding.

---

## Mode A: `--reorganize` (Audit & Consolidate Existing Notebooks)

1. **Scoped Audit**:
   - Fetch `nlm notebook describe <id> --json` and `nlm source list <id> --json` serially for the candidate domain slice only.
   - Save every raw JSON output in UTF-8 to `ψ/lab/<topic>/notebooklm_runs/`.
2. **Diagnostic Analysis**:
   - Flag duplicates appearing across notebooks.
   - Flag single-source or micro-notebooks that belong in a larger pillar.
   - Flag vague or versioned titles (`Vol. I`, `Vol. II`) and replace them with descriptive scope titles.
   - Flag mixed-intent notebooks (for example, research papers mixed with software manuals) and out-of-scope outliers.
3. **Provenance Check & Curation Plan Gate**:
   - Check whether sources to be moved have verified URLs or local files on disk. Ask Boss to confirm any uncertain local filename matches.
   - Write `ψ/lab/<topic>/curation-plan.md` using [references/curation-plan-template.md](references/curation-plan-template.md) and stop for Boss approval.
4. **Execute Approved Mutations**:
   - Create or rename destination notebooks (`nlm notebook create` / `nlm notebook rename`).
   - Add missing URLs or local files (`nlm source add --wait --json`) and spot-check web pages with `nlm source content`.
   - Confirm every moved source is indexed (`nlm source list <dest_id> --json`) before running any approved Tier 4 `delete`.
   - Apply `nlm tag add` and `nlm alias set`.
5. **Catalog & Handoff**:
   - Create or update `ψ/memory/knowledge/<prefix>-notebook-catalog.md` using [references/catalog-template.md](references/catalog-template.md).
   - Write `ψ/lab/<topic>/notebooklm.config.json` and `source-register.csv` matching `study/references/notebooklm-manifest-schema.md`.

---

## Mode B: `--discovery` (Source & Build a New Topic Notebook)

1. **Candidate Screening**:
   - Gather primary URLs/DOIs, local files, or Google Drive docs via `search_web`, `pplx search` / `pplx context`, or `nlm research start` (strictly primary sources, no bare homepages).
   - Check existing `*-notebook-catalog.md` files first so you do not create a duplicate notebook.
2. **Curation Plan Gate**:
   - Write `ψ/lab/<topic>/curation-plan.md` using [references/curation-plan-template.md](references/curation-plan-template.md) with the screened source table, proposed notebook title, alias, tags, `<prefix>-notebook-catalog.md` target, and soft cap check.
   - Stop and wait for Boss approval.
3. **Ingest & Verify**:
   - Create or update the target notebook and ingest approved sources with `nlm source add --wait --json`.
   - Spot-check web URLs with `nlm source content <source_id>` to catch crawler-blocked or empty pages.
   - Apply `nlm tag add` and `nlm alias set`.
4. **Catalog & Handoff**:
   - Create or update `ψ/memory/knowledge/<prefix>-notebook-catalog.md` using [references/catalog-template.md](references/catalog-template.md).
   - Write `ψ/lab/<topic>/notebooklm.config.json` and `source-register.csv` so `/study` can start immediately.

---

## Step 6: Review & Optional Memory Promotion

1. Present the updated `<prefix>-notebook-catalog.md` path, applied `nlm` tags and aliases, and any deferred or manual items to Boss.
2. Only upon explicit Boss approval, register the catalog summary in Oracle memory via `oracle_learn`.
