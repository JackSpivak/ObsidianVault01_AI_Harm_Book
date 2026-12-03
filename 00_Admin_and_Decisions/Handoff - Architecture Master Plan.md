---
type: session
status: developing
tags: [handoff, vault-architecture, migration]
aliases: [Architecture Master Plan Handoff, Vault Migration Handoff]
created: 2026-12-02
updated: 2026-12-02
workstream: Architecture Master Plan
latest_session: "[[2026-12-02 Architecture Master Plan Session]]"
---

# Handoff — Architecture Master Plan

*Rolling, forward-facing note. Overwrite it at each session close; history lives in the session notes and in git. Attach this note to start a new chat.*

## Status
- The blueprint is complete in [[Architecture_Master_Plan - Engine and Writers Room Separation]].
- **Phase 1 is finished.** Both inventories exist as read-only artifacts:
  - `_Migration_Rehearsal.ps1` (+ `CHECK - Migration Rehearsal.cmd`, Desktop and Start-menu shortcuts) — checks the vault against the plan. Last run: `READY - 0 failures`, 99 files across nine folders, all critical files present. Moves nothing.
  - `_Build_Manifest.ps1` → `_Migration_Manifest.csv` + **[[_Migration_Manifest]]** (the same 122 rows, readable in Obsidian) — **119 moves, 3 deletes, 2.3 MB, `CLEAN`**. Moves nothing.
  - Dependency scan: 382 files scanned, **64 carriers**, sorted into patch-in-place / moves-with-references / intentional citations (plan table E).
- **Nothing has been moved, renamed, deleted, or rewritten outside the plan, the handoff and the decisions log.** No migration script has been run.
- The vault is still in its pre-restructure layout.

## Where we are
- Target: **four content tiers** plus untouched system roots.
  - `00_Admin_and_Decisions/`
  - `01_Harm_Ontology_Engine/` — two releases: `v0.01.00/` (frozen v1.0 archive: schema, compendium, inventory, nonce testing) and the active line `v0.03.01/` (now including `00_Methods/` and `00_Design_Notes/`), with `06_Testing_and_Stress_Tests/` (proposals, results, corpus) and an engine-level `_Indexes_and_Ledgers/`. `v3.1_Current/` is retired from the tree: `v3.1` is a November direction label, not a release branch.
  - `02_Book_Development/` — includes `The_Writers_Room/` as a sibling of Outlines, Chapters, Characters, Worldbuilding, Chronology, and Case Studies.
  - `03_Ideas_and_Inquiries/`
  - `04_Resources/`
- System roots (`.obsidian/`, `.claude/`, `copilot/`, `.copilot/`, `.agents/`, `.opencode/`) stay at the vault root. They are never relocated or restructured; only an inventoried path string may be patched in place.
- Migration method chosen: **scripted PowerShell moves + scripted text rewrites**, gated by a git checkpoint and Obsidian being closed. Obsidian's automatic link-update UI is only a fallback.

## Decided (2026-12-02)
- **Session notes stay centralized** in `00_Admin_and_Decisions/Admin/Sessions/` (Table C). Only artifacts move to semantic folders. Logged in [[Decisions_Log]].
- **`00_Methods/` is created** under `v0.03.01/` for technique and skill development; method, run and result are kept apart. Logged in [[Decisions_Log]].
- **`v0.01.00/` is a frozen archive**, not a twin of the active line. The v1.0.3 TTL (the file all early tests used), the pre-repair original, the compendium, the Meta-Category V crosswalk, the migration plan, the inventory scripts and the nonce suite all move there. Manifest: plan table F.
- **Version reconciliation settled:** one line `v0.03.01/`; `v3.1` retired as a branch and the roadmap renamed. PerspectiveStructure `(original)` and `(revised)` coexist; both design-note sets are kept as Part 1 and Part 2 (different content, checked). Old names survive as aliases so existing links still resolve.
- **Compendium and root `.ttl` reassigned:** the compendium is v1 documentation, not a book outline, so both go to `v0.01.00/`.
- **Bookmark indices follow the folder they describe.** Topic index at the subject root (`01_Harm_Ontology_Engine/_Harm Ontology Bookmark Index.md`, `02_Book_Development/_Book Development Bookmark Index.md`), iteration index inside each release (`v0.03.01/`, proposed `v0.01.00/`), and the `_Master Bookmark Index.md` stays in admin as the only exception. No redirect-only stubs. Logged in [[Decisions_Log]].

## Pending (proposed, not decided)
- Layer placement inside `01_Core_Model` / `02_Judging_Layer` / `03_Perspectives_and_Catalogs` — deliberately deferred to the post-move review (plan decision e), when the index and backlinks are visible together.
- `00_Design_Notes/` as a new folder (Proposed) — confirm the design guide, Part 1, Part 2, the open design note and the vocabulary-placement idea live there.
- `00_Methods/` seed list — which files move or are extracted (process note, causal-chain methodology, test suite, session-derived method notes).
- `02_Ideas Topics Concepts/` triage (plan Tables B + C2) — including the v1/v3 split of `ontology/` and `tests/`; where the research and Global Structural Harm folders land.
- Index follow-up: extend the topic index's new Releases line to the `v0.01.00` index once that index is written.
- `99_Imported Chat Test/` — archive into `03_Ideas_and_Inquiries/Inquiries/Imported_Chat_Tests/`, or delete?
- Remaining root files: `Welcome.md`, `Claude_philosophers.md`, and the junk agent import.
- Final confirmation of the scripted execution method.

## Next step
1. **Author reviews [[_Migration_Manifest]]** (122 rows, sorted by destination) and approves or corrects it. This is the gate for the real launcher.
2. Author resolves the remaining Open Decisions in the plan — `00_Methods/` seed list, `00_Design_Notes/`, and the `02_Ideas Topics Concepts/` triage (Table B, 105 files not yet in the manifest).
3. Build `RUN - Vault Migration.cmd` + its own Desktop icon: closes Obsidian, waits for zero processes, takes the checkpoint commit, executes the CSV, applies the table E2 patches, writes the execution log.
4. Only after sign-off: run it, verify (Phase 5), log in [[Decisions_Log]].

## Cautions
- Do not start a move before the manifest and dependency inventory are approved.
- Do not scaffold `v3.1_Current/`: the active line is `v0.03.01/`. v3.1-named notes land in `05_Schema_and_Technical/_Superseded_v3_Drafts/`, not in a second branch.
- Do not duplicate session notes into `00_Methods/`; Methods holds the repeatable procedure, Sessions holds the run.
- Do not rely on Obsidian's "Automatically update internal links" as the primary method.
- Do not move the root `.ttl` until the author decides; the handoff in the Writer's Room says it awaits an archive decision.
- Do not edit vendor/example strings such as the `Daily Notes` sample in `copilot/skills/obsidian-bases/`; they are not vault paths.
- Do not patch `.obsidian/workspace.json`. It is an open-files/backlink cache that Obsidian rewrites on exit; patching it is either overwritten or pointless.
- The plan note itself intentionally cites old paths. Post-flight verification must exclude it (and git internals) from "zero stale hits"; the exact exclusion list is plan table E5.

## Read first
- [[Architecture_Master_Plan - Engine and Writers Room Separation]] — blueprint, target tree, manifest, open decisions, execution prompt.
- [[2026-12-02 Architecture Master Plan Session]] — how the design got here, including the Writer's Room correction.
- [[Decisions_Log]] — settled decisions only; the two 2026-12-02 architecture decisions are logged, the rest of the migration is not.

## Previous sessions
- [[2026-12-02 Architecture Master Plan Session]] — plan consolidation, Writer's Room correction, manifest and Phase 4 rewrite.
