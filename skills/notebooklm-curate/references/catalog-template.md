# Per-Oracle Notebook Catalog Template (`ψ/memory/knowledge/<prefix>-notebook-catalog.md`)

Each specialist Oracle maintains its own domain-prefixed catalog(s) in `ψ/memory/knowledge/<prefix>-notebook-catalog.md`, where `<prefix>` is one or more hyphenated words (for example, `marine-acoustics-notebook-catalog.md` or `climate-risk-notebook-catalog.md`).

Other Oracles do not read or manage another Oracle's notebooks directly. They send domain inquiries to the specialist Oracle, which routes via its local catalog in O(1).

```markdown
---
tags: [<domain-prefix>, notebooklm, catalog]
---

# <Domain> NotebookLM Routing Catalog

- **Owner Oracle**: `<Oracle Name>`
- **Last Synced**: `YYYY-MM-DD`
- **Soft Cap**: 20–30 sources per notebook

## Routing Table

| Alias | Notebook Title | UUID | Tags | Sources | Use When Asking About | Do Not Use For |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `<alias>` | `<Title>` | `<uuid>` | `<tags>` | `<N>` | `<questions this notebook answers>` | `<common false-positive topics>` |

## Source Inventory by Notebook

### `<Title>` (`<alias>` / `<uuid>`)
- `[pdf]` `<Source Title>` (`<source_uuid>`)
- `[web_page]` `<Source Title>` (`<source_uuid>`)
```
