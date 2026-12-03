---
fileClass: DesignIdea
type: design-idea
status: decided
bookmark: draft
created: 2026-12-02
tags: [admin, vault-architecture, migration]
aliases: [Vault Migration Master Plan, Schema and Narrative Separation Plan]
---

# Vault Architecture Migration: Separating Ontology Engine from Book Development and Sandbox

## High-Level Intent
- **Separation of Concerns:** Separate the rigorous, formal engineering of the Interdisciplinary Harm Ontology (the "Engine") from structured book work (outlines, chapters, characters, chronology) and creative writing exercises (the Sandbox).
- **Co-evolution:** Keep all hemispheres in a single Obsidian vault so they continuously inform each other (ontology informs narrative scenarios; narrative cases test the ontology).
- **Time-Versioned Ontology Releases:** Structure the ontology branch to support immutable version snapshots (`v0.03.01`, `v3.1`, etc.) so historical models and schema-vocabulary layers remain intact and referenceable.

## What This Will Enable
1. **Frictionless Engineering:** A dedicated zone (`01_Harm_Ontology_Engine/`) for TTL files, SHACL shapes, SKOS catalogs (`hovoc:`), formal decisions, and structured ontology testing laboratories.
2. **Creative Sandbox:** A dedicated space (`02_The_Writers_Room/`) for exploratory prose samples, writing exercises, and narrative fragments that aren't yet formal manuscript chapters.
3. **Structured Manuscript Production:** A dedicated space (`03_Book_Development/`) housing all official outlines, chapters, characters, worldbuilding, chronology, and case studies.
4. **Structured Intake & Resources:** A clean capture point (`04_Ideas_and_Inquiries/`) for raw braindumps, and `05_Resources/` for external reference material.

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
│   📂 v0.03.01/                          <— (Historical / Draft Snapshot Version)
│   │   ├── 📂 01_Core_Model/             <— (Factors, CausalRoles, Effects, Chains, AffectedEntities)
│   │   ├── 📂 02_Judging_Layer/          <— (Assessments, HarmDeterminations, Horizons, Standards)
│   │   ├── 📂 03_Perspectives_and_Catalogs/<— (PerspectiveTypes, Council Schemes, hovoc: Vocabularies)
│   │   ├── 📂 04_Remedies_and_Procedures/  <— (AssessmentProcedure, Remedies, Enforcement, Obligations)
│   │   ├── 📂 05_Schema_and_Technical/   <— (TTL files, SHACL shapes, DUL mappings, Migration plans)
│   │   └── 📂 06_Testing_and_Stress_Tests/ <— (Ontology testing laboratory)
│   │       ├── 📂 01_Test_Proposals_and_Plans/     <— (Planned test suites, competency questions)
│   │       ├── 📂 02_Test_Results_and_Runlogs/     <— (Completed test runs, nonce results, gap analyses)
│   │       └── 📂 03_Test_Corpus_and_Artifacts/    <— (Poems, news articles, historical accounts, post-mortem cases)
│   📂 v3.1_Current/                      <— (Active Development Version mirroring the layers above)
│   └── _Harm Ontology Bookmark Index.md
│
📂 02_The_Writers_Room/                   <— (Creative sandbox: writing exercises, prose fragments, exploratory drafts)
│
📂 03_Book_Development/
│   📂 Outlines_and_Structure/        <— (Root pages, chapter mappings, pitch docs)
│   📂 Chapters/                      <— (Official technical and popularized book chapters)
│   📂 Characters/                    <— (Character profiles, actor sheets, development arcs)
│   📂 Worldbuilding/                 <— (World settings, lore, systems context)
│   📂 Chronology_and_Timelines/      <— (Historical timelines, event sequencing)
│   └── Case_Studies_and_Scenarios/    <— (Airlines, nuclear safety, AI governance toy cases)
│
📂 04_Ideas_and_Inquiries/
│   📂 Braindumps/                        <— (Raw dictations & unrefined voice notes)
│   📂 Inquiries/                         <— (Bookmarked conversation branch points)
│   └── Unfiled_Ideas/                    <— (Harvested seeds waiting for graduation)
│
📂 05_Resources/                          <— (External PDFs, EPUBs, reference material)
│
📂 copilot/                               <— (SYSTEM MANAGED — DO NOT MOVE OR MODIFY)
│   ├── 📂 projects/                      <— (Copilot projects workspace)
│   ├── 📂 copilot-conversations/         <— (Auto-saved chat transcripts)
│   └── 📂 skills/                        <— (Copilot skills: harm-ontology-gap-analyst, etc.)
│
📂 .claude/                               <— (SYSTEM MANAGED — DO NOT MOVE OR MODIFY)
│   └── 📂 skills/                        <— (Claude agent tooling & skill instructions)
│
📂 .obsidian/                             <— (SYSTEM MANAGED — DO NOT MOVE OR MODIFY)
│   └── (Core app settings, community plugins, hotkeys)
│
├── CLAUDE.md                             <— (General agent instructions & vault guidelines)
└── Interdisciplinary Harm Ontology.ttl   <— (Master TTL file)
```

---

## Migration Principle & Best Practice Rule
> **"Content Moves, Systems Stay."**
> 
> * **Rule 1 (User & Author Content):** All markdown notes, TTL schemas, resources, and human-authored artifacts are migrated into the new semantic hemispheres (`01_Harm_Ontology_Engine`, `02_The_Writers_Room`, `03_Book_Development`, `04_Ideas_and_Inquiries`, `05_Resources`).
> * **Rule 2 (System, Plugin & AI Folders):** All system-managed, plugin-managed, and AI tool directories (`.obsidian/`, `.claude/`, `copilot/`) remain **strictly untouched** at the vault root. Their internal paths and files are managed exclusively by their respective host applications and must never be manually relocated or restructured.

---

## Narrative Migration Plan

### Phase 1: The Dependency Discovery & Inventory (Pre-Flight Audit)
- Run comprehensive grep scans across all `.md`, `.ps1`, `.json`, and skill configuration files for old path strings.
- **Known Pre-Flight Dependencies (Discovered via initial grep):**
  1. **Master Instruction / Rules:** `CLAUDE.md` and `.claude/rules/*.md` reference `02_Ideas Topics Concepts/`.
  2. **Automation Hooks:** `.claude/hooks/unfiled-check.ps1` has a hardcoded path navigation (`..\..\02_Ideas Topics Concepts`).
  3. **Obsidian Bases:** `02_Ideas Topics Concepts/Global Structural Harm/GSH Status.base` uses `file.inFolder("02_Ideas Topics Concepts/Global Structural Harm")`.
  4. **Handoffs & Guides:** `03_The Writer's Room/Handoff - Harm Ontology.md` and related notes cite relative paths to ontology directories.
- Compile a pre-flight report listing every file, script, hook, and skill containing hardcoded paths and their exact before/after mapping.
- Review and approve the inventory report before execution.

### Phase 2: Updating System Files, Hooks, and Agent Skills
- Update `CLAUDE.md` to reflect root structures and new paths.
- Update `.claude/` rules/hooks (e.g., `unfiled-check.ps1`) to point to `04_Ideas_and_Inquiries/`.
- Inspect and update Copilot custom skills for path consistency.

### Phase 3: Scaffolding the New Top-Level Topography
- Create all core content folders and subfolders (`00_Admin_and_Decisions`, `01_Harm_Ontology_Engine`, `02_The_Writers_Room`, `03_Book_Development`, `04_Ideas_and_Inquiries`, `05_Resources`).

### Phase 4: Migrating Content Files (Obsidian-Managed Moves)
- Relocate admin templates, ontology version branches, book development files (characters, chronology, worldbuilding, chapters), sandbox notes, and intake folders. Let Obsidian automatically update incoming/outgoing wikilinks.

### Phase 5: Post-Flight Verification
- Run post-migration grep audit to assert zero stale path strings remain.
- Run Obsidian internal link integrity check.
- Log final migration completion in [[Decisions_Log]].

---

## Rigorous Execution Prompt
*(To be used to generate the precise executable script and audit report when ready to migrate)*

> "Act as a rigorous Principal Systems Architect and Automated Migration Engineer. We are about to execute the vault restructuring plan for our Obsidian vault. Do not give me high-level summaries or conversational pleasantries. Generate a comprehensive, 100% complete, executable operational migration plan that includes:
> 
> 1. **Exhaustive Inventory of Every Artifact:** A complete catalog of every system config, PowerShell hook (`.ps1`), Claude rule (`.md`), Copilot skill (`SKILL.md`), TTL file, and markdown index that references old paths, along with their exact old path and precise new target path.
> 2. **The Exact Executable Execution Sequence:** Provide step-by-step shell commands, PowerShell scripts (using robust path-handling like `Join-Path`) or atomic file-moving operations that can be programmatically verified rather than relying on manual drag-and-drop.
> 3. **Link & Dependency Integrity Safeguards:** Specific checks to ensure relative path assumptions in scripts (like `unfiled-check.ps1` navigating parent directories with `..\..\`) are precisely recalculated so scripts don't break upon relocation.
> 4. **Post-Migration Automated Verification Script:** A PowerShell or regex-based audit script that runs at the very end to programmatically assert that zero stale path strings remain anywhere in the vault.
> 
> Review the current vault state, audit all dependencies, and output this complete operational package for my final code review before any execution begins."
