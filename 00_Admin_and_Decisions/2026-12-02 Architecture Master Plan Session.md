---
type: session
status: archived
tags: [admin, vault-architecture, migration, session]
aliases: [Architecture Master Plan Session, Vault Migration Session]
created: 2026-12-02
session_date: 2026-12-02
participants: [Author, "Copilot for Obsidian (Big Pickle)"]
source: Obsidian Copilot chat — Architecture Master Plan
workstream: Architecture Master Plan
harvested_through: 2026-12-02 (chat close)
continued_in:
topics: [vault-architecture, migration, ontology-engine, book-development, writers-room, relocation-manifest]
---

# 2026-12-02 Architecture Master Plan Session

## Summary
- Consolidated the vault restructuring blueprint into [[Architecture_Master_Plan - Engine and Writers Room Separation]].
- Settled the target as **four content tiers** plus untouched system roots, with the Writer's Room inside Book Development.
- Added versioned ontology testing laboratories and a full Relocation Manifest (Tables A–E).
- Replaced "Obsidian-Managed Moves" with a scripted, git-checkpointed migration and a post-flight verification pass.
- No files were moved, renamed, deleted, or rewritten outside the plan note; no migration script was run.

## Decisions made
- **Four content tiers:** `00_Admin_and_Decisions/`, `01_Harm_Ontology_Engine/`, `02_Book_Development/`, `03_Ideas_and_Inquiries/`, `04_Resources/`.
- **Writer's Room is part of Book Development**, a sibling of Outlines, Chapters, Characters, Worldbuilding, Chronology, and Case Studies — not a separate root hemisphere.
- **Monolithic version snapshots** for the ontology: `v0.03.01/` and `v3.1_Current/`, each mirroring the same layer structure.
- **Testing laboratory per version:** `06_Testing_and_Stress_Tests/` with `01_Test_Proposals_and_Plans/`, `02_Test_Results_and_Runlogs/`, `03_Test_Corpus_and_Artifacts/`.
- **"Content Moves, Systems Stay":** system directories are never relocated; only an inventoried path string inside one may be patched in place.
- **Two inventories before execution:** a Dependency Inventory (stale path strings) and a Relocation Manifest (old → new per file), with a sign-off gate.
- **Scripted migration is the recommended method:** git checkpoint, Obsidian closed, `Move-Item` plus scripted rewrites, verification script.
- Recorded in the plan; **not yet logged in [[Decisions_Log]]**.

## How the thinking moved
- The plan first treated the Writer's Room as a top-level creative hemisphere, separate from Book Development.
- The author corrected that: the Writer's Room is a casual writing sandbox, and a writing sandbox is part of developing a book. It therefore became a subfolder of `02_Book_Development/`, a sibling to the structured book folders.
- Root numbering shifted from five content tiers to four as a result; every path reference, manifest table, phase, and open decision was renumbered consistently.
- Phase 4 originally said "Obsidian-Managed Moves" and relied on automatic link updates. Corrected after confirming that no Obsidian UI-automation tool is available in this session, and that scripted moves are more auditable and reversible with git.
- The plan lacked per-file old → new mapping. Added the Relocation Manifest, with explicit per-file tables for the Writer's Room and root files, bucket rules for `02_Ideas Topics Concepts/`, and a commitment to a machine-materialized row-per-file catalog in Phase 1.
- Clarified the "systems stay" rule: the folders never move, but a specific inventoried path string inside a hook, rule, or skill may be patched in place.

## Concepts introduced
- **Relocation Manifest:** the per-file old → new map, distinct from the dependency inventory. (Promote? already captured in the plan.)
- **Two inventories:** dependency vs relocation. (Keep in the plan.)
- **"Content Moves, Systems Stay":** the operational boundary rule. (Keep in the plan.)

## Open questions
- Which Harm Ontology files belong in `v0.03.01/`, `v3.1_Current/`, or `_Indexes_and_Ledgers/`?
- Does `Interdisciplinary Harm Ontology.ttl` stay at the vault root?
- Is `99_Imported Chat Test/` archived or deleted?
- Where do the compendium, process note, welcome note, philosophers note, and junk agent import go?
- Is the Writer's Room per-file split (plan Table C) approved as proposed?
- Scripted migration vs manual drag: confirm scripted.

## Original wording
> "caught a mistake. writers room belongs in book development. it is a sibling to the other subfolders. writing sandbox is part of what it takes to develop a book"
- **Attribution:** Author

> "in the past the writers room was sibling to not parent of all the things that are now under it. maybe the parent is xx_AI Harm Book/s or somehting like that"
- **Attribution:** Author

## External references
| Reference | Used for | Status (verified / from memory / unverified) |
|---|---|---|
| Anthropic computer-use documentation | Confirming desktop UI automation exists but is not available in this session | Verified via web search, 2026-12-02 |

## Artifacts touched
- Edited: [[Architecture_Master_Plan - Engine and Writers Room Separation]] (intent, tree, rule, phases, manifest, open decisions, execution prompt).
- Read: `00_Claude_Admin/Templates/Handoff.md`, `00_Claude_Admin/Templates/Session.md`, [[Handoff - Harm Ontology]], [[2026-11-28 Harm Ontology Membership and Vocabulary Session]].
- Created: this session note and [[Handoff - Architecture Master Plan]].
- Not touched: all content folders, `.claude/`, `.obsidian/`, `copilot/`, and the root `.ttl`.

## Follow-ups
- [ ] Author resolves the Open Decisions checklist in the plan.
- [ ] Generate the row-per-file Relocation Manifest from plan Tables A–E.
- [ ] Run the exhaustive Phase 1 dependency inventory (`.md`, `.ps1`, `.json`, `.base`, `.canvas`, plugin `data.json`).
- [ ] Produce the executable package and verification script for review.
- [ ] Git checkpoint, close Obsidian, execute, post-flight verify, log in [[Decisions_Log]].

## Closing checklist
A session = one Copilot chat, from its first message to this checklist. Pauses don't end it.
- [x] Harvest new ideas (incremental, from `harvested_through`)
- [x] Update `harvested_through`
- [x] Add anything after the last update to this note
- [x] Rewrite the workstream's Handoff note (forward-facing, short)
- [x] Set `status: archived`; `continued_in` left blank until the next session note exists
- [ ] Rename the chat in Copilot history: "[CLOSED] Architecture Master Plan → see session note"
- [ ] Start a new chat with [[Handoff - Architecture Master Plan]] attached

## Related
- [[Architecture_Master_Plan - Engine and Writers Room Separation]]
- [[Handoff - Architecture Master Plan]]
- [[Decisions_Log]]
