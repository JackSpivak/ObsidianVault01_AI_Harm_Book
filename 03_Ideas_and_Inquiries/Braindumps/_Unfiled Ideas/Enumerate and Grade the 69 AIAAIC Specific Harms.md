---
fileClass: Inquiry
type: inquiry
status: seed
bookmark: draft
kind: ontology
kind_status: provisional
canonical_id:
territory: new
spawned_by: "[[agent__show_how_the_current_v0.03.01_core_model_represents_causal_chain@20261203_174200]]"
tags:
  - ontology/vocabulary
  - research/aiaaic
aliases:
  - 69 AIAAIC specifics
created: 2026-12-06 3:11 PM
---

# Enumerate and Grade the 69 AIAAIC Specific Harms

## Topic / question
- Carry all 69 AIAAIC specific harms into a table with their type, definition, proposed hub family, and mapping grade — then decide which of them become `skos:narrower` concepts and which collapse to `ObjectOfHarm` or `AffectedEntity` values.

## Statement of intent
- The comparison in [[Design Idea - Import AIAAIC as a Graded SKOS Catalog]] depends on a grain it does not yet have. Without the enumeration, "borrow AIAAIC's operational grain" is a promise rather than a plan.

## Why this diverges
- The chat offered the enumeration ("Want the 69 specific harms enumerated per type? They are in Appendix A and can be pulled exactly") and the next message moved to a different request. The branch was deferred rather than declined.
- *Judgment call:* the deferral is by the user moving on, not an explicit "come back to this". Reject this inquiry freely.

## Anticipated direction
- One table, 69 rows. Columns: type, specific harm, definition (verbatim or condensed), proposed hub, grade, bearer note.
- Then a second pass that marks the rows where the label is a mechanism rather than a harm.

## Conceptual territory
- `hovoc:` vocabulary layer; graded SKOS mapping; `ObjectOfHarm`; `AffectedEntity`; AI incident annotation.

## Lineage
- Abercrombie et al., arXiv:2407.01294v2, Appendix A (lines 682–1044 hold all 69 definitions).
- [[AIAAIC Nine Harm Types - Structure, Coverage and Misfit]] for the structural reading.

## Notes
- The raw source is already saved outside the vault at `C:\Users\conta\.local\share\opencode\tool-output\tool_24506b8a6001oXDwjdCxcNNz9R` (the fetched arXiv HTML). Read from the paper, not from memory.
