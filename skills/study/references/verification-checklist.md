# /study Post-Harvest Verification Checklist

Run both checks before presenting `ψ/lab/<topic>/` outputs as ready for Boss review.

---

## 1. Cold Read-Only Audit (6 Dimensions)

Delegate to a read-only `research` (or `self`) subagent when synthesis spans multiple documents, scoring PASS/FAIL and logging to `ψ/lab/<topic>/verification-audit.md`:

1. **Research Spec Alignment**: Output format, scope boundaries, constraints, and verification method match `research-spec.md`.
2. **Primary-URL Specificity**: Every web citation in `references.md` points to a concrete document/paper/page URL or DOI (zero bare domain homepages like `fao.org`).
3. **Numerical & Scope Grounding**: Every quantitative figure traces directly to a captured `notebooklm_runs/` file, `--verify` script output, or cited URL; conflicting editions or gaps are surfaced transparently in `study-report.md` and `notes/*.md` rather than silently smoothed.
4. **Constraint Compliance**: Extraction obeys serial single-UUID micro-queries and `--new-conversation` isolation; no invented data in Studio prompts.
5. **Obsidian Vault & Narrative Hygiene**: `study-report.md` reads cleanly as cohesive human prose; notes under `ψ/` use `[[wikilinks]]` (never `file:///` links inside vault prose) and clean callout structure.
6. **Cross-File Consistency**: Counts, dates, titles, and note links match across `research-spec.md`, `study-report.md`, `index.md`, `notes/*.md`, and `references.md`.

---

## 2. Deterministic Hygiene Check (`pwsh` / Python)

Verify zero regressions before handoff:

- [ ] All JSON/Markdown files in `ψ/lab/<topic>/` read cleanly as **UTF-8** (no UTF-16LE BOM from `pwsh >`).
- [ ] Every file in `notes/*.md` is listed and linked from `index.md`.
- [ ] Zero `file:///` hyperlinks inside `ψ/lab/<topic>/`, `ψ/lab/<topic>/notes/*.md`, or `ψ/memory/knowledge/` drafts.
- [ ] Zero unresolved `# To do` or `TBD` placeholders left unflagged.
- [ ] No crammed multi-year arrow chains inside Markdown table cells (split cleanly into rows/columns).
- [ ] Zero banned `WP:AISIGNS` filler words (`delve`, `tapestry`, `flagship`, `operationalize`, `underscores`, `testament`, etc.).
