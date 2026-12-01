# NotebookLM CLI (`nlm` v0.15.5) — Lifecycle, Provenance & Studio Reference

## 1. Quick Discovery & Tagging (O(1) Lookup)

```powershell
# Compact list ("ID: Title") without scanning full sources across every notebook
nlm notebook list --title
nlm notebook list --json | Out-File -FilePath "notebooks.json" -Encoding utf8

# Local tag management & smart select (avoid creating duplicate notebooks)
nlm tag list
nlm tag select "<topic keywords>"
nlm tag add <notebook_id> --tags "evergreen,climate" --title "Short Title"
nlm alias list
nlm alias set <alias> <notebook_id>
```

---

## 2. Notebook Creation & Source Ingestion

```powershell
# Create notebook & capture ID cleanly
nlm notebook create "<Title>" --json

# Add approved sources (--wait blocks until NotebookLM finishes indexing)
nlm source add <notebook_id> --url "https://..." --wait --json
nlm source add <notebook_id> --youtube "https://youtu.be/..." --wait --json
nlm source add <notebook_id> --file "path/to/doc.pdf" --wait --json
nlm source add <notebook_id> --text "Verified synthesis note..." --title "[SYNTHESIS] Title" --wait --json
nlm source add <notebook_id> --drive <doc_id> --type doc --wait --json

# Inspect sources & check for crawler-blocked blank pages
nlm source list <notebook_id> --json | Out-File -FilePath "sources.json" -Encoding utf8
nlm source list <notebook_id> --url
nlm source content <source_id> --output "source_text.txt"
nlm source describe <source_id> --json

# Sync Google Drive sources when stale
nlm source stale <notebook_id>
nlm source sync <notebook_id> --confirm
```

---

## 3. Built-In Web/Drive Research (`nlm research`)

```powershell
# Start research (~30s fast / ~5min deep web only) without auto-importing
nlm research start "<query>" --notebook-id <notebook_id> --mode fast
nlm research start "<query>" --title "<Draft Title>" --mode deep

# Check status and inspect candidate URLs before importing
nlm research status <notebook_id> --max-wait 0 --full

# Import ONLY screened indices (or cited sources)
nlm research import <notebook_id> <task_id> --indices 0,2,5 --timeout 600
nlm research import <notebook_id> <task_id> --cited-only --timeout 600
```

---

## 4. Studio Learning Artifacts & Downloads (Tier 3)

Always run `nlm usage --json` first, and include the grounding anchor in every custom prompt/focus:
> `Use only uploaded sources. Do not invent statistics, quotes, or examples not in the sources.`

### Tier 3A — Lightweight Study Artifacts
```powershell
nlm report create <notebook_id> --format "Study Guide" --confirm
nlm report create <notebook_id> --format "Briefing Doc" --confirm
nlm report create <notebook_id> --format Interactive --prompt "Lesson goal... Use only uploaded sources. Do not invent statistics, quotes, or examples not in the sources." --confirm
nlm mindmap create <notebook_id> --title "Topic Map" --confirm
nlm quiz create <notebook_id> --count 5 --difficulty 3 --focus "Core mechanisms. Use only uploaded sources. Do not invent statistics, quotes, or examples not in the sources." --confirm
nlm flashcards create <notebook_id> --difficulty medium --focus "Key terms. Use only uploaded sources. Do not invent statistics, quotes, or examples not in the sources." --confirm
nlm data-table create <notebook_id> "Extract schema columns: Metric | Value | Unit | Year | Source. Use only uploaded sources. Do not invent statistics, quotes, or examples not in the sources." --confirm
```

### Tier 3B — Heavy / Media Artifacts (Explicit Boss Confirmation Required)
```powershell
nlm audio create <notebook_id> --format brief --focus "Key takeaways. Use only uploaded sources. Do not invent statistics, quotes, or examples not in the sources." --confirm
nlm slides create <notebook_id> --format detailed_deck --length short --confirm
nlm infographic create <notebook_id> --orientation landscape --detail standard --confirm
```

### Status & Download
```powershell
nlm studio status <notebook_id> --full
nlm download report <notebook_id> --id <artifact_id> --output "report.md"
nlm download mind-map <notebook_id> --id <artifact_id> --output "mindmap.txt"
nlm download quiz <notebook_id> --id <artifact_id> --format markdown --output "quiz.md"
nlm download flashcards <notebook_id> --id <artifact_id> --format markdown --output "flashcards.md"
nlm download data-table <notebook_id> --id <artifact_id> --output "table.csv"
nlm download audio <notebook_id> --id <artifact_id> --output "audio.m4a"
```
