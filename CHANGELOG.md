# Changelog

## v2.8.0 - 2026-12-25

Added `dashboard-design-rules` (`skills/dashboard-design-rules/SKILL.md`) for on-demand, project-agnostic dashboard UI/UX, layout, table, map, language, and sponsor-changelog rules.

- Added `skills/dashboard-design-rules/SKILL.md`: separates reusable personal design craft (evergreen headers, full-width landing cards, structured tables sized to text, colored category pills, minimal KPI strips, full-country overview zoom + detail auto-centering, missing-data vs. zero visibility, primary-language-first copy with `*` proxy notes, task-based tabs with Methodology last, sponsor-facing changelogs with zero technical artifacts) from product-specific `DESIGN.md` overrides.

## v2.7.0 - 2026-12-25

Added `docx-to-md` (`skills/docx-to-md/SKILL.md`) to convert Word (`.docx`) files to clean GFM Markdown via Pandoc.

- Added `skills/docx-to-md/SKILL.md` and `skills/docx-to-md/scripts/convert-docx-to-md.ps1`: checks `$LASTEXITCODE` after Pandoc, defaults `--extract-media` to `<baseName>_media` to avoid collisions, adds `-TrackChanges` (`accept` / `reject` / `all`), and warns when `word/comments.xml` is detected inside the `.docx` archive.

## v2.6.0 - 2026-12-07

Added `notebooklm-curate` (`skills/notebooklm-curate/SKILL.md`) for NotebookLM library curation and per-Oracle routing catalogs, and updated `/study` Step 0 to resolve `*-notebook-catalog.md`.

- Added `skills/notebooklm-curate/SKILL.md` (with `references/curation-plan-template.md` and `references/catalog-template.md`): supports `--discovery` and `--reorganize` with automatic mode selection via O(1) lookup, a human-approved `curation-plan.md` gate, uncertain local filename confirmation, verify-before-delete protection, a 20–30 source soft cap, and per-Oracle `ψ/memory/knowledge/<prefix>-notebook-catalog.md` maintenance.
- Updated `skills/study/SKILL.md`: added `ψ/memory/knowledge/*-notebook-catalog.md` to Step 0 O(1) lookup and linked new-topic curation requests to `/notebooklm-curate --discovery`.

## v2.5.0 - 2026-12-01

Added `notebooklm-ops` (`skills/notebooklm-ops/SKILL.md`), upgraded `/study` to `v2.0.0` (multi-mode + Research Spec gate + narrative report + notes index), and updated `oracle-bootstrap` `.gitignore` provisioning.

- Added `skills/notebooklm-ops/SKILL.md` (with `references/manual-cookie-login.md` and `references/lifecycle-and-studio.md`): explicit NotebookLM (`nlm`) execution guardrails, auth/quota checks, Tier 1–4 permissions, `--new-conversation`, serial 1-UUID queueing, `--timeout 180`, and UTF-8 capture to `ψ/lab/<topic>/notebooklm_runs/`.
- Updated `skills/study/SKILL.md` (`v2.0.0`) and added `skills/study/references/` (`atomic-note-template.md`, `verification-checklist.md`, `notebooklm-manifest-schema.md`): supports `notebooklm`, `open-web`, and `hybrid` modes, Boss-pointed O(1) routing, mandatory Step 0.5 `research-spec.md` gate, anti-bundling micro-queries, narrative `study-report.md` + `index.md` + Obsidian `notes/*.md`, and cold/deterministic verification gates.
- Updated `skills/oracle-bootstrap/SKILL.md`: added `.claude/skills/notebooklm-ops/`, `.claude/skills/study/`, and `.claude/skills/undo-ai/` to Step 4 `.gitignore` template.

## v2.4.0 - 2026-11-28

Added `/study` (`skills/study/SKILL.md`) for Human-in-the-Loop (HITL) iterative study and NotebookLM micro-query extraction.

- Added `skills/study/SKILL.md`: 4-step HITL study cycle (Sensing -> Forge -> Harvest -> Rhythm) with mandatory Decision & Integration Gate and Decision Log Freeze locks, generalized for all consumer repos.

## v2.3.0 - 2026-11-26

Added `maw-register` (`skills/maw-register/SKILL.md`) to register a local Windows Oracle repository into WSL MAW, and added `Aon-city-climate-oracle` to `consumers.json`.

- Added `skills/maw-register/SKILL.md` and `skills/maw-register/scripts/register_oracle.ps1`: creates `/home/sitth/Code/github.com/local/<name>-oracle` symlink in WSL, runs `maw oracle register <name>`, and updates `~/.config/maw/maw.config.json` (`agents` and optional `commands`).
- Updated `consumers.json`: registered `Aon-city-climate-oracle`.

## v2.2.1 - 2026-11-26

Fixed WSL `tmux`/`agy` launch reliability, non-interactive `maw` hangs, and `maw-room` provisioning in `maw-conduct` and `maw-room`.

- Updated `skills/maw-conduct/scripts/dispatch_ticket.ps1`: wrapped WSL execution with `setsid -w` (prevents `maw` `auto-restore` `/dev/tty` hangs), added `$HOME/.local/bin` to `PATH` for native Linux `agy`, switched liveness check to `maw ls -v` to detect live team panes, and abort with `throw` instead of warning when target drops to a raw shell.
- Updated `skills/maw-room/scripts/provision_room.ps1`: added `setsid -w` and `$HOME/.local/bin` to `Invoke-WslBash`, normalized comma-separated `-Members`, passed `--split` to `maw team bring`, and ensured `-Teardown` runs `tmux kill-session` unconditionally after `maw team down`.

## v2.2.0 - 2026-11-25

Added `/undo-ai` (`skills/undo-ai/SKILL.md`) to strip AI writing signs (`WP:AISIGNS`), audit exaggerations and unverified numbers, and rewrite chat output or files into plain, professional English via a fresh general-subagent cold audit.

- Added `skills/undo-ai/SKILL.md`: 3-step Option A workflow (subagent cold audit table -> user confirmation -> plain-English rewrite) covering 8 audit categories (`WP:AISIGNS` + project fact-boundary and redundancy rules).

## v2.1.0 — 2026-10-09

Added MAW Inter-Oracle Shared Skills Suite (`maw-conduct`, `maw-serve`, `maw-doctor`, `maw-room`) enabling symmetric federated orchestration, safe tmux canvas provisioning, and zero-token OS-level waiting.

- Added `skills/maw-conduct/`: Cognitive Orchestrator & 3-Step Escalation (Ask yourself -> Ask a friend -> Tell friends to do their parts), automated WSL ticket dispatch (`dispatch_ticket.ps1`), zero-token OS waiter (`wait_for_inbox.ps1`), and RFC inter-op ticket contract (`interop-contract.md`).
- Added `skills/maw-serve/`: Sovereign Inbound Responder skill with dynamic requester inbox deposits, local outbox archival, and completion wire signaling (`complete_ticket.ps1`).
- Added `skills/maw-doctor/`: Fleet liveness monitoring (`maw oracle ls`, `maw ls -v`), live pane snoop (`maw peek`), and automated trap diagnostics (`scan_fleet.ps1`).
- Added `skills/maw-room/`: Safe 4-step tmux team canvas provisioner avoiding cheatsheet traps (`create` -> `invite` -> `new` -> `bring`) and clean teardown (`provision_room.ps1`).
- Updated `consumers.json`: Registered `creagy-writing` and `Quint-oracle` as consumer repositories.

## v2.0.0 - 2026-10-04

## v1.4.0 - 2026-09-30

Added global agent synchronization to shared-skill-release and registered `Jiu-climate-risk-and-resilience` in `consumers.json`.

- Added `scripts/sync-global-agents.ps1`: copies global agent definitions from `global-agents/` into `$HOME\.claude\agents/`.
- Updated `skills/shared-skill-release/scripts/detect-drift.ps1`: added drift detection between `global-agents/` and `$HOME\.claude\agents/`.
- Updated `skills/shared-skill-release/scripts/propagate.ps1`: added `-SyncGlobalAgents` switch to automatically synchronize global agents during release propagation.
- Updated `skills/shared-skill-release/` (bumped to v1.1.0) and `README.md`: documented global agent synchronization and propagation.
- Updated `consumers.json`: registered `Jiu-climate-risk-and-resilience` as a consumer repository.

## v1.3.0 — 2026-09-21

Added `skills/oracle-bootstrap/` skill and registered `Keth-goverment-agent` in `consumers.json`.

- Added `skills/oracle-bootstrap/SKILL.md`: workflow for provisioning newly awakened Oracle repos with Docker MCP integration, multi-client configurations (Claude Code, Codex, Antigravity), shared skills synchronization, and grounded behavioral rules.
- Updated `consumers.json`: registered `Keth-goverment-agent` as a consumer repository.

## v1.2.5 — 2026-09-29

**Fix**: `skills/writing-th/setup/settings.local.hooks.json` now runs both hook
scripts through `$CLAUDE_PROJECT_DIR`
(`python "$CLAUDE_PROJECT_DIR/.agents/skills/writing-th/scripts/..."`) instead of the
relative `python .agents/skills/writing-th/scripts/...`. With the relative path,
both hooks failed with "can't open file" whenever the session's shell had changed
into a subfolder, because hook commands run from the session's working directory.
Verified in `Arun_Creagy`: from a subfolder working directory the PreToolUse gate
passes and the PostToolUse lint runs and reports violations; a diagnostic run
showed the hook shell is bash with `CLAUDE_PROJECT_DIR` set to the project root.
Projects that already merged the old hooks need to re-run `merge-hooks.ps1` (or
edit the two commands by hand) — hooks are never propagated automatically.

## v1.2.4 — 2026-09-29

**Docs fix, plus the previously untagged `thai-writer` agent commit.**

- `README.md` step 6: document the `.venv` junction that the `.agents\skills\writing-th`
  copy needs. The writing-th hooks run the scripts from that copy, and
  `scripts\_venv.py` looks for `.venv` only next to its own skill folder.
  `sync-skills.ps1` skips `.venv` on purpose, so the copy had no interpreter and
  every hook and lint run failed with "the skill venv is missing", even though the
  venv existed at `.oracle-shared-skills\skills\writing-th\.venv`. The fix is a
  junction from the copy's `.venv` to the shared one (absolute paths). The copy
  stays a real copy; re-running `sync-skills.ps1` does not remove the junction.
- Includes commit `996b19c` ("add thai-writer agent"), which was committed to `main`
  after v1.2.3 but never tagged. No other content change in this release.

## v1.2.3 — 2026-09-25

**Recovery, no new change**: recovered a second orphaned commit
("upgrade writing-th: fix loose argument structure to precisely surface
desired proses", 2026-09-05, made directly against a detached-HEAD
checkout in `Susu_Ocean`) that would have been lost on that project's next
fast-forward during v1.2.2's propagation. Cherry-picked onto `main`
unchanged — improves `th-argument-mapper.md`, `th-editorial-reviewer.md`,
`th-verbalizer.md`, `argument_gate.py`, `warrant_trace.py`, and their test
suite. No relation to v1.2.2's own changes; found only because propagating
v1.2.2 surfaced it the same way v1.2.2 itself surfaced the first orphaned
commit.

## v1.2.2 — 2026-09-25

**Bug fix (writing-th)**: `lint_thai_writing.py`'s STYLE_PACK_TH §7 contrast
check ("ไม่ใช่ [X] แต่ [Y]" / contrastive negative scaffolding, a CRITICAL
DON'T Boss confirmed 2026-08-30) only matched the two-clause `...แต่...`
template within 60 characters. Found via a live CRDB §5.1 draft
(`draft-v2.md`, 2026-09-25) with 5 instances of this already-established
rule violated, none caught by the old regex — all were the standalone
form: a clause negating an alternative reading (`...ไม่ใช่ [NP]`) with no
`แต่` anchor nearby. Added `ไม่ใช่ว่า` (an unambiguous idiom marker) to the
blocking regex outright, and added the bare standalone form as a new
non-blocking `[CONTRAST-STANDALONE]` review item — non-blocking because a
bare `ไม่ใช่ NP` is sometimes plain factual negation and needs human/agent
judgment rather than a mechanical fail.

**Content addition (writing-th)**: recovered a commit made in a parallel
session ("learn writingstyle from 2.3.1 chapter") that had gone orphaned
on a detached-HEAD checkout and would otherwise have been lost on the next
fast-forward. Adds dimension 10, `reader_onboarding_and_transition`, to
`editorial-rubric.md`'s Tier 2 review, and a matching "Mandatory
reader-onboarding bridge" section to `prose-kernel.md` — both require that
prose establish a reader-visible function/problem and why the preceding
artifact can't resolve it alone before introducing an unfamiliar technical
model, framework, or classification.

No interface or CLI change in either fix.

## v1.2.1 — 2026-09-05

**Bug fix**: every `powershell -File ...` invocation documented in
`shared-skill-release`'s SKILL.md, and the two internal script-to-script calls
in `propagate.ps1`, now use `pwsh -File ...` instead. `powershell` resolves to
legacy Windows PowerShell 5.1, which doesn't support `ConvertFrom-Json
-AsHashtable` (used throughout this repo's JSON-merge logic) - it hard-fails
loudly when actually needed. Also removed stray em-dash characters from 4
`.ps1` files (`detect-drift.ps1`, `propagate.ps1`, `release.ps1`,
`merge-hooks.ps1`) - legacy `powershell.exe` misreads non-ASCII bytes without
an explicit encoding, corrupting string literals mid-parse. Found via
`mcp-registry`'s sibling bug in the exact same pattern - fixed there too, in
`~/.claude/skills/mcp-registry/SKILL.md`.

No interface or behavior change - scripts always worked when invoked through a
PowerShell 7 host (e.g. via the `&` call operator from another pwsh session);
this only fixes the documented/scripted `powershell -File` invocation path.

## v1.2.0 — 2026-09-05

**Architecture correction**: `.agents\skills\<name>` was a junction, same as
`.claude\skills\<name>`. Confirmed empirically this breaks Antigravity: with the
junction in place, Codex resolved the 3 skills fine, but Antigravity's skill
scanner showed none of them, while every plain-directory skill in the same
folder showed up correctly for both agents. Since Antigravity and Codex both
read `.agents\skills\`, the fix can't be "give Antigravity a different path" —
it has to be a real directory there, which works for any scanner.

- Added `scripts/sync-skills.ps1` — copies skill folders into a consuming
  project's `.agents\skills\`, replacing any prior junction there.
- `.claude\skills\<name>` is unaffected — still junctioned, still correct
  (Claude Code resolves junctions fine).
- `shared-skill-release`'s `propagate.ps1` now always re-runs `sync-skills.ps1`
  for every consumer project on every release, not conditionally.

Consuming projects need to re-run the migration once: remove the `.agents\skills\*`
junctions, run `scripts/sync-skills.ps1 -ProjectRoot <project>`.

## v1.1.0 — 2026-09-04

Added `skills/shared-skill-release/` — a skill (SKILL.md + 3 PowerShell scripts:
`detect-drift.ps1`, `release.ps1`, `propagate.ps1`) plus a root `consumers.json`
registry, for propagating a validated change made in one consumer project to this
repo and out to every other consumer, without hand-running the git steps. Additive,
backward-compatible — no change to `style-capture` or `writing-th`.

## v1.0.0 — 2026-09-04

Initial canonical baseline. Seeded from `Arun_Creagy`'s `.agents/skills/` copies
(the git-tracked canonical source there — `.claude/skills/` in Arun_Creagy is
gitignored and had drifted stale) and its `.claude/agents/` subagent defs.

- `skills/style-capture/SKILL.md` — 202-line portable version (Claude Code +
  Antigravity/Codex aware).
- `skills/writing-th/` — v6.2.0, Stage 0–6 argument-map pipeline, 17 scripts,
  5 references, 6-file test suite.
- `agents/th-argument-mapper.md`, `agents/th-editorial-reviewer.md`,
  `agents/th-verbalizer.md` — the 3 subagents `writing-th` depends on.

Consuming projects at this version: `Susu_Ocean`, `Arun_Creagy` (both wired via
submodule + junctions, replacing their prior independent, diverged copies).
