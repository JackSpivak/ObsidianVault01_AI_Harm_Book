# Module 05: Exporter (V5)

## Objective

Serialize the ledger to SKOS/TTL deterministically, using only predicates declared in the ontology schema. The exporter is the only writer of RDF in the pipeline; a TTL file produced without it is not a pipeline artifact.

**This module is a script.** `scripts/export-ttl.ps1` is the stage; the model's job is to run it and audit its report, not to compose Turtle.

## Invocation

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/export-ttl.ps1 `
    <path to run_id.ledger.json> `
    -OutDir <output directory>            # optional, defaults to the ledger's directory
    -SchemaPath <ho-def.ttl>              # optional, defaults to the vault copy
    -SpecPath <concept-property-spec.json>  # optional, defaults to the skill copy
    -Force                                # overwrite an existing .ttl / .roster.md
```

- Exit `0` = TTL and roster written. Exit `1` = a gate failed, no TTL, report written. Exit `2` = output exists and `-Force` not given.
- Without `-Force`, never overwrite existing `<run_id>.ttl` or `<run_id>.roster.md`.
- Script is PowerShell 5.1, deterministic; rerun over unchanged ledger is content-identical.

## Inputs
- `ledger` (`schemas/ledger-schema.json`). Must contain `scheme.scheme_iri`.
- `schemas/concept-property-spec.json` (property set / budgets / render forms / legacy aliases).
- `01_Harm_Ontology_Engine/v0.03.01/05_Schema_and_Technical/ho-def.ttl` (declared `ho:` predicates/classes).

## Territory
| Namespace | Contents in the export |
|---|---|
| `ho:` | predicates only (and `ho:` class rdf:type values), must be declared in `ho-def.ttl`. |
| `hovoc:` | individuals only (scheme/categories/members/dissents/raw items/passes). Never a predicate. |
| `skos:`, `dcterms:`, `prov:`, `xsd:`, `owl:`, `rdfs:` | W3C-owned. Used, never redefined. |

Missing predicate => decision + schema edit. Never mint a local/inline predicate.

## Prefix block (fixed; only `hovoc:` base varies)
```turtle
@prefix ho:      <https://w3id.org/ho/def#> .
@prefix hovoc:   <CATALOG BASE> .
@prefix skos:    <http://www.w3.org/2004/02/skos/core#> .
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix prov:    <http://www.w3.org/ns/prov#> .
@prefix owl:     <http://www.w3.org/2002/07/owl#> .
@prefix rdf:     <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
@prefix rdfs:    <http://www.w3.org/2000/01/rdf-schema#> .
@prefix xsd:     <http://www.w3.org/2001/XMLSchema#> .
```
`<CATALOG BASE>` is `ledger.scheme.scheme_iri` verbatim (including trailing slash). Missing => stop.

## Subject order (fixed)
1. Scheme `<scheme_iri>`
2. Council members (natural order by `id`)
3. Raw inventory (natural order by `inventory_id`)
4. Concepts (natural order by `id`)
5. Dissents (natural order by `dissent_id`)
6. Iteration passes (numeric order by `pass_number`)

## Field -> predicate mapping (v5)

### Scheme
`skos:ConceptScheme`; `skos:prefLabel` <- `scheme.scheme_label`; `dcterms:identifier` <- `run_id`; `skos:definition` <- `domain`; `ho:activeStage`; `ho:completedStage[]`; `ho:councilMember[]`; `ho:dissent[]`; `ho:iterationPass[]`.

### Roster -> `ho:CouncilMember`
`skos:prefLabel`, `ho:tradition`, `ho:archetype`, five dimension predicates, `ho:clashesWith`. `ho:producedConcept` derived by exact `author_figure` match (ambiguous => warn, emit none). Gate data (`centroid_note`, `dimension_word_counts`) not exported.

### Raw inventory -> `ho:RawInventoryItem`
`skos:prefLabel`, `ho:tradition`, `ho:archetype`, `ho:authorFigure`, `dcterms:source`, `ho:verbOfInjury`, `ho:harmCategoryMechanism`, `skos:note` (extraction_notes). v5 flat fields `harm_category_target_of_impact` / `harm_category_dimension_of_impact` are ledger fields; emit only if declared predicate exists in ho-def and spec allows (otherwise report as unmapped/ledger-only as applicable).

### Concept -> `skos:Concept`
- `properties.<key>` emitted per spec (authoritative).
- Legacy `metadata_15` read as `properties` and logged migrated.
- Flat spec `ledger_field` fills gaps only where spec allows.
- Structural edges: `broader_ids`/`narrower_ids`/`related_ids`/`close_match_ids` are edge sources.
- `status` -> `ho:status`.
- `top_concept_justification` -> `ho:topConceptJustification` (if present).

**v5 edge/export rule (critical):** emit `skos:broader` only for an edge whose admission record dispositions it as `attested` (`admission[].edge_decisions[]`: matching child/grouping, decision `attested`). Do **not** infer edge validity from the child's `broader_ids` alone. Do not export edges marked `rejected` or `redundant` (redundant kept in record, reported as redundant). `skos:narrower` is the inverse of exported attested broader edges only. No `ho:nodeType` / no 1B editorial export branch.

### Dissent -> `ho:Dissent`
`ho:concernsConcept`, `ho:dissentingMember`, `ho:opposingTradition`, `skos:note`.

### Iteration pass -> `ho:IterationPass`
`ho:passNumber`, `ho:newConceptsAdded`, `ho:marginalYieldPct`, `ho:saturationReached`, `ho:saturationGate`, `skos:note`.

### Explicitly not exported / ledger-only
- Gate data (`centroid_note`, `dimension_word_counts`).
- Proposal/admission workflow records (`concept_proposals`, `proposal_batches`, `admission_recommendations`, `trace_readings`, `admission` edge-decision internals except as needed to determine export) are not emitted as RDF subjects unless schema/spec explicitly maps them.
- `harm_category_target_of_impact` / `harm_category_dimension_of_impact` are ledger-carried until matching predicates are declared in `ho-def.ttl`; exporter must not mint predicates.
- No field dropped for being long/short/meaningful-empty; empty/whitespace emits no triple and is logged.

## Budget and completeness reporting
For every emitted property compare word count to spec budgets (`word_budget_underflow` / `word_budget_exceeded` warnings). Missing required spec properties warn `missing_required_property` (04 is the hard gate). `concept_not_complete` warned when status not `metadata_complete`. Exporter reports; it never rewrites/pads/shortens prose.

## Determinism rules
Byte-identical output for same ledger: fixed subject/predicate/object order; fixed formatting (4-space continuation, one predicate per line, `;` / `.`, blank line between subjects, UTF-8 no BOM, LF); fixed literal forms; escape backslash/quote/tab/newline; no clocks/randomness/host paths.

## Integrity repairs (apply, then log — never silent)
Keep v4 repairs: read `metadata_15` as legacy, rename legacy usage keys via spec aliases, ignore structural keys in properties block (`structural_key_in_properties`), dedupe duplicate metadata key (keep first), drop invalid `prov:wasDerivedFrom` IRI, symmetrize `skos:related`/`skos:closeMatch`/`ho:clashesWith`, drop `related` when broader/narrower path exists (S27), prefer `broader_ids` on disagreement, drop missing target/self-loop edges, no stub subjects. Duplicated ids/pass_number is a ledger defect (stop).

## Gates (all must pass; failure writes no file)
1. **Precondition gate.** `run_id` present; `scheme.scheme_iri` present and ends with `/`.
2. **Schema gate.** Every emitted predicate declared in `ho-def.ttl` or W3C allowlist.
3. **Coverage gate.** Known fields only; property keys resolve to spec. (Budgets/missing required values are warnings.)
4. **Reference gate.** Every `hovoc:` IRI object exists as subject in same export.
5. **Identity gate.** IDs/pass numbers unique and non-blank.
6. **Fidelity gate.** Roster dimension word counts match stored values; members have dimensions.
7. **Shape check (warn).** Top-concept count/list, depth histogram, single-child parents. Also report groupings by attestation status and redundant-edge count (from admission decisions) without failing shape.

Partial output not permitted.

## Audit after running
1. `status` is `written`; gates pass.
2. Counts match ledger.
3. Repairs explainable; warnings reviewed (including redundant/not-exported edges, attestation status summary).
4. Spot-check TTL + roster for byte-for-byte string fidelity.
5. Report one-line summary.

## Prohibited
- Hand-writing/patching TTL.
- Generating/rewriting prose.
- Minting predicates/prefixes/catalog IRIs/language tags.
- Exporting redundant/rejected broader edges.
- Running over partial ledger before 04 finishes.
