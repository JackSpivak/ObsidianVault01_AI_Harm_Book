# Module 04: Metadata Populator (V4)

## Objective
Populate all 15 `skos:`, `dcterms:`, and `hovoc:` properties for concepts in controlled batches while enforcing strict field semantics, provenance separation, and V4 scope-integrity provenance.

## Procedure
1. Read `schemas/15-property-spec.json` and filter `ledger.concepts` for items where `status` is `"merged_metadata_pending"` or `"enumerated_unmerged"` and `metadata_15` is incomplete.
2. Process at most `batch_size` concepts per turn (default: `4`) to prevent output truncation and maintain quality.
3. For each concept in the batch, populate all 15 properties in `metadata_15` according to `schemas/15-property-spec.json`:
   - Keep `hovoc:ontologyHistoryNote` (internal taxonomy/ledger lineage) strictly separate from `hovoc:traditionHistoryNote` (external historical/doctrinal lineage).
   - Keep `hovoc:tradition` and `hovoc:archetype` aligned with the concept's provenance.
   - Ground `dcterms:source`, `skos:definition`, and `skos:scopeNote` in the concept's `source_text` / `harm_mechanism` extraction; do not smuggle in ungrounded abstractions.
   - Preserve scope integrity: where a tradition documents concrete physical/relational/political/institutional impact, reflect it in `skos:definition`/`skos:scopeNote`/`skos:example` rather than only the root thesis.
4. Set concept `status` to `"metadata_complete"` only after all 15 properties pass the spec rules.

## Ledger Output
Update the processed concepts in `ledger.concepts`, report remaining pending count, and set `ledger.completed_stages` to include `"04-metadata-populator"` once zero concepts remain pending.
