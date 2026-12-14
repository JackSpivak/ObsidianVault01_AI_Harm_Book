---
fileClass: Reference
type: architecture
status: active
tags: [ontology/harm, architecture, compass]
aliases: [Harm Ontology Architectural Compass, Ontology Architecture Compass]
created: 2026-12-14
updated: 2026-12-14
---

# Harm Ontology - Architectural Compass

*Engine-wide guiding light. This note defines the overall direction and constraints for the Harm Ontology effort as a whole. It is not a version release plan and not a feature ledger.*

## Scope
- **This note (global / cross-version):** why the engine exists, what it must preserve, and how architectural decisions are organized.
- **Version-specific design/proposals:** active version folders (e.g. `01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/`).
- **Settled commitments:** [[Decisions_Log]] (canonical).
- **Prioritization / roadmap:** [[v0.03.01 - Feature Roadmap and Change Ledger]] (canonical global ledger in `01_Harm_Ontology_Engine/_Indexes_and_Ledgers/`).

## Guiding commitments (summary)
- The Harm Ontology is a **descriptive ontology engine**: it supports structured assessment and comparison; it does not embed a final normative verdict in the core model.
- **Perspectival plurality** is preserved: traditions/disciplines/perspectives may classify the same case differently; disagreement is representable.
- **Separation of concerns:** core model / judging layer / perspectives & catalogs / schema & technical artifacts / design notes / tests evolve with clear boundaries (see [[Architecture_Master_Plan - Engine and Writers Room Separation]]).
- **Versioned evolution:** changes are proposed and stress-tested before becoming settled schema/decision commitments; version folders hold release-specific work.

## Organization rule (no-drift)
- **Global canonical feature/priority ledger:** `01_Harm_Ontology_Engine/_Indexes_and_Ledgers/` (currently [[v0.03.01 - Feature Roadmap and Change Ledger]]). This is the source of truth for what is proposed, prioritized, blocked, settled, or rejected.
- **Version release plan / view:** version folder may contain a release-plan note that links to or filters the global ledger for that version. The version view is **not** a second editable copy.
- **If a generated extract is used:** generate the version extract read-only from the global canonical ledger (never the reverse).
- **Settled decisions:** record in [[Decisions_Log]] and link ledger items to the decision; do not create a parallel decision register.

## Key references
- [[Architecture_Master_Plan - Engine and Writers Room Separation]]
- [[Handoff - Architecture Master Plan]]
- [[Decisions_Log]]
- [[_Harm Ontology Bookmark Index]]
- [[_Harm Ontology v0.03.01 Bookmark Index]]
- [[v0.03.01 - Feature Roadmap and Change Ledger]]
