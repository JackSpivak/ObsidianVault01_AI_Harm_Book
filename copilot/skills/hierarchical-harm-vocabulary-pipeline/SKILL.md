---
name: hierarchical-harm-vocabulary-pipeline
description: Coordinate a multi-stage, cross-platform workflow that builds a calibrated expert council, enumerates and iterates harm concepts, merges them into a SKOS hierarchy, and populates a 15-property metadata schema while preserving full provenance in a single state ledger.
---

# hierarchical-harm-vocabulary-pipeline

> **Superseded.** This copy predates D14 (`hovoc:def#` is deleted) and the count-agnostic property spec. Use [[hierarchical-harm-vocabulary-pipeline-v4]] instead; this file is kept only so old links resolve.

## Purpose
Coordinate a multi-stage, cross-platform workflow that builds a calibrated expert council, enumerates and iterates harm concepts, merges them into a SKOS hierarchy, and populates a 15-property metadata schema while preserving full provenance in a single state ledger.

## Stage Sequence & Gates
Run stages strictly in order unless explicitly resuming from a saved ledger state:

1. `01-council-instantiator` (`modules/01-council-instantiator.md`)
   - Input: Domain scope, target council size, and `schemas/ledger-schema.json`.
   - Output: Calibrated roster (`Historical Figure`, `Tradition`, `Archetype`, and 5 dimensions per member) written to `ledger.roster`.
   - Gate: Every member has a distinct `(Tradition, Archetype)` pair and completes the 4-step calibration check.

2. `02-domain-enumerator` (`modules/02-domain-enumerator.md`)
   - Input: `ledger.roster` and domain framing.
   - Output: Initial candidate harm leaves with stable IDs, `tradition`, `archetype`, `debate_origin`, and `status: "enumerated_unmerged"`.
   - Gate: Every roster member contributes candidate leaves grounded in their tradition and archetype.

3. `03-perspective-iterator` (`modules/03-perspective-iterator.md`)
   - Input: `ledger.roster` and current `ledger.concepts`.
   - Output: Additional non-overlapping harm leaves from blind-spot and edge-case sweeps, plus neighbor comparison and absorption notes.
   - Gate: Stop when marginal new leaf discovery drops below 10% across a full sweep or when the target pass count is reached.

4. `04-metadata-populator` (`modules/04-metadata-populator.md`)
   - Input: Merged `ledger.concepts` and `schemas/15-property-spec.json`.
   - Output: Full 15-property records written to each concept's `metadata_15` object in controlled batches (default: 4 concepts per turn), with `status: "metadata_complete"` once populated.
   - Gate: Every field in `schemas/15-property-spec.json` is populated within length/cardinality rules before marking `metadata_complete`.

## Execution Protocol for Any Chat Interface
- Always read the current `ledger` JSON passed into the turn as the authoritative state.
- Execute only the requested stage or batch size unless told to run a full single-pass draft.
- At the end of each turn, output:
  1. A brief summary of state changes and stage-gate status.
  2. The updated `ledger` JSON block (or full updated ledger when small enough to fit cleanly without truncation).
