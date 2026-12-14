# Harm Ontology Architecture

This folder holds **engine-wide, version-transcending** architecture notes: the guiding light, structural decisions, and design constraints that apply across ontology versions.

## Contents (scaffold)
- [[Harm Ontology - Architectural Compass]] — overall guiding light / no-drift rule
- [[00-ontology-overview]] — layers, flow, boundaries
- [[01-core-invariants]] — cross-version non-negotiables
- [[02-naming-and-modeling-conventions]] — naming/modeling rules
- [[03-schema-vocabulary-boundary]] — `ho:` / `hosh:` / `hov:` / `hovoc:` boundary
- `adr/` — focused architecture decision records (see `adr/README.md`)

## What belongs here
- Architectural compass / constitution (overall direction and non-negotiables)
- Cross-version architecture decisions and rationale (when not yet settled into [[Decisions_Log]])
- Structural boundaries (engine vs. judging/vocabulary layers, module boundaries, naming/ID rules at the architecture level)
- Pointers to canonical ledgers and indexes

## What does NOT belong here
- **Vault-wide orientation** (belongs in [[_Core Compass Bookmark Index]] / `00_Core_Compass/`)
- **Version-specific proposals, stress tests, or release work** (belongs in the active version folder, e.g. `01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/`)
- **Settled canonical decisions register** (canonical home remains [[Decisions_Log]])
- **Feature/priority ledger rows** (canonical home remains the global ledger in `01_Harm_Ontology_Engine/_Indexes_and_Ledgers/`; version folders may hold a view/release plan only)

## Decision rule
- Applies to the whole vault -> `00_Core_Compass/`
- Applies across ontology versions / defines the engine's shape -> `00_Architecture/` (this folder)
- Applies to a specific release line -> `v0.03.xx/00_Design_Notes/` (or the relevant version subfolder)
- Settled commitment -> [[Decisions_Log]] (canonical; no parallel decision register)
- Prioritization / what to build next -> global canonical ledger in `01_Harm_Ontology_Engine/_Indexes_and_Ledgers/`; version release plan is a view only
