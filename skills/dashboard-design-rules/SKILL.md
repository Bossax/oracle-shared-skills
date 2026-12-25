---
name: dashboard-design-rules
description: Personal, project-agnostic UI/UX, layout, table, map, language, and sponsor-changelog rules for building or redesigning public-facing dashboards and data apps. Load on demand before creating or modifying dashboard UI, landing pages, maps, tables, KPI strips, or sponsor-facing changelogs. Always pair with the project's local DESIGN.md when present.
---

# Dashboard Design Rules (Generic)

Apply these rules whenever designing, redesigning, or reviewing a public-facing dashboard or data app. These rules cover **reusable craft and presentation only** — product identity, brand tokens, taxonomy, and domain rules live in each project's own `DESIGN.md`.

## 0. Pair With Product `DESIGN.md`
- Before writing UI code, check the app folder for a local `DESIGN.md`. If one exists, read it and apply both this skill (generic craft) and `DESIGN.md` (product identity).
- If a product `DESIGN.md` explicitly overrides a rule here, follow the product `DESIGN.md`.

## 1. Header & Chrome
- **Do** keep the main header banner evergreen: product title and owner/organization only.
- **Do not** show version numbers or last-updated dates in the hero header banner.
- **Do** choose clean, legible typography sized generously for both desktop viewing and live presentations.

## 2. Landing Page & Orientation
- **Do** open with a plain-language *"What is [Product]?"* guide written for a first-time, non-technical reader.
- **Do** spell out the full name of the primary index/product on first mention.
- **Do** include a dedicated, plain-language **indicator definitions** section so readers know what every metric means before opening data views.
- **Do** use **full-width horizontal cards** for narrative sections instead of squeezing explanations into narrow vertical columns.
- **Do** place peer component/sub-index cards side by side, with any combined framework/summary card spanning full width directly underneath.

## 3. Tables, Lists & Category Badges
- **Do** use **structured tables** instead of prose bullets when comparing items, categories, options, or available indicators.
- **Do** size column widths to fit their content (`table-layout: auto`; compact `nowrap` widths on short labels/badges/flags; generous width on descriptive text) so values stay readable without forced horizontal scrolling.
- **Do** use **consistent colored icon pills/badges** to distinguish recurring categories across pages.
- **Do not** repeat categories as stacked bordered boxes.
- **Do** omit secondary metadata columns (such as source agency or internal lineage) from general overview tables; keep them in Methodology.

## 4. KPIs, Maps & Missing Data
- **Do** keep KPI summary strips minimal; drop redundant count cards (e.g., "number of affected areas") that crowd the row or truncate neighboring labels.
- **Do** set default overview map zoom to frame the **entire target geography** on load.
- **Do** auto-center and zoom detail/drill-down maps to the selected sub-region's bounding box.
- **Do** visually distinguish **missing data / no record** from **recorded `0`**, and display a short plain-language legend + notation explaining the difference on every data page.

## 5. User-Facing Language & Jargon
- **Do** write UI copy in the audience's primary language (e.g., Thai-first for Thai public/government stakeholders).
- **Do not** append English translations in parentheses on labels, tabs, tooltips, or legends (exceptions: full product name on first mention, or unavoidable standard acronyms).
- **Do** spell out unfamiliar acronyms in the primary language on general-user pages.
- **Do** replace internal/bureaucratic mechanism names with plain user-facing terms. When displaying a proxy metric, mark it with `*` and add a concise footnote explaining it is a proxy.

## 6. Navigation & Implementation Simplicity
- **Do** organize tabs by **user task or spatial/analytical resolution**, not internal data pipeline lineage.
- **Do** place **Methodology** as the last tab.
- **Do** reuse existing helpers and native framework widgets before creating new wrapper modules, theme files, or custom HTML components.
- **Do** verify absolute terminology bans with a small automated script/assertion instead of relying on memory alone.

## 7. Sponsor Changelogs & Editorial Control
- **Do** write sponsor-facing changelogs strictly around user functions, layout, readability, and data presentation.
- **Do not** mention script names, file paths, code identifiers, CSS/HTML tokens, or internal test assertions in sponsor changelogs.
- **Do not** alter sections the user has manually edited or locked without explicit permission.
