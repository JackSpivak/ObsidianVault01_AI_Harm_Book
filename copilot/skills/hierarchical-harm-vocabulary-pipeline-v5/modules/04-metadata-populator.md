# Module 04: Metadata Populator (V5)

## Objective
Populate the descriptive, provenance and citation properties of every admitted `skos:Concept` in controlled batches, so each record is complete against the spec and preserves source-visible trace. The property set is **not a fixed number**: it is whatever `schemas/concept-property-spec.json` declares with `populated_by: "04-metadata-populator"` (plus flat-field checks declared by spec). Adding a property is a spec edit, never a renumbering of a block.

## Authoritative inputs
- `schemas/concept-property-spec.json` — property names, cardinality, word budgets, citation rules, and `legacy_key_aliases`. Single source.
- `schemas/ledger-schema.json` — record shape. Metadata block is `concept.properties`, keyed by prefixed property name.
- `01_Harm_Ontology_Engine/v0.03.01/05_Schema_and_Technical/ho-def.ttl` — declared predicates. A `ho:` key not declared there must not be written.
- The admitted concept's carried A/B/C material: `source_text`, `harm_category_mechanism`, `harm_category_target_of_impact`, `harm_category_dimension_of_impact`, `judgment_signature`, `source_material`, `boundary_statement`, `trace_attests`, `admitted_from_proposal_id`, `tradition`, `archetype`, `author_figure`, `debate_origin`. Prose must stay inside this evidence; do not reconstruct missing source-visible material from outside the record.

## Procedure
1. Read the spec and take only entries whose `populated_by` is `04-metadata-populator` and whose `in_metadata_block` is not `false`. Structural/lifecycle/flat-carried fields (`skos:broader`, `skos:narrower`, `skos:related`, `skos:closeMatch`, `ho:status`, `ho:topConceptJustification`, and any spec entry with `in_metadata_block: false`) are not typed into `properties`. Placement was written by 03/03b; 04 does not change placement.
2. Filter `ledger.concepts` for records whose `status` is `admitted_metadata_pending` (or legacy `enumerated_unmerged` / `merged_metadata_pending`) or whose required properties/flat fields are incomplete. A record already `metadata_complete` is not rewritten in this pass.
3. Process at most `batch_size` concepts per turn (default: `4`).
4. For each concept, write one entry per in-metadata-block spec property into `concept.properties`, using the prefixed name as key.
5. **Render from admitted material (v5):**
   - `skos:definition` is rendered from the proposal gloss/admitted mechanism material, within budget (15–65 words), mechanism-first.
   - `skos:scopeNote` is rendered from `boundary_statement` (required for grouping; recommended for leaf) plus near-case exclusions, within budget.
   - `prov:wasDerivedFrom` points at the admitted proposal and its trace/source record (absolute IRI where available; use stable ledger/source IRIs per project convention). Do not use bare ids.
   - `ho:ontologyHistoryNote` / `ho:traditionHistoryNote` / `skos:note` render from frozen A/B/C material and admitted placement/edge decisions; do not invent missing source-visible material.
6. **Conditional obligations (v5 1B drop / trace):**
   - `ho:authorFigure` is required for every attested concept.
   - `ho:verbOfInjury` is required only where `trace_attests` is `instance`; it is not required where `trace_attests` is `grouping`.
   - `harm_category_target_of_impact` and `harm_category_dimension_of_impact` are required flat fields for admitted leaf concepts (and must be present when `trace_attests` is `instance`); grouping concepts may omit them unless available.
7. Validate the block and required flat fields against the spec (see *Gate*). Only when every rule passes, set `status: "metadata_complete"`.
8. Report remaining pending count and append `"04-metadata-populator"` to `ledger.completed_stages` once no concept remains pending.

## Property set (from the spec; budgets in words)

| Property | Cardinality | Budget | What it must say |
|---|---|---|---|
| `skos:prefLabel` | 1 | <= 10 | One canonical label, not a synonym list. |
| `skos:altLabel` | 0..n | <= 10 each | Synonyms, legal terms of art, tradition-specific names. |
| `skos:definition` | 1 | 15-65 | The harm mechanism: what is done, to what, by what pathway. |
| `skos:scopeNote` | 1 | 15-60 | Inclusion criteria and near cases excluded; points at neighbour. |
| `skos:note` | 1 | 150-250 | Rich narrative (not a second definition). |
| `skos:example` | 1..3 | 8-45 each | Concrete world-instances. |
| `ho:usageNote` | 0..1 | 40-90 | Assessor test/evidence/mistake to avoid. |
| `ho:usageExample` | 0..2 | 30-60 each | Case stated then classified. |
| `skos:editorialNote` | 0..1 | 25-150 | Caveats/open verification notes. |
| `ho:neighborNote` | 0..1 | 40-120 | Nearest-confusable neighbour and boundary. |
| `skos:historyNote` | 0..1 | 60-250 | General reception/reuse history. |
| `ho:ontologyHistoryNote` | 1 | 150-250 | Category life inside ontology (pass/merge/split/absorption/reversal). |
| `ho:traditionHistoryNote` | 1 | 150-250 | Tradition's own treatment across texts/commentaries. |
| `ho:tradition` | 1 | 1-6 | Roster tradition. |
| `ho:archetype` | 1 | 1-6 | Functional archetype. |
| `ho:authorFigure` | 1 (attested concepts) | <= 8 | Figure whose text anchors the category. Required for every attested concept (1B dropped). |
| `ho:verbOfInjury` | 0..1 (required when `trace_attests=instance`) | <= 12 | Verb the primary text uses. |
| `ho:harmCategoryMechanism` | 1 | 12-60 | Causal pathway as source states it. |
| `ho:debateOrigin` | 1 | 8-60 | Council exchange / admission/realisation origin. |
| `dcterms:source` | 1..n | <= 40 each | Working anchors. |
| `dcterms:bibliographicCitation` | 0..n | <= 60 each | Formatted citation string, carried verbatim. |
| `prov:wasDerivedFrom` | 0..n | IRI only | Link to admitted proposal/trace/source record. |
| `dcterms:created` | 1 | `YYYY-MM-DD` | Date entry created in this catalog. |
| `dcterms:contributor` | 1..n | <= 8 each | Author figure + pipeline stages. |

Flat/structural (not in `properties` block): `harm_category_target_of_impact`, `harm_category_dimension_of_impact` (required for admitted leaf/instance concepts), `broader_ids`, `narrower_ids`, `related_ids`, `close_match_ids`, `status`, `top_concept_justification`, `admitted_from_proposal_id`, `trace_attests`, `source_material`, `judgment_signature`.

## Required vs. allowed-empty
- **Required (in metadata block):** `skos:prefLabel`, `skos:definition`, `skos:scopeNote`, `skos:note`, `skos:example`, `ho:ontologyHistoryNote`, `ho:traditionHistoryNote`, `ho:tradition`, `ho:archetype`, `ho:authorFigure`, `ho:harmCategoryMechanism`, `ho:debateOrigin`, `dcterms:source`, `dcterms:created`, `dcterms:contributor`.
- **Conditionally required:** `ho:verbOfInjury` required when `trace_attests` is `instance`.
- **Required flat fields (not metadata block):** `harm_category_target_of_impact` and `harm_category_dimension_of_impact` for admitted leaf/instance concepts (see gate).
- **Allowed empty:** `skos:altLabel`, `ho:usageNote`, `ho:usageExample`, `skos:editorialNote`, `ho:neighborNote`, `skos:historyNote`, `dcterms:bibliographicCitation`, `prov:wasDerivedFrom` (but do not discard an available value).
- **No 1B exemptions.** Decision 1B editorial-node exemptions are removed.

## Field semantics that are easy to collapse
- **Rich narrative goes in `skos:note`.** 150-250 words; not a second definition.
- **Splits are subproperties, not replacements.** Use the most specific applicable term.
- **Two citation roles, not one.** `dcterms:source` names anchor; `dcterms:bibliographicCitation` is formatted citation; `prov:wasDerivedFrom` points at proposal/trace/source record by IRI.
- **History, ontology history, tradition history.** Internal lineage -> `ho:ontologyHistoryNote`. Doctrinal lineage -> `ho:traditionHistoryNote`. External reception -> `skos:historyNote`.
- **Legacy keys.** Write `ho:usageNote`/`ho:usageExample`; never write `skos:usageNote`/`skos:usageExample`.
- **Scope integrity.** Do not reduce a tradition's harm claims to its root metaphysical thesis.
- **No reconstruction.** 04 renders/validates from frozen A/B/C material + admitted placement/edge decisions. It must not reconstruct missing source-visible material from outside the record.

## Gate (hard; a failed concept is not marked complete)
For each concept in the batch, all of the following must hold:
1. Every required in-metadata-block property in the spec is present and non-blank.
2. Every present value satisfies its cardinality.
3. Every scalar value is inside min/max words; every array item inside item budget. Over-budget prose is rewritten, not truncated.
4. `dcterms:created` matches `YYYY-MM-DD`.
5. Every `prov:wasDerivedFrom` value is an absolute IRI with `http`, `https`, or `urn` scheme.
6. No key outside the spec, no structural key, no `metadata_15` block written by this stage.
7. `ho:tradition` and `ho:archetype` match the persona header; `ho:authorFigure` is present.
8. If `trace_attests` is `instance`, `ho:verbOfInjury` is present and `harm_category_target_of_impact` + `harm_category_dimension_of_impact` are present/non-empty.
9. If `trace_attests` is `grouping`, `ho:verbOfInjury` is not required (may be absent).

A concept that fails any check stays at its previous status and is reported with the failing property/rule.

## Ledger output
- Write `concept.properties` (canonical). Never write a new `metadata_15` block.
- Set flat `status` to `metadata_complete` only after gate passes.
- `ledger.completed_stages` gains `"04-metadata-populator"` when zero concepts remain pending.
- Report: concepts processed, remaining, and gate result per concept.
