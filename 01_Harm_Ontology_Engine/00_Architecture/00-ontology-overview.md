---
fileClass: Reference
type: architecture
status: draft
tags: [ontology/harm, architecture]
aliases: [Harm Ontology Overview, Ontology Overview]
created: 2026-12-14
updated: 2026-12-14
---

# Ontology Overview

*Cross-version overview of the Harm Ontology engine. This is an orientation note, not a version release plan.*

## Purpose
The Harm Ontology supports structured, perspective-relative assessment of harm. It is a descriptive engine: it makes claims, evidence, perspectives, and disagreements explicit without embedding a single final normative verdict in the core model.

## Layers (working map)
- **Core / neutral backbone:** entities, factors, roles, effects, causal chains/situations (what exists, described neutrally where possible).
- **Judging / assessment layer:** assessments, determinations, evaluative standards, horizons, assessors/perspectives (how something comes to count as harm/benefit/remedy under a lens).
- **Perspectives & catalogs:** perspective/tradition structures and vocabulary hubs/spokes used to express lens-specific categories and mappings.
- **Schema & technical artifacts:** TTL/schema/module files and validation/export surfaces (`ho:`, `hosh:`, `hov:`, `hovoc:` split).
- **Design notes / tests / decisions:** proposals and stress tests feed settled decisions; release-specific work lives in version folders.

## Boundaries
- **Global architecture (this folder):** cross-version invariants, conventions, and structural boundaries.
- **Version-specific work:** `01_Harm_Ontology_Engine/v0.03.xx/` (design notes, draft model, schema, tests).
- **Settled commitments:** [[Decisions_Log]].
- **Prioritization:** [[v0.03.01 - Feature Roadmap and Change Ledger]] (canonical global ledger).

## Key references
- [[Harm Ontology - Architectural Compass]]
- [[Architecture_Master_Plan - Engine and Writers Room Separation]]
- [[_Harm Ontology Bookmark Index]]
- [[_Harm Ontology v0.03.01 Bookmark Index]]