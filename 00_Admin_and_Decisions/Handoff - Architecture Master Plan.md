---
type: session
status: developing
tags: [handoff, vault-architecture, migration]
aliases: [Architecture Master Plan Handoff, Vault Migration Handoff]
created: 2026-12-02
updated: 2026-12-03
workstream: Architecture Master Plan
latest_session: "[[2026-12-02 Architecture Master Plan Session]]"
---

# Handoff — Architecture Master Plan

*Rolling, forward-facing note. Overwrite it at each session close; history lives in the session notes and in git. Attach this note to start a new chat.*

## Status
- The blueprint is [[Architecture_Master_Plan - Engine and Writers Room Separation]]. Its Open Decisions list is the authoritative record of what is approved.
- **Migration is partly done, in three passes:**
  - **Pass 1 (done, commit `0e0c67a`):** engine and Writer's Room. 119 files moved, 3 trashed, 6 references patched. Driven by `RUN - Vault Migration.cmd`; manifest `_Migration_Manifest.csv` (122 rows, approved).
  - **Pass 2 (done, commit `f5300eb`, follow-up `462ead4`):** book-development folders `04_Outline`, `05_Manuscript`, `06_Worldbuilding`, `07_Characters` and `01_Core Compass`. 21 files moved, 4 `.gitkeep` trashed, 10 references patched. Driven by `RUN - Vault Migration Pass 2.cmd`; manifest `_Migration_Manifest_Pass2.csv` (25 rows, approved).
  - **Pass 3 (not started):** the ideas folders. Manifest not yet written.
- Empty folders created so the target tree is complete: `02_Book_Development/Chapters/`, `Worldbuilding/`, `Chronology_and_Timelines/` (each with `.gitkeep`).
- Last commit at handoff: `312a168` (vault backup). The last content commit is `3efaea7`.
- Obsidian must be closed for any move; the launchers close it for you.

## Where we are
- Target tree: four content tiers plus untouched system roots.
  - `00_Admin_and_Decisions/`
  - `00_Methods/` — version-agnostic method library, outside every release.
  - `01_Harm_Ontology_Engine/` — `v0.01.00/` (frozen v1.0 archive) and `v0.03.01/` (active line), plus engine-level `_Indexes_and_Ledgers/`.
  - `00_Core_Compass/` — vault-wide vision, principles, commitments, values and framings (promoted to the root on 2026-12-05; previously `02_Book_Development/Outlines_and_Structure/Core_Compass/`).
  - `02_Book_Development/` — `Outlines_and_Structure/`, `Chapters/`, `Characters/`, `Worldbuilding/`, `Chronology_and_Timelines/`, `Case_Studies_and_Scenarios/`, `The_Writers_Room/`.
  - `03_Ideas_and_Inquiries/` — `Braindumps/`, `Inquiries/`, and `Unfiled Ideas/` (no underscore).
  - `04_Resources/`.
- System roots (`.obsidian/`, `.claude/`, `copilot/`, `.agents/`, `.opencode/`, `.trash/`) stay at vault root and are never restructured; only inventoried path strings are patched in place.
- **Still at vault root, not yet migrated:**
  - `02_Ideas Topics Concepts/` — 118 files across Book Development, `_Unfiled Ideas`, Global Structural Harm, AI Governance & Safety, Anthropic S-1 Risks, Corpus Governance, Research, plus a stray `__pycache__` in `Harm Ontology/`.
  - `08_Resources/` — undecided.
  - `00_Claude_Admin/` — undecided.
  - `99_Imported Chat Test/` — **keep**, file under `03_Ideas_and_Inquiries/Inquiries/Imported_Chat_Tests/` (decided; pass 3 manifest not yet written).

## Decided (2026-12-02 and 2026-12-03)
- **Session notes stay centralized** in `00_Admin_and_Decisions/Admin/Sessions/`. Only artifacts move to semantic folders. Logged in [[Decisions_Log]].
- **`00_Methods/`** lives at the vault root, beside `00_Admin_and_Decisions/` and outside `v0.03.01/` (amended 2026-12-03: the library serves both hemispheres). Method, run and result are kept apart; the five existing method files moved there from `v0.03.01/00_Methods/`.
- **`v0.01.00/` is a frozen archive** of the v1.0 line, including the nonce suite.
- **Version reconciliation:** one active line `v0.03.01/`; `v3.1` retired as a branch. PerspectiveStructure `(original)` and `(revised)` coexist. Old names survive as aliases.
- **Bookmark indices follow the folder they describe**; no redirect-only stubs. The master index stays in admin.
- **Unfiled Ideas (2026-12-03):** lives under `03_Ideas_and_Inquiries/`, *not* at vault root, and the folder name has no underscore: `03_Ideas_and_Inquiries/Unfiled Ideas/`. Source `_Unfiled Ideas/` (43 files) moves there in pass 3.
- **Peace Can Be Built Intentionally (2026-12-03):** deleted, stays deleted. Recoverable from git at `0b1625d`. Four Global Structural Harm links to it were removed in commit `798d333`.
- **Gourmet Cuisine Analogy (2026-12-03):** deleted with Peace; its only tie was to Peace.
- **99 Imported Chat Test (2026-12-03):** keep, not delete.

## Pending (not decided)
- **Table B review groups** (plan Table B, "Medium — review"): `Global Structural Harm` (27), `AI Governance & Safety` (10), `Anthropic S-1 Risks` (11), `Corpus Governance` (2), `Research` (1). Proposed: GSH → `02_Book_Development/Case_Studies_and_Scenarios/Global_Structural_Harm/`; the AI/S-1/corpus/research set → `04_Resources/Research/`. Not confirmed by the author.
- **Book Development (22 BK-* notes):** all are `fileClass: Idea`, status stub/seed. Table B's High rating (→ `Outlines_and_Structure/`) is **wrong for this content**: they are idea notes, not outline. A destination for book-development ideas has not been chosen. Do not move them to `Outlines_and_Structure/`.
- **`08_Resources/`** placement, and its 16 citing notes in `_Unfiled Ideas/`.
- **`00_Claude_Admin/`** placement (holds Decisions_Log and FileClasses; touches more than the book side).
- **`00_Methods/` seed list** (the `HO-002` / `HO-002.a` extraction and the council seating procedure) and **`00_Design_Notes/`** folder confirmation (both unticked in Open Decisions).
- **Layer placement** inside `01_Core_Model` / `02_Judging_Layer` / `03_Perspectives_and_Catalogs` — deferred to post-move review.
- **Remaining root files:** `Welcome.md` (pending), `Claude_philosophers.md` (proposed), and the junk agent import (pending delete).
- **Index follow-ups:** extend the topic index's Releases line to a `v0.01.00` iteration index once it is written; update `_Master Bookmark Index.md` paths (Phase 5).
- **Pass 2 gaps for later:** `CLAUDE.md` names `08_Resources`; `00_Claude_Admin` references remain and are undecided.

## Next step
1. Author confirms the Table B review destinations (GSH and the AI/S-1/corpus/research set) and decides where Book Development ideas belong.
2. Write the **pass 3 manifest** (`_Build_Manifest_Pass3.ps1`) covering only confirmed groups: `_Unfiled Ideas` → `03_Ideas_and_Inquiries/Unfiled Ideas/`, `99_Imported Chat Test` → `03_Ideas_and_Inquiries/Inquiries/Imported_Chat_Tests/`, and any confirmed review groups. Show the rows before anything moves.
3. Rehearse pass 3 on a copy of the vault (as was done for pass 2), fix any preflight failures, then approve.
4. Build `RUN - Vault Migration Pass 3.cmd` + Desktop icon, following the pass-2 pattern (preflight, close Obsidian, checkpoint, move, patch, verify, commit, log).
5. After all passes: retire the empty `02_Ideas Topics Concepts/` and `Harm Ontology/`; decide `08_Resources` and `00_Claude_Admin`; run Phase 5 verification.

## Cautions
- Do not start a move before its manifest is written, shown and approved.
- Do not move `Book Development` notes into `Outlines_and_Structure/` on the strength of the folder name; they are idea notes.
- Do not restore the Peace note. Do not re-link to it.
- Do not scaffold `v3.1_Current/`; the active line is `v0.03.01/`.
- Do not create a root-level `Unfiled Ideas/`; it lives under `03_Ideas_and_Inquiries/`.
- Do not write scratch or backup files into the vault. One was created and removed in this session.
- Do not patch `.obsidian/workspace.json`; Obsidian rewrites it on exit.
- The plan note intentionally cites old paths. Post-flight verification must exclude it, plus `copilot-conversations/`, from "zero stale hits" (plan table E5).
- Use the real plan name: `[[Architecture_Master_Plan - Engine and Writers Room Separation]]`.

## Read first
- [[Architecture_Master_Plan - Engine and Writers Room Separation]] — blueprint, target tree, Table B, Open Decisions (authoritative).
- [[2026-12-02 Architecture Master Plan Session]] — how the design got here.
- [[Decisions_Log]] — settled decisions.
- `_Migration_Manifest.md` and `_Migration_Manifest_Pass2.md` — the approved manifests for passes 1 and 2.

## Previous sessions
- [[2026-12-02 Architecture Master Plan Session]] — plan consolidation, Writer's Room correction, manifest and Phase 4 rewrite.
- 2026-12-03 (this chat, not yet filed as a session note) — passes 1 and 2 executed; Table A book folders moved; Peace deleted and links removed; Unfiled Ideas placement decided; Chronology/Chapters/Worldbuilding created empty.
