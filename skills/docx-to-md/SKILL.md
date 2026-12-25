---
name: docx-to-md
description: >-
  Convert DOCX (Word documents) to clean Markdown (.md) with table support, image extraction, and formatting preservation using Pandoc.
  Use when the user asks to "convert docx to md", "convert word to markdown", "docx to md", "docx to markdown", or "/docx-to-md".
metadata:
  origin: oracle-shared-skills
  installer: project
---

# /docx-to-md — DOCX to Markdown Converter

Convert Microsoft Word (`.docx`) documents into clean GitHub-Flavored Markdown (`.md`) using the system Pandoc CLI (`pandoc.exe`), preserving headings, lists, tables, links, and extracting embedded images into a per-document `<baseName>_media/` folder.

## Usage

### 1. Helper Script (PowerShell)

Run from the project root:

```powershell
pwsh -File .oracle-shared-skills\skills\docx-to-md\scripts\convert-docx-to-md.ps1 -InputPath "path/to/document.docx"
```

With options:

```powershell
pwsh -File .oracle-shared-skills\skills\docx-to-md\scripts\convert-docx-to-md.ps1 `
    -InputPath "reports/annual.docx" `
    -OutputPath "docs/annual.md" `
    -MediaDir "docs/media/annual" `
    -Format "gfm" `
    -TrackChanges "all"
```

Parameters:
- `-InputPath`: source `.docx` path (required).
- `-OutputPath`: output `.md` path (default: next to input with `.md` extension).
- `-MediaDir`: media directory relative to output dir (default: `<baseName>_media`).
- `-NoMedia`: skip extracting embedded images.
- `-Format`: `gfm` (default), `markdown`, `commonmark_x`, `markdown_strict`.
- `-Wrap`: `none` (default), `auto`, `preserve`.
- `-TrackChanges`: `accept` (default), `reject`, `all`.

### 2. Direct Pandoc Command

```powershell
pandoc "document.docx" -f docx -t gfm -o "document.md" --extract-media="document_media" --wrap=none --track-changes=accept
```

### 3. Batch Conversion

```powershell
Get-ChildItem -Path "data/docx" -Filter *.docx | ForEach-Object {
    pwsh -File .oracle-shared-skills\skills\docx-to-md\scripts\convert-docx-to-md.ps1 -InputPath $_.FullName
}
```

## Guardrails

1. **Pandoc required**: must be on `PATH` or at `$env:LOCALAPPDATA\Pandoc\pandoc.exe`.
2. **Comments & Track Changes**: the script warns when `word/comments.xml` is detected inside the `.docx` archive. Use `-TrackChanges all` when preserving revision markup matters; extract comment threads separately if needed.
3. **Table verification**: complex merged cells may render as simplified Markdown grids or raw HTML tables—spot-check against the source `.docx` when accuracy matters.
