# /study Templates — Research Spec, Study Report, Notes Index & Atomic Notes

Use these templates inside `ψ/lab/<topic>/` so the study scope is explicit up front, the primary report reads naturally for humans, and atomic notes stay navigable.

---

## 1. Research Spec (`ψ/lab/<topic>/research-spec.md`)

```markdown
# Research Spec: <Topic Title>

**Topic Slug**: `<topic>`
**Mode**: notebooklm | open-web | hybrid
**Notebook ID**: `<uuid or N/A>`
**Confirmed By**: Boss
**Date**: YYYY-MM-DD

## Output
- **Primary Deliverable**: Narrative `study-report.md` (+ `index.md` & `notes/*.md` when atomic notes are requested)
- **Audience & Tone**: <e.g., Executive synthesis / technical working brief>

## Scope
- **Core Questions**:
  1. <Question 1>
  2. <Question 2>
- **Included**: <Documents, years, geographies, methodologies>
- **Excluded**: <Explicit boundaries out of scope>

## Constraints
- **Source & Mode Rules**: <Pinned notebook UUIDs, primary-URL web ceiling, excluded sources>
- **Capture & Isolation**: Serial 1-UUID `--new-conversation` queries into `notebooklm_runs/` (if NotebookLM)

## Verification Method
- <e.g., Cold read-only audit against primary URLs / captured JSONs, deterministic hygiene script, `--verify` data check>
```

---

## 2. Narrative Study Report (`ψ/lab/<topic>/study-report.md`)

```markdown
# <Topic Title>

**Mode**: notebooklm | open-web | hybrid  
**Spec**: `[[research-spec]]`  
**Notes Overview**: `[[index]]`  
**Last Updated**: YYYY-MM-DD

## Executive Overview
<2–4 clear paragraphs giving the main synthesis, core mechanism, and practical takeaways in plain prose.>

## 1. <Theme / Pillar Aligned to Research Spec>
<Narrative synthesis grounded in primary sources with inline citations (`SRC-01`, p. X or `[Title](URL)`). Preserve conflicting figures or editions explicitly in context rather than smoothing them.>

## 2. <Theme / Pillar 2>
<Narrative synthesis...>

## Methodological Caveats & Open Gaps
- <Unavailable/corrupted sources, missing companion datasets, conflicting baselines, or any specific PDF page/table requiring human visual verification.>

## Sources Cited
- See `[[references]]` and `[[index]]` for full source anchors and atomic concept notes.
```

---

## 3. Notes Overview Index (`ψ/lab/<topic>/index.md`)

```markdown
# Notes Index: <Topic Title>

Overview of atomic concept notes supporting `[[study-report]]`.

## Reading Path
1. [[notes/<foundation-slug>|<Title>]] — <1-line takeaway covering core definition/framework>
2. [[notes/<mechanism-slug>|<Title>]] — <1-line takeaway covering key mechanism/evidence>
3. [[notes/<application-slug>|<Title>]] — <1-line takeaway covering limits/implementation>

## Notes by Theme
### <Theme A>
- [[notes/<slug>|<Title>]] — <Brief note description & primary source code>
```

---

## 4. Obsidian Atomic Note (`ψ/lab/<topic>/notes/<slug>.md`)

```markdown
---
topic: <topic-slug>
status: draft
sources:
  - <source_id or citation key>
---

# <Concise Concept / Claim Title>

> [!summary]
> <1–3 sentence plain-language core mechanism or finding.>

## Mechanism & Evidence
- <Fact/parameter with exact citation: source, page/table, or URL>

> [!note] Counter-Evidence, Limits & Scope Conditions
> <Where this breaks down, conflicting editions, or missing boundary data.>

## Related
- [[index]]
- [[<related-note-slug>]]
```
