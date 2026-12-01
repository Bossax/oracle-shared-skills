---
name: notebooklm-ops
description: >
  Operational guardrails and CLI patterns for Google NotebookLM (Gemini Notebook) via the nlm CLI.
  Use whenever an agent needs to query NotebookLM (Gemini Notebook), check notebook sources,
  manage notebook or source lifecycles, generate study artifacts, or capture verbatim raw runs.
metadata:
  origin: oracle-shared-skills
  installer: project
  version: 2.0.0
---

# /notebooklm-ops — NotebookLM (Gemini Notebook) CLI Operations & Guardrails

Use the `nlm` CLI (`notebooklm-tools`) as the standard, low-latency interface whenever querying, inspecting, maintaining, or generating learning artifacts from **NotebookLM (Gemini Notebook)**.

---

## 1. Tiered Permission Model

| Tier | Scope & Commands | Gate |
| :--- | :--- | :--- |
| **Tier 1: Read & Query** | `nlm login --check`, `nlm usage --json`, `nlm notebook list/get/describe/query`, `nlm source list/get/describe/content/stale`, `nlm cross query`, `nlm alias list`, `nlm tag list/select` | **Autonomous** during exploration & `/study` |
| **Tier 2: Lifecycle & Sources** | `nlm notebook create/rename`, `nlm alias set`, `nlm tag add`, `nlm research start/status/import`, `nlm source add --url\|--file\|--text\|--youtube\|--drive --wait`, `nlm source sync --confirm`, `nlm note create/update` | **Human-Screened**: Create/import sources only from Boss-approved screening lists or explicit user requests; track in `notebooklm.config.json` + `source-register.csv` |
| **Tier 3A: Lightweight Studio** | `nlm report create --format "Study Guide"\|"Briefing Doc"\|Interactive`, `nlm mindmap create`, `nlm quiz create`, `nlm flashcards create`, `nlm data-table create` | **Quota-Checked**: Run `nlm usage --json` first; allowed in `/study` Harvest or on request |
| **Tier 3B: Heavy / Media Studio** | `nlm audio create`, `nlm video create`, `nlm slides create/revise`, `nlm infographic create` | **Explicit Confirmation + Quota Check**: Rarely used; check `nlm usage --json` and ask Boss before running |
| **Tier 4: Irreversible Delete** | `nlm notebook delete`, `nlm source delete`, `nlm studio delete`, `nlm batch delete` | **Always Explicit Confirmation**: Deletions are permanent; show exact target IDs/titles first |

> [!IMPORTANT]
> **Grounding Anchor for All Studio Prompts**: Every `--focus` or `--prompt` passed to Studio generation MUST end with:
> `Use only uploaded sources. Do not invent statistics, quotes, or examples not in the sources.`

---

## 2. Preflight & Failure Discipline

1. **Auth Check**: Start sessions with `nlm login --check`. If expired, try `nlm auth refresh` (headless); if still failing, follow [references/manual-cookie-login.md](references/manual-cookie-login.md) or ask Boss to run `nlm login`, then stop.
2. **Quota Check**: Before running Studio generation or heavy query batches, inspect rolling and weekly caps via `nlm usage --json`.
3. **No Substitution on Tool Failure**: If an `nlm` query fails or times out after retries, **report the error and stop**. Never silently substitute unverified web search or local text to simulate a notebook answer.
4. **Never Launch Interactive REPL**: Never run `nlm chat start` (blocks automation). Always use one-shot `nlm notebook query`.

---

## 3. Mandatory Query & Capture Discipline

1. **Thread Isolation (`--new-conversation` vs `-c`)**:
   - Always pass `--new-conversation` for every independent topic, section, or table query to prevent cross-topic context bleed.
   - Pass `--conversation-id <cid>` (`-c`) **only** for sequential follow-up drill-downs on the exact same source and question thread.
2. **Serial Queue & Single-UUID Pinning**:
   - Execute `nlm notebook query` calls **serially** (one call at a time per notebook, ~2s spacing) to avoid rate limits and concurrent thread collisions.
   - Pin `--source-ids <single-uuid>` (`-s`) for source-level extraction; omit or pass multiple UUIDs only for deliberate cross-source synthesis queries.
3. **Timeout Discipline**:
   - Default `--timeout 120`.
   - Use `--timeout 180` (or `240`) for large anchor PDFs, Thai-language sources, or dense multi-column tables.
4. **Verbatim UTF-8 Capture (`ψ/lab/<topic>/notebooklm_runs/`)**:
   - Save every raw `--json` response verbatim inside the active lab folder (`ψ/lab/<topic>/notebooklm_runs/YYYY-MM-DD_HHMM_<slug>_raw.json`) **before** extracting or formatting. Keep `ψ/inbox/` reserved for MAW tickets and `/forward` handoffs.
   - **Windows PowerShell (`pwsh`) UTF-8 Rule**: Never use shell `>` redirection (defaults to UTF-16LE and breaks JSON/Node/Python parsers). Always pipe via `Out-File -FilePath <path> -Encoding utf8` or pass `--output`:
     ```powershell
     nlm notebook query <notebook_id> "<question>" -s "<source_uuid>" --new-conversation --json --timeout 180 |
       Out-File -FilePath "ψ/lab/<topic>/notebooklm_runs/2026-12-01_1600_q01_raw.json" -Encoding utf8
     ```
5. **Online URL Ingestion Verification**:
   - When adding live web pages (`nlm source add <nb_id> --url "<url>" --wait --json`), spot-check `nlm source content <source_id>` so crawler-blocked or cookie-banner blanks are caught immediately.

---

## 4. Reference Guides

- **Auth Recovery & Manual Cookies**: [references/manual-cookie-login.md](references/manual-cookie-login.md)
- **Lifecycle, Provenance & Studio Commands**: [references/lifecycle-and-studio.md](references/lifecycle-and-studio.md)
