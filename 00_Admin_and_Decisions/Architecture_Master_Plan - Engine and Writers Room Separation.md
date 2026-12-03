---
fileClass: DesignIdea
type: design-idea
status: decided
bookmark: draft
created: 2026-12-02
tags: [admin, vault-architecture, migration]
aliases: [Vault Migration Master Plan, Schema and Narrative Separation Plan]
---

# Vault Architecture Migration: Separating Ontology Engine from Book Development

## High-Level Intent
- **Separation of Concerns:** Separate the rigorous, formal engineering of the Interdisciplinary Harm Ontology (the "Engine") from book development (outlines, chapters, characters, chronology, case studies, and the Writer's Room sandbox).
- **Co-evolution:** Keep both hemispheres in a single Obsidian vault so they continuously inform each other (ontology informs narrative scenarios; narrative cases test the ontology).
- **Time-Versioned Ontology Releases:** One active release line (`v0.03.01`), with immutable dated snapshots when a release closes, so historical models and schema-vocabulary layers remain intact and referenceable. `v3.1` is a direction label from the November schema work, **not** a second release branch; see the version reconciliation section below.

## What This Will Enable
1. **Frictionless Engineering:** A dedicated zone (`01_Harm_Ontology_Engine/`) for TTL files, SHACL shapes, SKOS catalogs (`hovoc:`), formal decisions, and structured ontology testing laboratories.
2. **Unified Book Development:** A dedicated space (`02_Book_Development/`) housing structured manuscript work and the Writer's Room sandbox as siblings — outlines, chapters, characters, worldbuilding, chronology, case studies, and exploratory writing exercises/prose fragments that aren't yet formal chapters.
3. **Structured Intake & Resources:** A clean capture point (`03_Ideas_and_Inquiries/`) for raw braindumps, and `04_Resources/` for external reference material.

---

## Target Vault Tree Structure (Complete & Comprehensive End State)

```text
📂 00_Admin_and_Decisions/
│   📂 Admin/
│   📂 FileClasses/                       <— (FileClass definitions for Idea, Inquiry, DesignIdea, etc.)
│   📂 Templates/                         <— (Note templates for Design Idea, Braindump, Inquiry, etc.)
│   └── Decisions_Log.md                  <— (Centralized settled decisions log)
│
📂 01_Harm_Ontology_Engine/
│   ├── 📂 v0.01.00/                      <— (FROZEN ARCHIVE: the v1.0 line; all early testing ran on it. No new work)
│   │   ├── 📂 01_Core_Model/             <— (Compendium, Meta-Category V crosswalk)
│   │   ├── 📂 05_Schema_and_Technical/   <— (v1.0.3 TTL, pre-repair original, inventory + validator, migration plan)
│   │   └── 📂 06_Testing_and_Stress_Tests/ <— (Nonce experiments: protocols, results, TTL variants)
│   │       ├── 📂 01_Test_Proposals_and_Plans/
│   │       ├── 📂 02_Test_Results_and_Runlogs/
│   │       └── 📂 03_Test_Corpus_and_Artifacts/
│   📂 v0.03.01/                          <— (Active line. v3.1 is a retired label, not a second branch)
│   │   ├── 📂 00_Methods/                <— (Techniques, procedures, and skill development e.g., "Council of Experts", rich narrative gathering)
│   │   ├── 📂 00_Design_Notes/           <— (Design guide, design notes Part 1 and Part 2, open design questions)
│   │   ├── 📂 01_Core_Model/             <— (Factors, CausalRoles, Effects, Chains, AffectedEntities)
│   │   ├── 📂 02_Judging_Layer/          <— (Assessments, HarmDeterminations, Horizons, Standards)
│   │   ├── 📂 03_Perspectives_and_Catalogs/<— (PerspectiveTypes, Council Schemes, hovoc: Vocabularies, PerspectiveStructure generations)
│   │   ├── 📂 04_Remedies_and_Procedures/  <— (AssessmentProcedure, Remedies, Enforcement, Obligations)
│   │   ├── 📂 05_Schema_and_Technical/   <— (TTL files, SHACL shapes, DUL mappings, migration plans, _Superseded_v3_Drafts/, _Scripts/)
│   │   └── 📂 06_Testing_and_Stress_Tests/ <— (Ontology testing laboratory)
│   │       ├── 📂 01_Test_Proposals_and_Plans/     <— (Planned test suites, competency questions)
│   │       ├── 📂 02_Test_Results_and_Runlogs/     <— (Completed test runs, gap analyses; _Legacy/)
│   │       └── 📂 03_Test_Corpus_and_Artifacts/    <— (Poems, news articles, historical accounts, post-mortem cases, v3 toy ledgers)
│   └── _Harm Ontology Bookmark Index.md
│
📂 02_Book_Development/
│   📂 The_Writers_Room/                  <— (Creative sandbox: writing exercises, prose fragments, exploratory drafts)
│   │   └── 📂 Exploratory_Essays/        <— (Care essays, architectural prose, scene experiments)
│   📂 Outlines_and_Structure/            <— (Root pages, chapter mappings, pitch docs)
│   📂 Chapters/                          <— (Official technical and popularized book chapters)
│   📂 Characters/                        <— (Character profiles, actor sheets, development arcs)
│   📂 Worldbuilding/                     <— (World settings, lore, systems context)
│   📂 Chronology_and_Timelines/          <— (Historical timelines, event sequencing)
│   └── Case_Studies_and_Scenarios/       <— (Airlines, nuclear safety, AI governance toy cases)
│
📂 03_Ideas_and_Inquiries/
│   📂 Braindumps/                        <— (Raw dictations & unrefined voice notes)
│   📂 Inquiries/                         <— (Bookmarked conversation branch points)
│   └── Unfiled_Ideas/                    <— (Harvested seeds waiting for graduation)
│
📂 04_Resources/                          <— (External PDFs, EPUBs, reference material)
│
📂 copilot/                               <— (SYSTEM MANAGED — DO NOT RELOCATE)
│   ├── 📂 projects/                      <— (Copilot projects workspace)
│   ├── 📂 copilot-conversations/         <— (Auto-saved chat transcripts)
│   └── 📂 skills/                        <— (Copilot skills: harm-ontology-gap-analyst, etc.)
│
📂 .claude/                               <— (SYSTEM MANAGED — DO NOT RELOCATE)
│   └── 📂 skills/                        <— (Claude agent tooling & skill instructions)
│
📂 .obsidian/                             <— (SYSTEM MANAGED — DO NOT RELOCATE)
│   └── (Core app settings, community plugins, hotkeys)
│
├── CLAUDE.md                             <— (General agent instructions & vault guidelines)
└── Interdisciplinary Harm Ontology.ttl   <— (Master TTL file)
```

---

## Version Reconciliation: `v0.03.01` vs `v3.1` (evidence gathered 2026-12-02)

**Finding: there is one active line, not two.** `Harm Ontology v0.03.01/` is the live, documented folder. `v3.1` is a direction label carried by a handful of older (November 22 and earlier) notes. **No `v3.1_Current/` folder exists in the vault today** — it only existed in this plan's proposed tree.

| Signal | `v0.03.01` | `v3.1` |
|---|---|---|
| Newest file | `Harm Ontology v0.03.01 Draft Model.md` — written 2026-12-02 14:18, body revised 2026-11-26, status Proposed | No folder. Newest v3.1-named note is `Harm Ontology v3.1 - Skeleton Schema (proposed).md` — 2026-11-22 |
| Master index | `_Harm Ontology v0.03.01 Bookmark Index.md` — 2026-12-01, `status: current` | Root `_Harm Ontology Bookmark Index.md` — last modified 2026-11-22, `status: developing` |
| Roadmap / ledger | `Harm Ontology v3.1 — Feature Roadmap and Change Ledger.md` **already sits inside** `Harm Ontology v0.03.01/`; the v0.03.01 index says its items were "Inherited from v3.1; new v0.03.01 items should be added here" | — |
| Old naming | Root `_Harm Ontology v0.03.1 Bookmark Index.md` is only a redirect stub to the v0.03.01 index | — |

### Proposed merge rule (relocation + labelling only; no content merged)
1. **One version folder:** `01_Harm_Ontology_Engine/v0.03.01/` with the layer subfolders, the testing laboratory, and the new `00_Methods/`. `v3.1_Current/` is removed from the tree.
2. **v3.1-named artifacts do not get a branch.** They land by type:
   - `Harm Ontology v3.1 — Feature Roadmap and Change Ledger.md` → `_Indexes_and_Ledgers/` (it is a ledger spanning all layers, not schema output). Rename to `v0.03.01 — Feature Roadmap and Change Ledger` and keep `Harm Ontology v3.1 Roadmap` as an alias so existing links resolve.
   - v3 schema drafts — `Harm Ontology v3 - Draft Structure.md`, `… (rev 2026-11-20).md`, `Harm Ontology v3.1 - Skeleton Schema (proposed).md`, `Harm Ontology v3 Harm Assessment Schema Extensions (Proposed).md`, `Harm Ontology v3 Provisional Release Brief.md`, `Harm Ontology v3 Three-Layer Mini Example Brief.md` → `v0.03.01/05_Schema_and_Technical/_Superseded_v3_Drafts/`. Kept, clearly marked, never mixed into live schema.
   - `Harm Ontology v3 Test Summary.md` → `v0.03.01/06_Testing_and_Stress_Tests/02_Test_Results_and_Runlogs/_Legacy/`.
   - `Harm Ontology v3 Design Notes - Assessment Architecture and Core Realizations.md` → held for review (discrepancy b below).
   - PerspectiveStructure family → `v0.03.01/03_Perspectives_and_Catalogs/PerspectiveStructure/`: `PerspectiveStructure 0.01.md`, `PerspectiveStructure Proposal Draft 3.1.md` (the index calls this **0.02**, not 3.1), and `Handoff - PerspectiveStructure 0.02.md` side by side as generations.

### Resolved 2026-12-02 (author decisions)
- **a. PerspectiveStructure generations coexist.** Both keep their content; they are renamed by generation, not by number:
  - `PerspectiveStructure 0.01.md` → **`PerspectiveStructure (original).md`**
  - `PerspectiveStructure Proposal Draft 3.1.md` → **`PerspectiveStructure (revised).md`**
  - Aliases carry the old names (`PerspectiveStructure 0.01`, `PerspectiveStructure Proposal Draft 3.1`, `PerspectiveStructure 0.02`) so every existing link, including the decisions-log citations of 2026-11-17, still resolves.
  - The seven `v-0.01 *Council Review of - PerspectiveStructure 0.01` files keep their filenames: they are dated records of what was reviewed, and their target link resolves through the alias.
  - **Convention:** "(original)" and "(revised)" are labels for two generations. When a third appears, switch all three to dated names rather than "(latest)", so the sequence cannot be misread.
- **b. The two design notes are different content; both are kept.** Cross-checked 2026-12-02: `Harm Ontology v3 Design Notes - Assessment Architecture and Core Realizations.md` (sessions 2026-11-22 to 11-23) covers the ontology's role, the PerspectiveType/Specification split and assessment structure. `Harm Ontology v0.03.01 Design Notes - Harmfulness, Imagined Harm and Causal Chains.md` (session 2026-11-23) covers the temporal split, AssessedImaginedHarm, grounding and causal chains. No section overlaps. Retitled:
  - `Harm Ontology v0.03.01 Design Notes - Part 1 - Assessment Architecture and Core Realizations.md`
  - `Harm Ontology v0.03.01 Design Notes - Part 2 - Harmfulness, Imagined Harm and Causal Chains.md`
  - Both H1 headings change from "Harm Ontology v3 Design Notes" to "Harm Ontology v0.03.01 Design Notes — Part 1/2". `canonical_id` values stay unchanged (they are referenced by ledger rows); only filename, H1 and aliases change.
- **c. Roadmap renamed.** `Harm Ontology v3.1 — Feature Roadmap and Change Ledger.md` → **`v0.03.01 — Feature Roadmap and Change Ledger.md`**, aliases `Harm Ontology v3.1 — Feature Roadmap and Change Ledger`, `Harm Ontology v3.1 Roadmap`, `Schema Change Ledger`, `Feature Roadmap`.
- **d. `v1.0` is a separate, frozen release.** See `v0.01.00/` below. It is the version all early testing ran on (confirmed: the nonce tests record `ontology_tested: "Interdisciplinary Harm Ontology v1.ttl (version 1.0.3)"`), so its test material is archived with it, not mixed into `v0.03.01/06_…`.
- **e. Deferred.** The exact group-to-file landing inside `01_Core_Model` / `02_Judging_Layer` / `03_Perspectives_and_Catalogs` is checked against the notes **after** the move, in the Phase 5 link-integrity pass, when the index and backlinks can be seen together. The move only guarantees the correct version folder; the layer choice stays revisable without rewriting links.

### Rename set (executed in Phase 4; no file is renamed before sign-off)
| Current name | New name | Alias to keep |
|---|---|---|
| `PerspectiveStructure 0.01.md` | `PerspectiveStructure (original).md` | `PerspectiveStructure 0.01` |
| `PerspectiveStructure Proposal Draft 3.1.md` | `PerspectiveStructure (revised).md` | `PerspectiveStructure Proposal Draft 3.1`; `PerspectiveStructure 0.02` |
| `Handoff - PerspectiveStructure 0.02.md` | `Handoff - PerspectiveStructure (revised).md` | `Handoff - PerspectiveStructure 0.02` |
| `Harm Ontology v3 Design Notes - Assessment Architecture and Core Realizations.md` | `Harm Ontology v0.03.01 Design Notes - Part 1 - Assessment Architecture and Core Realizations.md` | old title; `HO design notes part 1` |
| `Harm Ontology v0.03.01 Design Notes - Harmfulness, Imagined Harm and Causal Chains.md` | `Harm Ontology v0.03.01 Design Notes - Part 2 - Harmfulness, Imagined Harm and Causal Chains.md` | old title; `HO design notes part 2` |
| `Harm Ontology v3.1 — Feature Roadmap and Change Ledger.md` | `v0.03.01 — Feature Roadmap and Change Ledger.md` | `Harm Ontology v3.1 Roadmap`; `Schema Change Ledger` |
| `Interdisciplinary Harm Ontology v1.ttl` | `Interdisciplinary Harm Ontology v1.0.3.ttl` | (non-note; rewrite script and README paths) |
| `Interdisciplinary Harm Ontology.ttl` (vault root, 2026-11-14) | `_Pre_Repair/Interdisciplinary Harm Ontology v1.0 (original prefixes).ttl` | — |

**Why aliases, not just renames:** Obsidian resolves `[[Old Name]]` through frontmatter aliases, so historical notes and log entries keep working without editing every citation. Aliases are added in the same edit as the rename.


### C2. `Harm Ontology/` root files (37) — grouped destinations
| Group | Files | Destination |
|---|---|---|
| Layer series HO-I / HO-II / HO-III | `HO-I.a`–`HO-I.c`, `HO-II.a`–`HO-II.e`, `HO-II.d.3`, `HO-III.a`, `HO-III.b`, `HO-006`, `HO-premise No Intrinsic Harmfulness` | Split by layer: HO-I → `01_Core_Model/`; HO-II → `02_Judging_Layer/`; HO-III + crosswalks → `03_Perspectives_and_Catalogs/` |
| Framing essays | `HO-000`, `HO-001`, `HO-002`, `HO-002.a`, `HO-003`, `HO-004`, `HO-005`, `Classes and Concepts - How Elements Are Represented` | `01_Core_Model/` (HO-002 / HO-002.a also seed `00_Methods/`, see charter) |
| Perspective / council material | `PerspectiveStructure 0.01`, `PerspectiveStructure Proposal Draft 3.1`, seven `v-0.01 *Council Review of - PerspectiveStructure 0.01` files, `HO-II.d.3 Hub and Spoke Pattern`, `Vocabulary Crosswalk`, `Integral Altitude Scale`, `Harm Ontology - Explanations from 2026-11-19 (Agents and Instance Properties)` | `03_Perspectives_and_Catalogs/` (+ `PerspectiveStructure/` and `Council_Reviews/` subfolders) |
| v3-lineage drafts | see merge rule item 2 | `05_Schema_and_Technical/_Superseded_v3_Drafts/` or `06_Testing…/02_…/_Legacy/` |
| Old indexes | `_Harm Ontology Bookmark Index.md`, `_Harm Ontology v0.03.1 Bookmark Index.md` | Retire as redirect stubs pointing at `v0.03.01/_Harm Ontology v0.03.01 Bookmark Index.md` (keep filenames so old links resolve) |

---

## `00_Methods/` — charter and seed list

**Purpose:** how the work is done, not what the model says. Techniques, methods, procedures, and skill development: seating and briefing a "council of experts", synthesising council reviews, gathering rich narrative content, extracting cases from news/history, designing stress tests and competency-question matrices, and AI collaboration patterns.

**Boundary rules (so Methods does not compete with Sessions or Results):**
- A **method note** states repeatable steps, inputs, outputs, and pass criteria. It lives in `00_Methods/`.
- A **session note** records one run or one conversation, including its reasoning. It lives in `00_Admin_and_Decisions/Admin/Sessions/` (Table C convention).
- A **result note** records output — reviews, runlogs, gap tables. It lives in `06_Testing_and_Stress_Tests/02_Test_Results_and_Runlogs/`.
- Methods are linked from the sessions that used them; sessions are not copied into Methods.

**Seed candidates:**
| Source | Content | Action |
|---|---|---|
| `Process Working with AI LLM - Problems and Fixes.md` (vault root) | AI collaboration procedure | Move here instead of `00_Admin_and_Decisions/Admin/` |
| `HO-002 Ontology Stress-Test Suite.md`, `HO-002.a Assessment-Everywhere Test Strategy.md` (in the `Harm Ontology/` root) | Test method and competency-question strategy | Copy the method text here as a Methods note; originals stay with the core model |
| `Harm Categories Causal Chain Methodology Part 1–4` | Causal-chain construction method, currently marked Scratch | Review: promote the repeatable procedure to `00_Methods/`, keep the scratch reasoning in `01_Core_Model/` |
| `2026-11-20 Harm Ontology Sample Review and Methodology` (session) | Council review procedure | Stays in Sessions; extract a stable method note here |
| `Perspective Scopes/` runs (nine files) | Council seating and scope-derivation practice | Sessions and results stay in `03`/`06`; the seating procedure becomes a Methods note |

---

## Migration Principle & Best Practice Rule
> **"Content Moves, Systems Stay."**
> 
> * **Rule 1 (User & Author Content):** All markdown notes, TTL schemas, resources, and human-authored artifacts are migrated into the new semantic hemispheres (`01_Harm_Ontology_Engine`, `02_Book_Development`, `03_Ideas_and_Inquiries`, `04_Resources`).
> * **Rule 2 (System, Plugin & AI Folders):** System-managed directories (`.obsidian/`, `.claude/`, `copilot/`, `.copilot/`, `.agents/`, `.opencode/`) stay **at the vault root and are never relocated or restructured**. If a file inside one of those directories is identified in the Phase 1 dependency inventory as containing a stale vault-content path, patch only that specific string in place and record the edit in the dependency inventory. No other files inside those directories are touched.

---

## Narrative Migration Plan

### Phase 1: The Dependency Discovery & Inventory (Pre-Flight Audit)
- **Two distinct inventories are required (do not confuse them):**
  1. **Dependency Inventory** — every file that *contains a stale path string* (hooks, rules, `.base` filters, plugin configs, canvas JSON, prose backticks).
  2. **Relocation Manifest** — every file that *physically moves*, with its exact old path and proposed new path (below).
- Run comprehensive grep scans across all `.md`, `.ps1`, `.json`, `.base`, and `.canvas` files for old path strings.
- **Known Pre-Flight Dependencies (Discovered via initial grep):**
  1. **Master Instruction / Rules:** `CLAUDE.md` and `.claude/rules/*.md` reference `02_Ideas Topics Concepts/`.
  2. **Automation Hooks:** `.claude/hooks/unfiled-check.ps1` has a hardcoded path navigation (`..\..\02_Ideas Topics Concepts`).
  3. **Obsidian Bases:** `01_Core Compass - Vision, Questions, Frameworks/CoreCompass Status.base` uses `file.inFolder("01_Core Compass - Vision, Questions, Frameworks")`; `02_Ideas Topics Concepts/Global Structural Harm/GSH Status.base` uses `file.inFolder("02_Ideas Topics Concepts/Global Structural Harm")`.
  4. **Handoffs & Guides:** `03_The Writer's Room/Handoff - Harm Ontology.md` and related notes cite relative paths to ontology directories.
  5. **Copilot skill docs** (`copilot/skills/obsidian-bases/SKILL.md`, `references/EXAMPLES.md`) and Copilot's bundled `main.js` contain generic `file.inFolder("Daily Notes")` examples — these are documentation/vendor copies, not vault-path references; leave them alone unless an actual vault path is present.
- Materialize the row-per-file version of the manifest from the rules below (read-only) and review it.
- **Sign-off gate:** no path string is edited and no file is moved until the author approves both inventories.

### Relocation Manifest (Proposed — review before execution)

**How to read this:** every content file is covered either by an explicit per-file row or by a pattern rule in the bucket table. The machine-materialized, one-row-per-file expansion of these rules is generated as a separate planning artifact during Phase 1; it changes no files by itself.

**A. Top-level roots**

| Current path | Proposed destination | Status |
|---|---|---|
| `00_Claude_Admin/` | Merge into `00_Admin_and_Decisions/` (`FileClasses/`, `Templates/`, `Admin/`, `Admin/Tasks/`; Nexus imports → `04_Resources/Imported_Attachments/` and `03_Ideas_and_Inquiries/Inquiries/`) | Proposed |
| `01_Core Compass - Vision, Questions, Frameworks/` | `02_Book_Development/Outlines_and_Structure/Core_Compass/` (update its `.base` filter) | Proposed |
| `02_Ideas Topics Concepts/` | **Split** — see bucket table B and grouped table C2 | Proposed |
| `03_The Writer's Room/` | **Split per file** — see explicit table C. Sandbox remainder consolidates into `02_Book_Development/The_Writers_Room/`; ontology/project artifacts go to the engine; the old folder itself dissolves | Proposed |
| `04_Outline/` | `02_Book_Development/Outlines_and_Structure/` | Clear |
| `05_Manuscript/` | `02_Book_Development/Chapters/` | Clear |
| `06_Worldbuilding/` | `02_Book_Development/Worldbuilding/` | Clear |
| `07_Characters/` | `02_Book_Development/Characters/` | Clear |
| `08_Resources/` | `04_Resources/` (retain any internal subfolders) | Clear |
| `99_Imported Chat Test/` | `03_Ideas_and_Inquiries/Inquiries/Imported_Chat_Tests/` (or delete if confirmed test junk) | Needs decision |
| `00_Admin_and_Decisions/` | Stays; existing master plan and decisions log remain in place | Clear |
| `.obsidian/`, `.claude/`, `.copilot/`, `copilot/`, `.agents/`, `.opencode/`, `.trash/`, `.git/` | **Stay at vault root — never relocated or restructured** (Rule 2) | Fixed |

**B. `02_Ideas Topics Concepts/` bucket rules** (counts from the current scan)

| Current subpath (file count) | Proposed destination | Confidence |
|---|---|---|
| `Harm Ontology/` root files (37) | `01_Harm_Ontology_Engine/v0.03.01/` — one active line; per-group destinations in table C2 above | Mixed — review |
| `Harm Ontology/Harm Ontology v0.03.01/` (13) | `01_Harm_Ontology_Engine/v0.03.01/` (preserve internal layer structure) | High |
| `Harm Ontology/ontology/` (9) + `ontology/scripts/` (7) | `01_Harm_Ontology_Engine/v0.03.01/05_Schema_and_Technical/` | Medium |
| `Harm Ontology/ontology/tests/` (2), `tests/nonce/` (13), `tests/editor_first_mini/` (3), `tests/three_layer_mini/` (6) | `01_Harm_Ontology_Engine/v0.03.01/06_Testing_and_Stress_Tests/` — nonce/results → `02_Test_Results_and_Runlogs/`, suites and plans → `01_Test_Proposals_and_Plans/`, source texts → `03_Test_Corpus_and_Artifacts/` | High |
| `Harm Ontology/Perspective Scopes/` (9) | `01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/` | Medium |
| `_Unfiled Ideas/` (43) | `03_Ideas_and_Inquiries/Unfiled_Ideas/` | High |
| `Book Development/` (22, BK-* notes + index) | `02_Book_Development/Outlines_and_Structure/` | High |
| `Global Structural Harm/` (8) + `Global Structural Harm/Research/` (19) | `02_Book_Development/Case_Studies_and_Scenarios/Global_Structural_Harm/`; `GSH Status.base` filter must be rewritten | Medium — review |
| `AI Governance & Safety/` (9), `AI Governance & Safety/Research/` (1), `Anthropic S-1 Risks/` (11), `Corpus Governance/` (2), `Research/` (1) | `04_Resources/Research/<current-subfolder>/` — ontology-relevant notes may be promoted to `01_Harm_Ontology_Engine/` on review | Medium — review |
| `Narrative Architecture/`-adjacent or book-scenario notes (if present in the above) | `02_Book_Development/Case_Studies_and_Scenarios/` | Review |
| Root files `Gourmet Cuisine Analogy.md`, `Peace Can Be Built Intentionally.md` | `03_Ideas_and_Inquiries/Unfiled_Ideas/` | Medium |

**C. `03_The_Writers_Room/` per-file decisions** (sandbox is part of Book Development; ontology/project artifacts split out). **Convention:** dated session and conversation notes go to `00_Admin_and_Decisions/Admin/Sessions/`; only artifacts travel with their subject.

| Current file | Proposed destination | Rationale |
|---|---|---|
| `2026-11-14 Harm Ontology Redesign.md` | `00_Admin_and_Decisions/Admin/Sessions/` | Session note; its settled decisions are already in [[Decisions_Log]] |
| `2026-11-18 Harm Ontology v3 Toy Case Results.md` | `01_Harm_Ontology_Engine/v0.03.01/06_Testing_and_Stress_Tests/02_Test_Results_and_Runlogs/` | Completed test results |
| `2026-11-20 Harm Ontology Sample Review and Methodology.md` | `00_Admin_and_Decisions/Admin/Sessions/` | Session record; extract the method into `v0.03.01/00_Methods/` |
| `2026-11-21 Harm Ontology Searchlight and Gap Session.md` | `00_Admin_and_Decisions/Admin/Sessions/` | Centralized session archive (user convention) |
| `2026-11-22 Harm Ontology Ledger and Assessment Session.md` | `00_Admin_and_Decisions/Admin/Sessions/` | Centralized session archive (user convention) |
| `2026-11-24 Harm Ontology Common Schema and DUL Alignment Session.md` | `00_Admin_and_Decisions/Admin/Sessions/` | Centralized session archive (user convention) |
| `2026-11-25 Nonce Test Session.md` | `00_Admin_and_Decisions/Admin/Sessions/` | Centralized session archive (user convention) |
| `2026-11-27 Uncategorized Brain Dump Fragments.md` | `03_Ideas_and_Inquiries/Braindumps/` | Raw intake |
| `2026-11-28 Harm Ontology Membership and Vocabulary Session.md` | `00_Admin_and_Decisions/Admin/Sessions/` | Centralized session archive (user convention) |
| `2026-11-29 Exploration of Care as Foundational Principle.md` | `02_Book_Development/The_Writers_Room/Exploratory_Essays/` | Sandbox exploration (book dev) |
| `Handoff - Exploration of Care as Foundational Principle.md` | `02_Book_Development/The_Writers_Room/Exploratory_Essays/` | Travels with its subject |
| `Handoff - Harm Ontology.md` | `01_Harm_Ontology_Engine/_Indexes_and_Ledgers/` | Engineering handoff (known path dependency) |
| `Handoff - Perspective Vocabulary and v3 Follow-ups.md` | `01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/` | Vocabulary follow-ups (v3.1 label retired) |
| `Handoff - PerspectiveStructure 0.02.md` | `01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/` | PerspectiveStructure artifact |
| `Structured Inquiry Synthesis - Real-World Situation Representation.md` | `02_Book_Development/Case_Studies_and_Scenarios/` | Scenario synthesis (book dev) |
| `The Architecture of Care - Navigating Webs of Harm in the Rise of AI.md` | `02_Book_Development/The_Writers_Room/Exploratory_Essays/` | Exploratory prose, not a chapter |
| `.gitkeep` | Remove after migration (folder absorbed into `02_Book_Development/The_Writers_Room/`) | Placeholder |

**D. Root-file decisions**

| Current file | Proposed destination | Status |
|---|---|---|
| `CLAUDE.md` | Stays at vault root; text updated in Phase 2 | Clear |
| `.gitignore` | Stays at vault root | Clear |
| `Interdisciplinary Harm Ontology.ttl` | **Decision needed:** stay at root (as drawn in the tree) *or* move to `01_Harm_Ontology_Engine/v0.03.01/05_Schema_and_Technical/` | Open |
| `Interdisciplinary_Harm_Ontology_Compendium.md` | `02_Book_Development/Outlines_and_Structure/` (or ontology engine if it is a formal spec) | Review |
| `Process Working with AI LLM - Problems and Fixes.md` | `01_Harm_Ontology_Engine/v0.03.01/00_Methods/` (procedure, not admin) | Proposed |
| `Welcome.md` | Stays at vault root (or `00_Admin_and_Decisions/Admin/`) | Review |
| `Claude_philosophers.md` | `04_Resources/` | Proposed |
| `agent__new_junk_conversation_test_bookmarking…md` | Exclude from migration / delete after confirmation | Needs decision |

**E. Known individual dependency rewrites (text edits, not moves)**

| File | Old string | New string |
|---|---|---|
| `CLAUDE.md`, `.claude/rules/*.md` | `02_Ideas Topics Concepts/` | destination-specific per tables B/C/D |
| `.claude/hooks/unfiled-check.ps1` | `..\..\02_Ideas Topics Concepts` | recalculate relative traversal to `..\..\03_Ideas_and_Inquiries\Unfiled_Ideas` from the hook's location |
| `02_Ideas Topics Concepts/Global Structural Harm/GSH Status.base` | `file.inFolder("02_Ideas Topics Concepts/Global Structural Harm")` | `file.inFolder("02_Book_Development/Case_Studies_and_Scenarios/Global_Structural_Harm")` |
| `01_Core Compass - Vision, Questions, Frameworks/CoreCompass Status.base` | `file.inFolder("01_Core Compass - Vision, Questions, Frameworks")` | `file.inFolder("02_Book_Development/Outlines_and_Structure/Core_Compass")` |
| `03_The Writer's Room/Handoff - Harm Ontology.md` and sibling handoffs | relative ontology paths | updated to the per-file destinations in table C |

### Phase 2: Updating System Files, Hooks, and Agent Skills
- Update `CLAUDE.md` to reflect root structures and new paths.
- Update `.claude/` rules/hooks (e.g., `unfiled-check.ps1`) to point to `03_Ideas_and_Inquiries/` and recalculate any relative traversals.
- Patch `.base` filters and any other text-based path references identified in the dependency inventory (including plugin `data.json` or `.canvas` files, if any are found to contain vault-content paths).
- Inspect Copilot custom skills for actual vault-path references; do **not** edit vendor/example strings like the `Daily Notes` sample in `obsidian-bases` docs unless they reference a real vault path.

### Phase 3: Scaffolding the New Top-Level Topography
- Create all core content folders and subfolders (`00_Admin_and_Decisions`, `01_Harm_Ontology_Engine`, `02_Book_Development` including `The_Writers_Room/`, `03_Ideas_and_Inquiries`, `04_Resources`), including the single active ontology release folder `01_Harm_Ontology_Engine/v0.03.01/` with `00_Methods/` and its layer subfolders, plus the testing laboratory. Do **not** scaffold `v3.1_Current/`.

### Phase 4: Scripted Migration with Verification (Recommended)
- **Precondition:** Obsidian closed; git checkpoint commit created; approved relocation manifest and dependency inventory in hand.
- **Method:** Scripted `Move-Item`/copy+verify operations (PowerShell) per the approved manifest, followed by scripted text rewrites for every path string in the dependency inventory. Do **not** rely on Obsidian's "Automatically update internal links" UI for this migration; use it only as a manual fallback for a small subset if explicitly chosen.
- **Order:** scaffold → rewrite path strings in files that will move (or record their post-move targets) → move content → patch remaining in-place system/config files per Rule 2 → verify.
- **Auditability:** capture a before/after file list and a `git diff --stat` / `git status` snapshot for review. Because moves are performed via shell, list every moved path in the execution log.

### Phase 5: Post-Flight Verification
- Run post-migration grep audit to assert zero stale path strings remain (search for every old root path: `00_Claude_Admin/`, `01_Core Compass - Vision, Questions, Frameworks/`, `02_Ideas Topics Concepts/`, `03_The Writer's Room/`, `04_Outline/`, `05_Manuscript/`, `06_Worldbuilding/`, `07_Characters/`, `08_Resources/`, `99_Imported Chat Test/`).
- Run Obsidian internal link integrity check after reopening the vault.
- Confirm `.base` filters, hooks, and `CLAUDE.md` resolve to existing paths.
- Log final migration completion in [[Decisions_Log]] and record the git checkpoint/commit hash used for rollback.

---

## Open Decisions (Sign-off Required Before Execution)

- [x] **Writers Room split (Table C):** approved per-file destinations — keeping dated session notes centralized in `00_Admin_and_Decisions/Admin/Sessions/` per user convention, while moving core technical/ontology artifacts and sandbox essays to their respective semantic hemispheres.
- [ ] **`02_Ideas Topics Concepts/` triage (Table B + C2):** approve bucket rules and per-group placement into the single `v0.03.01/` line, `_Superseded_v3_Drafts/`, `_Indexes_and_Ledgers/`, and the research/case-study folders.
- [ ] **Version consolidation (v0.03.01 vs v3.1):** approve the merge rule and the retirement of `v3.1_Current/`, plus the five discrepancy calls (a–e) in *Version Reconciliation* above. Newest evidence favours v0.03.01 as the active line.
- [ ] **`00_Methods/` charter:** approve the purpose and boundary rules, and the seed list (notably whether `Process Working with AI LLM - Problems and Fixes.md` and the causal-chain methodology parts land here).
- [ ] **`Interdisciplinary Harm Ontology.ttl`:** stay at vault root (current tree) or move to `01_Harm_Ontology_Engine/v0.03.01/05_Schema_and_Technical/`?
- [ ] **`99_Imported Chat Test/`:** archive into `03_Ideas_and_Inquiries/Inquiries/Imported_Chat_Tests/`, or confirm deletion.
- [ ] **Root files:** confirm destinations for `Interdisciplinary_Harm_Ontology_Compendium.md`, `Process Working with AI LLM - Problems and Fixes.md`, `Welcome.md`, `Claude_philosophers.md`, and `agent__new_junk_conversation_test_bookmarking…md`.
- [ ] **Execution method:** scripted PowerShell migration + git checkpoint + Obsidian closed (recommended, reflected in Phase 4), or manual Obsidian drag with scripted rewrite/verify.

## Rigorous Execution Prompt
*(To be used to generate the precise executable script and audit report when ready to migrate)*

> "Act as a rigorous Principal Systems Architect and Automated Migration Engineer. We are about to execute the vault restructuring plan for our Obsidian vault. Do not give me high-level summaries or conversational pleasantries. Generate a comprehensive, 100% complete, executable operational migration plan that includes:
> 
> 1. **Two Exhaustive Inventories:**
>    - **Dependency Inventory:** every system config, PowerShell hook (`.ps1`), Claude rule (`.md`), Copilot skill (`SKILL.md`), `.base`, `.canvas`, `.json`, TTL, and markdown file that references old paths, with exact old string and new string.
>    - **Relocation Manifest:** every content file that moves, with exact old path and new path, derived from the approved manifest in `[[Architecture_Master_Plan - Engine and Writers Room Separation]]`.
> 2. **The Exact Executable Execution Sequence:** step-by-step PowerShell commands using robust path-handling (`Join-Path`, `Move-Item`, `Test-Path`, quoted literals), gated by a git checkpoint and an Obsidian-closed precondition. Do not rely on Obsidian's automatic link-update UI.
> 3. **Link & Dependency Integrity Safeguards:** recalculate relative traversals (e.g. `.claude/hooks/unfiled-check.ps1` `..\..\`), update `.base` `file.inFolder(...)` filters, and handle any `.canvas`/plugin `data.json` path references found in the inventory. Patch system-managed dirs only per Rule 2.
> 4. **Post-Migration Automated Verification Script:** a PowerShell script that greps for every old root path, asserts zero stale hits (excluding git internals and the approved plan/log if they intentionally cite old paths), validates moved files exist at destinations, and emits a pass/fail report.
> 
> Review the current vault state, audit all dependencies, and output this complete operational package for my final code review before any execution begins."
