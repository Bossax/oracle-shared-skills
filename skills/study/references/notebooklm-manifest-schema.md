# NotebookLM Provenance Manifest Schema

Optional minimal manifest stored inside `ψ/lab/<topic>/` when tracking multi-source notebooks (compatible with manual notebooks today and `notebooklm-curate` in Phase 2).

---

## 1. `notebooklm.config.json`

```json
{
  "topic": "bma-climate-plan",
  "notebook_id": "41b24510-8a35-4d5e-9858-c362adf9b0e3",
  "alias": "bma-climate",
  "tags": ["project:bma", "evergreen"],
  "default_timeout": 180,
  "updated_at": "2026-12-01"
}
```

---

## 2. `source-register.csv`

Keep one row per source so local files, live URLs, and NotebookLM UUIDs never drift apart:

```csv
local_id,nlm_source_id,source_type,title,origin_uri_or_path,sha256,status,notes
SRC-01,11a228e1-7073-4e93-b306-db150f0e3a15,pdf,BMA Master Plan 2024,D:\BMA\MasterPlan.pdf,e3b0c44...,indexed,Heavy Thai PDF - use timeout 180
SRC-02,0bc4f075-947a-48bb-bfae-b370b8b34a24,url,Official Adaptation Portal,https://example.go.th/plan/doc.pdf,,indexed,Verified non-empty via nlm source content
```
