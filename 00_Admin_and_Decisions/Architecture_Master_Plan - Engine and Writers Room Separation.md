---
fileClass: DesignIdea
type: design-idea
status: implemented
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
│   ├── 📂 Admin/
│   │   └── 📂 Sessions/                      <— (Centralized dated session & conversation notes)
│   ├── 📂 FileClasses/                       <— (FileClass definitions for Idea, Inquiry, DesignIdea, etc.)
│   ├── 📂 Templates/                         <— (Note templates for Design Idea, Braindump, Inquiry, etc.)
│   ├── Decisions_Log.md                  <— (Centralized settled decisions log)
│   └── _Master Bookmark Index.md         <— (The only index outside its subject; lists indices, routes the skill)
│
📂 00_Methods/                             <— (Version-agnostic method library: council seating, stress tests, causal chains, AI collaboration. Outside every release)
│
📂 01_Harm_Ontology_Engine/
│   ├── 📂 v0.01.00/                      <— (FROZEN ARCHIVE: the v1.0 line; all early testing ran on it. No new work)
│   │   ├── 📂 01_Core_Model/             <— (Compendium, Meta-Category V crosswalk)
│   │   ├── 📂 05_Schema_and_Technical/   <— (v1.0.3 TTL, _Pre_Repair/, inventory + validator, migration plan)
│   │   ├── 📂 06_Testing_and_Stress_Tests/ <— (Nonce experiments: protocols, results, TTL variants)
│   │   │   ├── 📂 01_Test_Proposals_and_Plans/
│   │   │   ├── 📂 02_Test_Results_and_Runlogs/
│   │   │   └── 📂 03_Test_Corpus_and_Artifacts/
│   │   └── _Harm Ontology v0.01.00 Bookmark Index.md  <— (Iteration index, scoped to the archive; Proposed, not yet written)
│   ├── 📂 v0.03.01/                          <— (Active line. v3.1 is a retired label, not a second branch)
│   │   ├── 📂 00_Design_Notes/           <— (Design guide, design notes Part 1 and Part 2, open design questions)
│   │   ├── 📂 01_Core_Model/             <— (Factors, CausalRoles, Effects, Chains, AffectedEntities)
│   │   ├── 📂 02_Judging_Layer/          <— (Assessments, HarmDeterminations, Horizons, Standards)
│   │   ├── 📂 03_Perspectives_and_Catalogs/<— (PerspectiveTypes, Council Schemes, hovoc: Vocabularies, PerspectiveStructure generations)
│   │   ├── 📂 04_Remedies_and_Procedures/  <— (AssessmentProcedure, Remedies, Enforcement, Obligations)
│   │   ├── 📂 05_Schema_and_Technical/   <— (TTL files, SHACL shapes, DUL mappings, migration plans, _Superseded_v3_Drafts/, _Scripts/)
│   │   ├── 📂 06_Testing_and_Stress_Tests/ <— (Ontology testing laboratory)
│   │   │   ├── 📂 01_Test_Proposals_and_Plans/     <— (Planned test suites, competency questions)
│   │   │   ├── 📂 02_Test_Results_and_Runlogs/     <— (Completed test runs, gap analyses; _Legacy/)
│   │   │   └── 📂 03_Test_Corpus_and_Artifacts/    <— (Poems, news articles, historical accounts, post-mortem cases, v3 toy ledgers)
│   │   └── _Harm Ontology v0.03.01 Bookmark Index.md  <— (Iteration index, scoped to this release)
│   ├── 📂 _Indexes_and_Ledgers/          <— (Cross-version ledgers, engineering handoffs, roadmap and change ledger)
│   └── _Harm Ontology Bookmark Index.md  <— (Topic index: every HO-* bookmark, all releases. One per subject folder)
│
📂 02_Book_Development/
│   ├── 📂 The_Writers_Room/              <— (Creative sandbox: writing exercises, prose fragments, exploratory drafts)
│   │   └── 📂 Exploratory_Essays/        <— (Care essays, architectural prose, scene experiments)
│   ├── 📂 Outlines_and_Structure/        <— (Root pages, chapter mappings, pitch docs)
│   ├── 📂 Chapters/                      <— (Official technical and popularized book chapters)
│   ├── 📂 Characters/                    <— (Character profiles, actor sheets, development arcs)
│   ├── 📂 Worldbuilding/                 <— (World settings, lore, systems context)
│   ├── 📂 Chronology_and_Timelines/      <— (Historical timelines, event sequencing)
│   ├── 📂 Case_Studies_and_Scenarios/    <— (Airlines, nuclear safety, AI governance toy cases)
│   └── _Book Development Bookmark Index.md  <— (Topic index, tier root; already follows the convention)
│
📂 03_Ideas_and_Inquiries/
│   📂 Braindumps/                        <— (Raw dictations & unrefined voice notes)
│   📂 Inquiries/                         <— (Bookmarked conversation branch points)
│   └── Unfiled Ideas/                    <— (Harvested seeds waiting for graduation; no underscore, decided 2026-12-03)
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
└── (no ontology files at root; the TTLs live in the release folders under 01_Harm_Ontology_Engine/)
```

---

## Bookmark Index Placement (convention, confirmed 2026-12-02)

**Every bookmark index lives inside the folder it describes. Only the master index lives outside any subject.**

| Level | Index | Location | Scope |
|---|---|---|---|
| Vault | `_Master Bookmark Index.md` | `00_Admin_and_Decisions/` (today `00_Claude_Admin/`, merged in Phase 4) | **The one exception.** Indices only, never bookmarks; routes the bookmark-index-maintainer skill across subjects |
| Tier / topic | `_<Subject> Bookmark Index.md` | root of the subject folder, e.g. `_GSH Bookmark Index.md` in `Global Structural Harm/`, `_Harm Ontology Bookmark Index.md` in `01_Harm_Ontology_Engine/` | Every bookmark of that subject, across all releases |
| Release / iteration | `_<Subject> v<version> Bookmark Index.md` | inside the release folder, e.g. `v0.03.01/_Harm Ontology v0.03.01 Bookmark Index.md` | Only that release's notes; a subset of the topic index |

Rules that follow, and why:
- **A release index never replaces the topic index.** The topic index owns the `HO-*` numbering across releases; the release index lists the working notes of one iteration. Nesting them keeps "what exists in this subject" and "what is in this release" from competing.
- **No subject index at a parent above the subject.** `02_Ideas Topics Concepts/` gets no index of its own; its children each carry one.
- **A stub that only redirects is a defect, not an index.** If two indices claim to be canonical for the same level, one is absorbed (see table C2).
- **The topic index links down to its release indices**; release indices do not need to link back up, since the master and topic indices already do the routing.
- **Archive releases get an iteration index too,** even frozen ones: it is the table of contents for the archive, not a maintenance burden (proposed for `v0.01.00/`).

---

## Version Reconciliation: `v0.03.01` vs `v3.1` (evidence gathered 2026-12-02)

**Finding: there is one active line, not two.** `Harm Ontology v0.03.01/` is the live, documented folder. `v3.1` is a direction label carried by a handful of older (November 22 and earlier) notes. **No `v3.1_Current/` folder exists in the vault today** — it only existed in this plan's proposed tree.

| Signal | `v0.03.01` | `v3.1` |
|---|---|---|
| Newest file | `Harm Ontology v0.03.01 Draft Model.md` — written 2026-12-02 14:18, body revised 2026-11-26, status Proposed | No folder. Newest v3.1-named note is `Harm Ontology v3.1 - Skeleton Schema (proposed).md` — 2026-11-22 |
| Indices | **Topic index** `_Harm Ontology Bookmark Index.md` (2026-11-22, `status: developing`, `HO-*`); **iteration index** `_Harm Ontology v0.03.01 Bookmark Index.md` (2026-12-01, `status: current`) | No v3.1 iteration index exists |
| Roadmap / ledger | `Harm Ontology v3.1 — Feature Roadmap and Change Ledger.md` **already sits inside** `Harm Ontology v0.03.01/`; the v0.03.01 index says its items were "Inherited from v3.1; new v0.03.01 items should be added here" | — |
| Old naming | Root `_Harm Ontology v0.03.1 Bookmark Index.md` is only a redirect stub to the v0.03.01 index | — |

### Proposed merge rule (relocation + labelling only; no content merged)
1. **One version folder:** `01_Harm_Ontology_Engine/v0.03.01/` with the layer subfolders and the testing laboratory; methods are not part of the release and live in `00_Methods/` at the vault root (see charter). `v3.1_Current/` is removed from the tree.
2. **v3.1-named artifacts do not get a branch.** They land by type:
   - `Harm Ontology v3.1 — Feature Roadmap and Change Ledger.md` → `_Indexes_and_Ledgers/` (it is a ledger spanning all layers, not schema output). Rename to `v0.03.01 — Feature Roadmap and Change Ledger` and keep `Harm Ontology v3.1 Roadmap` as an alias so existing links resolve.
   - v3 schema drafts — `Harm Ontology v3 - Draft Structure.md`, `… (rev 2026-11-20).md`, `Harm Ontology v3.1 - Skeleton Schema (proposed).md`, `Harm Ontology v3 Harm Assessment Schema Extensions (Proposed).md`, `Harm Ontology v3 Provisional Release Brief.md`, `Harm Ontology v3 Three-Layer Mini Example Brief.md` → `v0.03.01/05_Schema_and_Technical/_Superseded_v3_Drafts/`. Kept, clearly marked, never mixed into live schema.
   - `Harm Ontology v3 Test Summary.md` → `v0.03.01/06_Testing_and_Stress_Tests/02_Test_Results_and_Runlogs/_Legacy/`.
   - Design notes are kept, not superseded: the v3-titled note becomes Part 1 and the v0.03.01-titled note becomes Part 2; both go to `00_Design_Notes/` (see *Resolved 2026-12-02*).
   - PerspectiveStructure family → `v0.03.01/03_Perspectives_and_Catalogs/PerspectiveStructure/`: `PerspectiveStructure (original)` (was 0.01), `PerspectiveStructure (revised)` (was Proposal Draft 3.1 / 0.02), and `Handoff - PerspectiveStructure (revised)`, coexisting as generations.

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
| Layer series HO-I / HO-II / HO-III | `HO-I.a`–`HO-I.c`, `HO-II.a`–`HO-II.e` (except `HO-II.d.3`, listed below), `HO-III.a`, `HO-III.b`, `HO-006`, `HO-premise No Intrinsic Harmfulness` | Split by layer: HO-I → `01_Core_Model/`; HO-II → `02_Judging_Layer/`; HO-III + crosswalks → `03_Perspectives_and_Catalogs/` |
| Framing essays | `HO-000`, `HO-001`, `HO-002`, `HO-002.a`, `HO-003`, `HO-004`, `HO-005`, `Classes and Concepts - How Elements Are Represented` | `01_Core_Model/` (HO-002 / HO-002.a also seed root `00_Methods/`, see charter) |
| Perspective / council material | `PerspectiveStructure 0.01`, `PerspectiveStructure Proposal Draft 3.1`, seven `v-0.01 *Council Review of - PerspectiveStructure 0.01` files, `HO-II.d.3 Hub and Spoke Pattern`, `Vocabulary Crosswalk`, `Integral Altitude Scale`, `Harm Ontology - Explanations from 2026-11-19 (Agents and Instance Properties)` | `03_Perspectives_and_Catalogs/` (+ `PerspectiveStructure/` and `Council_Reviews/` subfolders) |
| v3-lineage drafts | `Harm Ontology v3 - Draft Structure.md`, `… (rev 2026-11-20).md`, `v3.1 - Skeleton Schema (proposed)`, `v3 Harm Assessment Schema Extensions (Proposed)`, `v3 Provisional Release Brief`, `v3 Three-Layer Mini Example Brief` | `05_Schema_and_Technical/_Superseded_v3_Drafts/`; `Harm Ontology v3 Test Summary.md` → `06_Testing…/02_…/_Legacy/` |
| Design notes | `Harm Ontology v3 Design Notes - Assessment Architecture…` | `00_Design_Notes/` as Part 1 (renamed, see Rename set) |
| Index files | `_Harm Ontology Bookmark Index.md` (**topic index, stays live**) and `_Harm Ontology v0.03.1 Bookmark Index.md` (**redirect stub, absorb**) | Topic index → `01_Harm_Ontology_Engine/` and stays maintained; stub deleted after its alias is carried by the v0.03.01 index (see *Bookmark Index Placement*) |

### C3. `Harm Ontology v0.03.01/` contents (13 files) — explicit destinations
| Current file | Destination | Note |
|---|---|---|
| `_Harm Ontology v0.03.01 Bookmark Index.md` | `v0.03.01/` (version root) | **Iteration index** for v0.03.01 work only. Corrected 2026-12-02: it now names the parent index as the topic index instead of claiming the parent "points here" |
| `Harm Ontology v0.03.01 Draft Model.md` | `v0.03.01/` (version root) | Spans all layers; stays beside the index rather than being forced into one layer |
| `Harm Ontology v0.03.01 Design Guide - Vision, Principles, Commitments, Rationale.md` | `00_Design_Notes/` | Guide, not a layer |
| `Harm Ontology v0.03.01 Design Notes - Harmfulness, Imagined Harm and Causal Chains.md` | `00_Design_Notes/` | Becomes Part 2 (Rename set) |
| `Design Note - Perspectives, Disciplines, Traditions and Agency (open).md` | `00_Design_Notes/` | Open design question |
| `Design Idea - Vocabulary Placement - Narrative, OWL Classes or Mixed.md` | `00_Design_Notes/` | Feeds ledger HD28; keep with the design discussion, linked from `03_Perspectives_and_Catalogs/` |
| `Harm Ontology v3.1 — Feature Roadmap and Change Ledger.md` | `_Indexes_and_Ledgers/` | Renamed `v0.03.01 — Feature Roadmap…` (Rename set) |
| `Model Structure Test Note - Competency Questions and Coverage.md` | `06_Testing_and_Stress_Tests/01_Test_Proposals_and_Plans/` | Test method and matrix |
| `Harm Categories Causal Chain Methodology Part 1.md` … `Part 4 philosophy.md` (4 files) | `00_Methods/Causal_Chain_Methodology/` (vault root, outside the release) | Method notes; their index status stays `Scratch` (source of candidate roles, not schema) |
| `Scratch - 2008 Crisis Extraction Test Sketch.md.bak` | `06_Testing_and_Stress_Tests/03_Test_Corpus_and_Artifacts/` | Non-note scratch; keeps the `.bak` extension so it stays out of the note graph |

### F. `v0.01.00/` — frozen v1.0 archive manifest
**Rationale:** `Interdisciplinary Harm Ontology v1.0` is the earlier line and the version every early test ran on (the nonce suite records `ontology_tested: Interdisciplinary Harm Ontology v1.ttl (version 1.0.3)`). It is archived whole, not merged into `v0.03.01/`, so its test results remain reproducible against the exact file they used.

| Current path | Destination | Note |
|---|---|---|
| `02_Ideas Topics Concepts/Harm Ontology/_Harm Ontology Bookmark Index.md` | `01_Harm_Ontology_Engine/_Harm Ontology Bookmark Index.md` | **Not part of the archive:** the topic index moves to the engine root, above the release folders, and stays maintained |
| *(new)* `_Harm Ontology v0.01.00 Bookmark Index.md` | `v0.01.00/` | To be written at execution: the archive's iteration index (see table C3) |
| `02_Ideas Topics Concepts/Harm Ontology/ontology/Interdisciplinary Harm Ontology v1.ttl` | `v0.01.00/05_Schema_and_Technical/Interdisciplinary Harm Ontology v1.0.3.ttl` | Repaired v1 (2026-11-15, 84,358 bytes, `owl:versionInfo "1.0.3"`). **Canonical v1.** Renamed to match its version info |
| `Interdisciplinary Harm Ontology.ttl` (vault root) | `v0.01.00/05_Schema_and_Technical/_Pre_Repair/Interdisciplinary Harm Ontology v1.0 (original prefixes).ttl` | 2026-11-14, 82,600 bytes, prefixes truncated to `http://w3.org` etc. Kept as the pre-repair original, never loaded |
| `Interdisciplinary_Harm_Ontology_Compendium.md` (vault root) | `v0.01.00/01_Core_Model/` | Readable compendium of the v1 model (5 meta-categories, 19 attributes, `harm:` namespace). Generated from the TTL; read-only |
| `ontology/Harm Ontology Crosswalk - Pilot Meta-Category V.md` | `v0.01.00/01_Core_Model/` | v1 `SystemicCyberneticHarm` → v3 mapping pilot |
| `ontology/Harm Ontology Migration Plan.md` | `v0.01.00/05_Schema_and_Technical/` | v1/v2a → v3 migration plan; retained with the archive it describes |
| `ontology/scripts/inventory.py`, `inventory_v1_v2a.csv`, `validate_ttl.py`, `README.md.txt` | `v0.01.00/05_Schema_and_Technical/` | v1 inventory and validator; CSV is the v1→v2a class/property map |
| `ontology/tests/nonce/Nonce Test - Structured Prompt.md`, `Nonce Test - Structured Prompt - Baseline and Control.md` | `v0.01.00/06_Testing_and_Stress_Tests/01_Test_Proposals_and_Plans/` | Protocols |
| `ontology/tests/nonce/Nonce Test - Initial.md`, `- Relational.md`, `- Graph Traversal.md`, `- Graph Queries (for review).md`, `NONCE build report.txt` | `v0.01.00/06_Testing_and_Stress_Tests/02_Test_Results_and_Runlogs/` | Results and build log |
| `ontology/tests/nonce/Interdisciplinary Harm Ontology v1 - NONCE A / B / B FLAT / CONTROL C / CONTROL C2.ttl` (5 files) | `v0.01.00/06_Testing_and_Stress_Tests/03_Test_Corpus_and_Artifacts/` | Generated test variants of v1 |
| `ontology/tests/nonce/KEY - do not load for the test.csv` | `v0.01.00/06_Testing_and_Stress_Tests/03_Test_Corpus_and_Artifacts/` | Answer key; must not be loaded |
| `ontology/tests/toy_branch_ledger_A.ttl`, `_B.ttl` | `v0.03.01/06_Testing_and_Stress_Tests/03_Test_Corpus_and_Artifacts/` | **Not v1:** they use the `v3-test` namespace and HO-002.a scenario |
| `ontology/tests/three_layer_mini/` (6 files), `editor_first_mini/` (3 files) | `v0.03.01/06_Testing_and_Stress_Tests/03_Test_Corpus_and_Artifacts/` | **Not v1:** v3 three-layer builds |
| `ontology/scripts/build_three_layer_mini.py`, `build_editor_first_mini.py`, `toy_status.py`, `__pycache__/` | `v0.03.01/05_Schema_and_Technical/_Scripts/`; **exclude `__pycache__`** | **Not v1:** v3 build tooling. Compiled cache is not migrated |


---

## `00_Methods/` — charter and seed list

**Location:** `00_Methods/` at the vault root, beside `00_Admin_and_Decisions/` and outside every release folder. **Amended 2026-12-03.** The library serves both hemispheres — council seating generates perspective narrative, stress tests and causal chains serve the engine, AI collaboration serves both — so it cannot belong to either one. Release folders hold model content only.

**Purpose:** how the work is done, not what the model says. Techniques, methods, procedures, and skill development: seating and briefing a "council of experts", synthesising council reviews, gathering rich narrative content, extracting cases from news/history, designing stress tests and competency-question matrices, and AI collaboration patterns.

**Boundary rules (so Methods does not compete with Sessions or Results):**
- A **method note** states repeatable steps, inputs, outputs, and pass criteria. It lives in `00_Methods/`, uses the `Method` fileClass, and carries `method_version`. A material change is a new edition linked by `supersedes`; wording fixes edit in place.
- A **session note** records one run or one conversation, including its reasoning. It lives in `00_Admin_and_Decisions/Admin/Sessions/` (Table C convention).
- A **result note** records output — reviews, runlogs, gap tables. It lives in `06_Testing_and_Stress_Tests/02_Test_Results_and_Runlogs/`.
- Methods are linked from the sessions that used them; sessions are not copied into Methods. The reverse is never stored: a method note has no `used_in` list.

**Seed candidates:**
| Source | Content | Action |
|---|---|---|
| `Process Working with AI LLM - Problems and Fixes.md` (vault root) | AI collaboration procedure | **Moved** to `00_Methods/` (2026-12-03) |
| `HO-002 Ontology Stress-Test Suite.md`, `HO-002.a Assessment-Everywhere Test Strategy.md` (in the `Harm Ontology/` root) | Test method and competency-question strategy | Extract the method text as a `Method` note; originals stay with the core model |
| `Harm Categories Causal Chain Methodology Part 1–4` | Causal-chain construction method, currently marked Scratch | **Moved** to `00_Methods/Causal_Chain_Methodology/` (2026-12-03); status stays `Scratch`, since it is a source of candidate roles, not schema |
| `2026-11-20 Harm Ontology Sample Review and Methodology` (session) | Council review procedure | Stays in Sessions; extract a stable method note |
| `Perspective Scopes/` runs (nine files) | Council seating and scope-derivation practice | Sessions and results stay in `03`/`06`; the seating procedure becomes a `Method` note |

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
- **Dependency scan — run 2026-12-02, complete.** 382 candidate files scanned (`.md`, `.ps1`, `.py`, `.json`, `.base`, `.canvas`, `.txt`, `.cmd`; `.git`, `copilot-conversations`, `node_modules` and files over 2 MB excluded) for the ten old root paths. **64 carriers found**: 14 non-Markdown, 50 Markdown. Split into patch-in-place, moves-with-references and intentional-citation in table E.
- **Manifest — materialized 2026-12-02, complete.** `_Build_Manifest.ps1` expands tables C, C3, D and F into two artifacts: `_Migration_Manifest.csv` (machine, what the launcher executes) and `_Migration_Manifest.md` (same content, readable in Obsidian, regenerated on every run so it cannot drift). **122 rows (119 moves, 3 deletes), 2.3 MB**, verdict `CLEAN` — no unmapped file, no duplicate destination, no missing source. It reads the vault and writes only those two files. Re-run after any vault change and compare the row count.
- Vendor/example strings (`copilot/skills/obsidian-bases/` `file.inFolder("Daily Notes")`, Copilot's bundled `main.js`) are documentation, not vault paths. They are not carriers and must not be edited.
- **Sign-off gate:** no path string is edited and no file is moved until the author approves both inventories — the manifest CSV and table E.

### Relocation Manifest (Proposed — review before execution)

**How to read this:** every content file is covered either by an explicit per-file row or by a pattern rule in the bucket table. The machine-materialized, one-row-per-file expansion is `_Migration_Manifest.csv` at the vault root, generated by `_Build_Manifest.ps1` (read-only, 122 rows, `CLEAN` on 2026-12-02). Editing the tables below without re-running the script leaves the CSV stale; the CSV is what the real launcher will execute.

**A. Top-level roots**

| Current path | Proposed destination | Status |
|---|---|---|
| `00_Claude_Admin/` | Merge into `00_Admin_and_Decisions/` (`FileClasses/`, `Templates/`, `Admin/`, `Admin/Tasks/`; Nexus imports → `04_Resources/Imported_Attachments/` and `03_Ideas_and_Inquiries/Inquiries/`) | Proposed |
| `01_Core Compass - Vision, Questions, Frameworks/` | `00_Core_Compass/` at the vault root — **amended 2026-12-05**; originally `02_Book_Development/Outlines_and_Structure/Core_Compass/`. Update its `.base` filter | Executed 2026-12-05 |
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

### Amendment 2026-12-05 — Core Compass promoted to the vault root

The author moved `01_Core Compass - Vision, Questions, Frameworks/` out of Book Development entirely. Its final home is **`00_Core_Compass/` at the vault root**, not `02_Book_Development/Outlines_and_Structure/Core_Compass/` as this table proposed and as pass 1 and pass 2 executed on 2026-12-02.

- **Why:** `Outlines_and_Structure/` is scoped to acts, chapter order, plot/argument arcs. The compass is vault-wide — it orients both hemispheres — so nesting it inside the book's structure folder was a category error, visible the moment the folder was described in `CLAUDE.md`.
- **Convention it follows:** the same one as `00_Methods/` (2026-12-03). A shared, cross-hemisphere body of work sits at the root beside `00_Admin_and_Decisions/`; a release or a book folder holds only its own content. `00_Core_Compass/` and `00_Methods/` are now the two root-level shared libraries.
- **What changed:** 18 files (16 notes incl. the index and `_README`, `CoreCompass Status.base`, `Templates/Template - Core Compass Idea.md`). No note was renamed; `CC-*` numbering and all `[[wikilink]]` targets are unchanged, so the move is invisible to name-based links.
- **What was patched:** the `.base` filter (both views, plus the `Templates` exclusion); the master index row; the `CoreCompass` fileClass description; the `bookmark-index-maintainer` routing table; the `CLAUDE.md` vault map; three path-style wikilinks inside `00_Core_Compass/` (`CC-009`, the template); rows A and E1 of this plan; this handoff's tree; `Decisions_Log.md`.
- **What was deliberately not patched:** `_Migration_Execution_Log_Pass2.txt`, `_Migration_Manifest*`, and the 2026-12-02 session notes still record the pass-2 destination. They are records of what ran, not live configuration, and are corrected by this amendment rather than rewritten.
- **Follow-on for a future dependency scan:** `00_Core_Compass` is a legal top-level root now. A "zero stale paths" audit must not treat it as an unexpected folder, and must not resurrect `02_Book_Development/Outlines_and_Structure/Core_Compass/` as the expected destination.

**B. `02_Ideas Topics Concepts/` bucket rules** (counts from the current scan)

| Current subpath (file count) | Proposed destination | Confidence |
|---|---|---|
| `Harm Ontology/` root files (37) | **Split, not one folder:** layers → `01_Harm_Ontology_Engine/v0.03.01/`; topic index → `01_Harm_Ontology_Engine/`; v1-era material → `v0.01.00/`. Per-group destinations in table C2 | High (grouping) |
| `Harm Ontology/Harm Ontology v0.03.01/` (13) | `01_Harm_Ontology_Engine/v0.03.01/` — explicit per-file destinations in table C3 | High |
| `Harm Ontology/ontology/` root (9 files) | **Split:** `Interdisciplinary Harm Ontology v1.ttl`, `Harm Ontology Migration Plan.md`, `Harm Ontology Crosswalk - Pilot Meta-Category V.md` → `v0.01.00/` (see table F); v3 drafts → `v0.03.01/05_Schema_and_Technical/_Superseded_v3_Drafts/` | High |
| `ontology/scripts/` (7) | **Split:** `inventory.py`, `inventory_v1_v2a.csv`, `validate_ttl.py`, `README.md.txt` → `v0.01.00/05_Schema_and_Technical/`; `build_three_layer_mini.py`, `build_editor_first_mini.py`, `toy_status.py` → `v0.03.01/05_Schema_and_Technical/_Scripts/`; `__pycache__/` excluded | High |
| `ontology/tests/nonce/` (13) | `v0.01.00/06_Testing_and_Stress_Tests/` — these were run on v1.0.3; protocols → `01_…`, results → `02_…`, TTL variants and key → `03_…` | High |
| `ontology/tests/toy_branch_ledger_A/B.ttl` (2), `tests/editor_first_mini/` (3), `tests/three_layer_mini/` (6) | `v0.03.01/06_Testing_and_Stress_Tests/03_Test_Corpus_and_Artifacts/` — v3-era `v3-test` namespace and builds, not v1 | High |
| `Harm Ontology/Perspective Scopes/` (9) | `01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/` | Medium |
| `_Unfiled Ideas/` (43) | `03_Ideas_and_Inquiries/Unfiled Ideas/` | High (name decided 2026-12-03: no underscore) |
| `Book Development/` (22, BK-* notes + index) | `02_Book_Development/Outlines_and_Structure/` | High |
| `Global Structural Harm/` (8) + `Global Structural Harm/Research/` (19) | `02_Book_Development/Case_Studies_and_Scenarios/Global_Structural_Harm/`; `GSH Status.base` filter must be rewritten | Medium — review |
| `AI Governance & Safety/` (9), `AI Governance & Safety/Research/` (1), `Anthropic S-1 Risks/` (11), `Corpus Governance/` (2), `Research/` (1) | `04_Resources/Research/<current-subfolder>/` — ontology-relevant notes may be promoted to `01_Harm_Ontology_Engine/` on review | Medium — review |
| `Narrative Architecture/`-adjacent or book-scenario notes (if present in the above) | `02_Book_Development/Case_Studies_and_Scenarios/` | Review |
| Root files `Gourmet Cuisine Analogy.md`, `Peace Can Be Built Intentionally.md` | `03_Ideas_and_Inquiries/Unfiled Ideas/` | Medium (Peace deleted 2026-12-03; Gourmet pending) |

**C. `03_The_Writers_Room/` per-file decisions** (sandbox is part of Book Development; ontology/project artifacts split out). **Convention:** dated session and conversation notes go to `00_Admin_and_Decisions/Admin/Sessions/`; only artifacts travel with their subject.

| Current file | Proposed destination | Rationale |
|---|---|---|
| `2026-11-14 Harm Ontology Redesign.md` | `00_Admin_and_Decisions/Admin/Sessions/` | Session note; its settled decisions are already in [[Decisions_Log]] |
| `2026-11-18 Harm Ontology v3 Toy Case Results.md` | `01_Harm_Ontology_Engine/v0.03.01/06_Testing_and_Stress_Tests/02_Test_Results_and_Runlogs/` | Completed test results |
| `2026-11-20 Harm Ontology Sample Review and Methodology.md` | `00_Admin_and_Decisions/Admin/Sessions/` | Session record; extract the method into root `00_Methods/` |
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
| `Interdisciplinary Harm Ontology.ttl` | `01_Harm_Ontology_Engine/v0.01.00/05_Schema_and_Technical/_Pre_Repair/` — the 2026-11-14 pre-repair v1 (see table F) | Decided |
| `Interdisciplinary_Harm_Ontology_Compendium.md` | `01_Harm_Ontology_Engine/v0.01.00/01_Core_Model/` — it is the readable compendium of v1, not a book outline | Decided |
| `Process Working with AI LLM - Problems and Fixes.md` | `00_Methods/` (procedure, not admin) | Decided — moved 2026-12-03 |
| `Welcome.md` | Stays at vault root (or `00_Admin_and_Decisions/Admin/`) | Review |
| `Claude_philosophers.md` | `04_Resources/` | Proposed |
| `agent__new_junk_conversation_test_bookmarking…md` | Exclude from migration / delete after confirmation | Needs decision |

**E. Dependency inventory — every file that carries a stale path string (measured 2026-12-02)**

*E1 is the specific-string worklist. E2–E5 record the measured scan: 64 carriers, sorted by what happens to them.*

**E1. Exact string replacements**

| File | Old string | New string |
|---|---|---|
| `CLAUDE.md`, `.claude/rules/*.md` | `02_Ideas Topics Concepts/` | destination-specific per tables B/C/D |
| `.claude/hooks/unfiled-check.ps1` | `..\..\02_Ideas Topics Concepts` | recalculate relative traversal to `..\..\03_Ideas_and_Inquiries\Unfiled Ideas` from the hook's location |
| `02_Ideas Topics Concepts/Global Structural Harm/GSH Status.base` | `file.inFolder("02_Ideas Topics Concepts/Global Structural Harm")` | `file.inFolder("02_Book_Development/Case_Studies_and_Scenarios/Global_Structural_Harm")` |
| `00_Core_Compass/CoreCompass Status.base` (was `01_Core Compass - Vision, Questions, Frameworks/…`) | `file.inFolder("01_Core Compass - Vision, Questions, Frameworks")` | `file.inFolder("00_Core_Compass")`, exclusion `!file.inFolder("00_Core_Compass/Templates")` — **amended 2026-12-05**; the 2026-12-02 value was `…/02_Book_Development/Outlines_and_Structure/Core_Compass` |
| `03_The Writer's Room/Handoff - Harm Ontology.md` and sibling handoffs | relative ontology paths | updated to the per-file destinations in table C |
| The 8 renamed notes in the Rename set | filename and H1 | new name plus frontmatter alias (see Rename set); H1 rewritten to match |
| `v0.03.01/_Harm Ontology v0.03.01 Bookmark Index.md`, the topic `_Harm Ontology Bookmark Index.md`, `Decisions_Log` citations of 2026-11-17 | `[[PerspectiveStructure 0.01]]`, `[[PerspectiveStructure Proposal Draft 3.1]]` | unchanged links; they resolve through aliases. No bulk rewrite, so history stays readable |
| `ontology/scripts/README.md.txt`, `inventory.py`, `validate_ttl.py`, `Harm Ontology Migration Plan.md` | `Interdisciplinary Harm Ontology v1.ttl` | `01_Harm_Ontology_Engine/v0.01.00/05_Schema_and_Technical/Interdisciplinary Harm Ontology v1.0.3.ttl` |
| `Interdisciplinary_Harm_Ontology_Compendium.md` | its own generated-from line, if it names the root `.ttl` | `v0.01.00/05_Schema_and_Technical/Interdisciplinary Harm Ontology v1.0.3.ttl` |

**E2. Patch in place, never move (Rule 2) — 15 files, Phase 2**

| File | Carries | Patch |
|---|---|---|
| `CLAUDE.md` | `00_Claude_Admin`, `02_Ideas Topics Concepts`, `03_The Writer`, `04_Outline`–`08_Resources` | rewrite to the four tiers |
| `.claude/rules/character-development.md` | `00_Claude_Admin`, `02_Ideas Topics Concepts` | destination-specific |
| `.claude/rules/obsidian-conventions.md` | `00_Claude_Admin`, `02_Ideas Topics Concepts`, `03_The Writer` | destination-specific |
| `.claude/rules/research-and-editing.md` | `00_Claude_Admin`, `02_Ideas Topics Concepts` | destination-specific |
| `.claude/skills/bookmark-index-maintainer/SKILL.md` | `00_Claude_Admin`, `02_Ideas Topics Concepts` | teach it the 2026-12-02 index convention (one index per subject root, per release) |
| `.claude/skills/idea-harvester/SKILL.md` | `02_Ideas Topics Concepts`, `08_Resources` | intake → `03_Ideas_and_Inquiries/Unfiled Ideas/`; sources → `04_Resources/` |
| `.claude/hooks/unfiled-check.ps1` | `..\..\02_Ideas Topics Concepts` | recalculate traversal (`Join-Path` from `$PSScriptRoot`) |
| `copilot/skills/perspective-scope-finder/SKILL.md`, `intakes/_TEMPLATE.md`, `intakes/Legal.md` | `02_Ideas Topics Concepts` | `01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/Perspective_Scopes/` |
| `.obsidian/templates.json` | `00_Claude_Admin` | template folder → `00_Admin_and_Decisions/Templates` |
| `.obsidian/plugins/metadata-menu/data.json` | `00_Claude_Admin` | preset path → new admin location |
| `.obsidian/plugins/nexus-ai-chat-importer/data.json` | `00_Claude_Admin`, `99_Imported Chat Test` | import target → `03_Ideas_and_Inquiries/Inquiries/Imported_Chat_Tests/` |
| **`.obsidian/workspace.json` — do not patch** | `00_Claude_Admin`, `01_Core Compass`, `02_Ideas Topics Concepts`, `08_Resources` | Obsidian rewrites this on exit (open files, backlink caches). Any patch made before the app closes is overwritten; after it closes there is nothing to fix. **Excluded from the Phase 5 audit.** |

**E3. Files that move and carry their own references — 36**

Rewritten after they land, against their own final depth, not before. 17 are inside the approved manifest; 19 belong to Table A/B scope and move only if that is approved.

- `00_Claude_Admin/FileClasses/Braindump.md`, `FileClasses/CoreCompass.md`, `Nexus Chat Imports/claude/*.md` (2) — 4 files, manifest
- `Harm Ontology/Harm Ontology v0.03.01/Design Note - Perspectives, Disciplines, Traditions and Agency (open).md`, `Harm Ontology v3 Test Summary.md` — 2 files, manifest
- `Harm Ontology/ontology/Harm Ontology Migration Plan.md`, `Harm Ontology v3 Provisional Release Brief.md`, `Harm Ontology v3 Three-Layer Mini Example Brief.md` — 3 files, manifest
- `03_The Writer's Room/` — 5 session/results notes and 2 handoffs — 7 files, manifest
- `99_Imported Chat Test/claude/2026/10/2026-10-15 - 000 - Harm & Guardrails Root Exploration.md` — 1 file, Table A
- `02_Ideas Topics Concepts/_Unfiled Ideas/` — 16 notes citing `08_Resources/` — Table B, **unapproved, not in the manifest**
- `01_Core Compass - Vision, Questions, Frameworks/Framework - Core Idea Competency Questions (CICQ).md`, `Templates/Template - Core Compass Idea.md` — 2 files, Table A
- `02_Ideas Topics Concepts/Global Structural Harm/Research/Data Center Shell Companies and NDAs.md` — 1 file, Table B

**E4. Non-note carriers inside the moving tree**

| File | Issue |
|---|---|
| `ontology/scripts/build_three_layer_mini.py`, `build_editor_first_mini.py` | resolve paths relative to the script; break at the new depth unless recalibrated |
| `ontology/scripts/README.md.txt`, `tests/three_layer_mini/README.md.txt`, `tests/editor_first_mini/README.md.txt` | document the old layout; three files share the name `README.md.txt` but land in different folders |

**E5. Intentional citations — excluded from the Phase 5 "zero stale hits" audit**

`Architecture_Master_Plan - Engine and Writers Room Separation.md`, `2026-12-02 Architecture Master Plan Session.md`, `Handoff - Architecture Master Plan.md`, `Decisions_Log.md` (history), `_Master Bookmark Index.md` (paths updated deliberately in Phase 5), `_Build_Manifest.ps1`, `_Migration_Rehearsal.ps1`, `_Migration_Manifest.csv`, `_Migration_Manifest.md`. The last four are working artifacts, deleted after Phase 5. These must still *make sense* after the move; they must not be silently rewritten to hide a stale path elsewhere.

### Phase 2: Updating System Files, Hooks, and Agent Skills
- Patch the 15 files in table E2, and only those. They are the whole patch-in-place set; the scan found no others.
- Update `CLAUDE.md` to reflect root structures and new paths.
- Update `.claude/` rules/hooks (e.g., `unfiled-check.ps1`) to point to `03_Ideas_and_Inquiries/` and recalculate any relative traversals.
- Patch `.base` filters and plugin `data.json` / `templates.json` paths per table E2. No `.canvas` file in this vault carries a vault-content path.
- Inspect Copilot custom skills for actual vault-path references; do **not** edit vendor/example strings like the `Daily Notes` sample in `obsidian-bases` docs.
- Leave `.obsidian/workspace.json` alone. It is a cache, not configuration.

### Phase 3: Scaffolding the New Top-Level Topography
- Create all core content folders and subfolders (`00_Admin_and_Decisions`, `00_Methods`, `01_Harm_Ontology_Engine`, `02_Book_Development` including `The_Writers_Room/`, `03_Ideas_and_Inquiries`, `04_Resources`).
- The manifest's 32 distinct destinations define the minimum scaffold. Beyond the tiers, that means: `00_Admin_and_Decisions/Admin/Sessions/`; `01_Harm_Ontology_Engine/_Indexes_and_Ledgers/`; `02_Book_Development/The_Writers_Room/Exploratory_Essays/`, `Case_Studies_and_Scenarios/`; `03_Ideas_and_Inquiries/Braindumps/`. Create an empty folder only if a manifest row lands in it; do not build the full tree in advance.
- Under `01_Harm_Ontology_Engine/`: scaffold `v0.01.00/` (frozen archive: `01_Core_Model/`, `05_Schema_and_Technical/`, `06_Testing_and_Stress_Tests/` with its three subfolders, `_Pre_Repair/`) and `v0.03.01/` (active line: `00_Design_Notes/`, layers `01`–`06`, `06` with its three subfolders, `05_Schema_and_Technical/_Superseded_v3_Drafts/` and `_Scripts/`). Methods are scaffolded once at the vault root, never inside a release.
- Do **not** scaffold `v3.1_Current/`, and do not scaffold a `_Indexes_and_Ledgers/` inside a release: the roadmap and handoffs live at engine level (tree line 57).

### Phase 4: Scripted Migration with Verification (Recommended)
- **Precondition (three real gates; the fourth is implied):**
  1. **Obsidian fully quit** — not just the window closed. `Get-Process Obsidian` must return nothing: the renderer, GPU and helper processes all exit when the app is really closed, and a tray instance would still hold file handles. The launcher closes it and polls until zero remain, so this is enforced, not trusted.
  2. **Git checkpoint commit created.** The backup plugin (obsidian-git) runs *inside* Obsidian, so quitting the app already stops the timer — no separate pause step, and nothing can snapshot a half-moved tree. The checkpoint is taken by the launcher after process zero, so the pre-migration state is one known hash.
  3. **Approved relocation manifest and dependency inventory in hand** — `_Migration_Manifest.csv` (122 rows) and table E.
  4. Working tree otherwise clean, so the checkpoint is the whole rollback point.
- **Method:** Scripted `Move-Item`/copy+verify operations (PowerShell) per the approved manifest, followed by scripted text rewrites for every path string in the dependency inventory. Do **not** rely on Obsidian's "Automatically update internal links" UI for this migration; use it only as a manual fallback for a small subset if explicitly chosen.
- **Why closed, specifically:** Obsidian watches the vault and would rewrite links and re-index note caches while the script is still moving files, so two writers would edit the same links; Windows refuses or half-completes a move when the app holds a handle on the file; and the app rewrites `.obsidian/workspace.json` on exit, which would undo any path patch made before it closes.
- **Order:** scaffold → rewrite path strings in files that will move (or record their post-move targets) → move content → patch remaining in-place system/config files per Rule 2 → verify.
- **Auditability:** capture a before/after file list and a `git diff --stat` / `git status` snapshot for review. Because moves are performed via shell, list every moved path in the execution log.

### Phase 5: Post-Flight Verification
- Run post-migration grep audit to assert zero stale path strings remain (search for every old root path: `00_Claude_Admin/`, `01_Core Compass - Vision, Questions, Frameworks/`, `02_Ideas Topics Concepts/`, `03_The Writer's Room/`, `04_Outline/`, `05_Manuscript/`, `06_Worldbuilding/`, `07_Characters/`, `08_Resources/`, `99_Imported Chat Test/`). Exclude exactly these and nothing else: `.git/`, `copilot-conversations/`, `.obsidian/workspace.json` (regenerated on exit), and the eight intentional citations in table E5. Any other hit is a real miss.
- **v1 archive checks:** `v0.01.00/05_Schema_and_Technical/Interdisciplinary Harm Ontology v1.0.3.ttl` exists and still reports `owl:versionInfo "1.0.3"`; all five nonce TTL variants and the key are in `06_…/03_…`; no nonce file sits under `v0.03.01/`. Re-run `validate_ttl.py` against the archived v1 and record the pass/fail in the execution log.
- **Index placement checks:** confirm `_Harm Ontology Bookmark Index.md` sits at `01_Harm_Ontology_Engine/` (not inside a release) and that `v0.03.01/_Harm Ontology v0.03.01 Bookmark Index.md` and `v0.01.00/_Harm Ontology v0.01.00 Bookmark Index.md` each sit at their release root. The topic index already carries a **Releases** line (added 2026-12-02); extend it to the `v0.01.00` index once that is written. Confirm no redirect-only stub remains. Update `_Master Bookmark Index.md` paths to the topic indices (`01_Harm_Ontology_Engine/`, `02_Book_Development/`, and the Global Structural Harm, AI Governance & Safety, Anthropic-S1R and Corpus Governance folders).
- **Rename checks:** for each row of the Rename set, open one wikilink by the old name and confirm it resolves through the alias; confirm the H1 in Part 1 and Part 2 matches the new title.
- **Layer review (deferred decision e):** after the index and backlinks render, review the placement of files inside `01_Core_Model` / `02_Judging_Layer` / `03_Perspectives_and_Catalogs`; move any misfiled note and note it in the log. This is expected, not a failure.
- Run Obsidian internal link integrity check after reopening the vault.
- Confirm `.base` filters, hooks, and `CLAUDE.md` resolve to existing paths.
- Log final migration completion in [[Decisions_Log]] and record the git checkpoint/commit hash used for rollback.

---

## Open Decisions (Sign-off Required Before Execution)

- [x] **Writers Room split (Table C):** approved per-file destinations — keeping dated session notes centralized in `00_Admin_and_Decisions/Admin/Sessions/` per user convention, while moving core technical/ontology artifacts and sandbox essays to their respective semantic hemispheres.
- [x] **Version consolidation (v0.03.01 vs v3.1):** decided. One active line `v0.03.01/`; `v3.1` retired as a branch. Discrepancies a–d resolved 2026-12-02 (see *Resolved* and *Rename set*), e deferred to the post-move review.
- [x] **`v0.01.00/` archive:** decided. The v1.0 line is frozen as its own release (schema, pre-repair original, compendium, crosswalk, migration plan, inventory, nonce testing). Manifest in table F.
- [x] **`Interdisciplinary Harm Ontology.ttl`:** decided — moves to `v0.01.00/05_Schema_and_Technical/_Pre_Repair/`; the repaired v1.0.3 becomes the canonical v1 file.
- [x] **`00_Methods/` charter:** location and boundary rules approved; amended 2026-12-03 — the library is at the vault root, outside `v0.03.01/`, because it serves both hemispheres.
- [ ] **`00_Methods/` seed list:** `Process Working with AI LLM - Problems and Fixes.md` and the four causal-chain notes are moved. Outstanding: extract the `HO-002` / `HO-002.a` method text and the council seating procedure.
- [ ] **New `00_Design_Notes/` folder (Proposed):** confirm the design guide, both design-note parts, the open design note and the vocabulary-placement idea live there rather than in `_Indexes_and_Ledgers/`.
- [x] **Bookmark index placement (2026-12-02):** decided. Every index except the master lives inside the folder it describes: one topic index per subject folder, one iteration index per release folder, no stub that only redirects. `_Harm Ontology Bookmark Index.md` is therefore the topic index (moves to `01_Harm_Ontology_Engine/`, stays live), `v0.03.1` is absorbed, and a v0.01.00 iteration index is to be written.
- [ ] **`02_Ideas Topics Concepts/` triage (Table B + C2):** approve bucket rules and per-group placement, including the v1/v3 split of `ontology/` and `tests/`.
- [x] **`Unfiled Ideas` placement (decided 2026-12-03, author):** lives under `03_Ideas_and_Inquiries/`, not at vault root, and the folder name drops the underscore (`Unfiled Ideas`, not `_Unfiled Ideas` or `Unfiled_Ideas`). Source `02_Ideas Topics Concepts/_Unfiled Ideas/` (43 files) moves there in pass 3 (manifest not yet written).
- [x] **`Peace Can Be Built Intentionally.md` (deleted 2026-12-03):** stays deleted; author declined restore. Recoverable from git (last content commit `0b1625d`) if ever needed. Four live links in `Global Structural Harm` (`GSH-003 Cultural Basis of War`, `_GSH Bookmark Index`, `Schuman Declaration`, `Wajir Peace and Development Committee`) now point at it and will show as unresolved. Whether to repoint or remove those links is **open**; the author decides, nothing is edited until then.
- [x] **`99_Imported Chat Test/`:** keep (decided 2026-12-03, author: "keep the 99 imported chat"). The six notes are kept, not deleted, and file under `03_Ideas_and_Inquiries/Inquiries/Imported_Chat_Tests/` (pass 3 manifest, not yet written).
- [x] **Remaining root files:** confirm `Welcome.md`, `Claude_philosophers.md`, and `agent__new_junk_conversation_test_bookmarking…md` (the compendium, TTL and process note are now decided).
- [x] **Execution method:** scripted PowerShell migration + git checkpoint + Obsidian closed (recommended, reflected in Phase 4), or manual Obsidian drag with scripted rewrite/verify.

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
