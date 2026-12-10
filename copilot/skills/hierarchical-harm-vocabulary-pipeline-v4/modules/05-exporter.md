# Module 05: Exporter (V4)

## Objective
Serialize the ledger to SKOS/TTL deterministically, using only predicates declared in the ontology schema. The exporter is the only writer of RDF in the pipeline; a TTL file produced without it is not a pipeline artifact.

## Inputs
- `ledger` — the validated JSON state (`schemas/ledger-schema.json`).
- `schemas/15-property-spec.json` — the permitted `metadata_15` keys.
- `01_Harm_Ontology_Engine/v0.03.01/05_Schema_and_Technical/ho-def.ttl` — the declared `ho:` classes and properties.

## Territory
| Namespace | Contents in the export |
|---|---|
| `ho:` | predicates only — every predicate this module writes that is not W3C-owned must be declared in `ho-def.ttl`. Plus `rdf:type` values that are `ho:` classes. |
| `hovoc:` | individuals only — the catalog (`skos:ConceptScheme`) and its categories, members, dissents, raw items, passes. **Never a predicate.** |
| `skos:`, `dcterms:`, `xsd:`, `owl:`, `rdfs:` | W3C-owned. Used, never redefined. |

If a needed predicate is missing from `ho-def.ttl`, the fix is a decision plus a schema edit. It is never a local prefix, never an inline declaration in the export, and never a predicate minted inside `hovoc:`.

## Prefix block (fixed order; only the `hovoc:` base varies)
```turtle
@prefix ho:      <https://w3id.org/ho/def#> .
@prefix hovoc:   <CATALOG BASE> .
@prefix skos:    <http://www.w3.org/2004/02/skos/core#> .
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix owl:     <http://www.w3.org/2002/07/owl#> .
@prefix rdf:     <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
@prefix rdfs:    <http://www.w3.org/2000/01/rdf-schema#> .
@prefix xsd:     <http://www.w3.org/2001/XMLSchema#> .
```
`<CATALOG BASE>` is `ledger.scheme.scheme_iri`, used verbatim including its trailing slash. If that field is absent, stop: do not guess a catalog IRI from the run id or the domain.

## Field → predicate mapping
Every non-empty ledger field appears in this table or in *Explicitly not exported*. Nothing else is emitted.

### Scheme (`ledger` root → the catalog resource)
| Ledger field | Predicate |
|---|---|
| `rdf:type` (constant) | `skos:ConceptScheme` |
| `scheme.scheme_label` | `skos:prefLabel` |
| `run_id` | `dcterms:identifier` |
| `domain` | `skos:definition` |
| `active_stage` | `ho:activeStage` |
| `completed_stages[]` | `ho:completedStage` (one triple per item) |
| `roster[]` | `ho:councilMember` |
| `dissents[]` | `ho:dissent` |
| `iteration_log[]` | `ho:iterationPass` |

### Roster → `ho:CouncilMember`
| Ledger field | Predicate |
|---|---|
| `id` | subject IRI `<hovoc base>/<id>` |
| `historical_figure` | `skos:prefLabel` |
| `tradition` | `ho:tradition` |
| `archetype` | `ho:archetype` |
| `dimensions.core_perspective` | `ho:corePerspective` |
| `dimensions.mental_models` | `ho:mentalModels` |
| `dimensions.communication_style` | `ho:communicationStyle` |
| `dimensions.rules_of_engagement` | `ho:rulesOfEngagement` |
| `dimensions.blind_spots_and_friction` | `ho:blindSpotsAndFriction` |
| `rival_ids[]` | `ho:clashesWith` (assert the inverse when one-way; log both IRIs) |

`ho:producedConcept` is derived, not stored: emitted for every concept whose `author_figure` equals the member's `historical_figure` exactly. A roster member may therefore have no produced concepts. If the join is ambiguous (two members share a figure name), emit nothing and log the ambiguity as a warning.

`centroid_note` and `dimension_word_counts` are gate data, not ontology content: they are **not exported** and must not be emitted under any predicate.

### Raw inventory → `ho:RawInventoryItem`
| Ledger field | Predicate |
|---|---|
| `inventory_id` | subject IRI `<hovoc base>/<inventory_id>` |
| `prefLabel` | `skos:prefLabel` |
| `tradition` | `ho:tradition` |
| `archetype` | `ho:archetype` |
| `author_figure` | `ho:authorFigure` |
| `source_text` | `dcterms:source` |
| `verb_of_injury` | `ho:verbOfInjury` |
| `harm_mechanism` | `ho:harmMechanism` |
| `domain_of_impact` | `ho:domainOfImpact` |
| `extraction_notes` | `skos:note` |

### Concept → `skos:Concept`
| Ledger field | Predicate |
|---|---|
| `id` | subject IRI `<hovoc base>/<id>` |
| `metadata_15.<key>` | the predicate named by `<key>` in `schemas/15-property-spec.json` |
| `tradition` | `ho:tradition` (only when `metadata_15` does not supply it) |
| `archetype` | `ho:archetype` (only when `metadata_15` does not supply it) |
| `author_figure` | `ho:authorFigure` |
| `harm_mechanism` | `ho:harmMechanism` |
| `domain_of_impact` | `ho:domainOfImpact` |
| `debate_origin` | `ho:debateOrigin` |
| `neighbor_notes` | `ho:neighborNote` |
| `saturation_notes` | `ho:saturationNote` |
| `broader_ids[]` | `skos:broader` |
| `narrower_ids[]` | `skos:narrower` |
| `related_ids[]` | `skos:related` |
| `close_match_ids[]` | `skos:closeMatch` |
| `status` | `ho:status` |

`metadata_15` is authoritative for anything it contains; the flat record fields fill gaps only. They must agree — on disagreement, emit the `metadata_15` value and log the differing flat value as a warning.

### Dissent → `ho:Dissent`
| Ledger field | Predicate |
|---|---|
| `dissent_id` | subject IRI `<hovoc base>/<dissent_id>` |
| `concept_ids[]` | `ho:concernsConcept` |
| `member_ids[]` | `ho:dissentingMember` |
| `opposing_traditions[]` | `ho:opposingTradition` |
| `summary` | `skos:note` |

### Iteration pass → `ho:IterationPass`
| Ledger field | Predicate |
|---|---|
| `pass_number` | subject IRI `<hovoc base>/pass-<pass_number>` |
| `pass_number` | `ho:passNumber` (`xsd:integer`) |
| `new_concepts_added` | `ho:newConceptsAdded` (`xsd:integer`) |
| `marginal_yield_pct` | `ho:marginalYieldPct` (`xsd:decimal`) |
| `saturation_reached` | `ho:saturationReached` (`xsd:boolean`) |
| `saturation_gate` | `ho:saturationGate` |
| `notes` | `skos:note` |

### Explicitly not exported
- `roster[].dimensions` container object itself — its five children are exported, the object is not.
- `roster[].centroid_note`, `roster[].dimension_word_counts`, `persona_budget` — gate data. Exporting them would publish a quality check as if it were a property of the thinker.
- `metadata_15` keys absent from `15-property-spec.json` — treated as an error, not silently dropped (see Gate 2).
- No field is ever dropped for being long, short, or empty of meaning. Empty or whitespace-only values emit no triple.

## Roster fidelity (verbatim, no compression)

The roster is the run's most detailed artifact and the easiest to damage, because prose invites editing. Three rules, all absolute:

1. **No shortening.** Each of the five dimension strings is copied to its predicate byte-for-byte after newline normalisation. No truncation, no ellipsis, no first-sentence excerpt, no "key points" summary, no re-wrapping, no markdown re-formatting of the author's bullets.
2. **Structure survives.** `mental_models` and `rules_of_engagement` are bullet lists inside one string. Their newlines are content: emit them as `\n` inside the Turtle literal, never collapsed into a space or a semicolon-joined sentence. A reader of the TTL must be able to recover the bullet count.
3. **Word counts are a check, not a decoration.** Recompute `dimension_word_counts` from the strings and compare with the stored values. A mismatch means the persona was edited after stage 01's gate; the run stops and names the member and dimension. Never "update the count to match": that hides the edit.

No second summary of a persona is written anywhere in the output. If a reader wants the short version, the `skos:prefLabel` (the figure's name) is the short version.

### Roster render
The exporter also writes a human-readable roster render. If the run note exists (artifact count and naming are the pending P10–P13 decision), the render is that note's roster section; if it does not, the render is a separate `<run_id>.roster.md`. Either way the content contract is the same: one section per member, in roster order, containing `id`, `historical_figure`, `tradition`, `archetype`, all five dimensions in full, `rival_ids` as links, and the derived `producedConcept` list. Layout rules: dimension prose is printed as its own headed block or blockquote, **never inside a table cell** (tables force wrapping and invite shortening); bullets print as bullets; the file carries no introduction longer than one line. The render is a transcription of the ledger, so it must be diffable against `ledger.roster`: if a sentence is missing from the render, the render is wrong.

Where a member's dimension is present in the ledger but shorter than `persona_budget`, print it anyway and record the shortfall as a warning naming the member, the dimension, and the counted words. The exporter never pads, never re-runs module 01, and never hides a legacy short roster behind a passing render.

## Determinism rules
Two runs over the same ledger must produce byte-identical TTL. Therefore:
1. **Fixed subject order:** scheme, raw inventory (natural sort by `inventory_id`), council members (`id`), concepts (`id`), dissents (`dissent_id`), iteration passes (`pass_number`). Natural sort: `CP-2` before `CP-10`.
2. **Fixed predicate order** per subject: `rdf:type`, `skos:prefLabel`, `skos:altLabel`, `skos:definition`, `skos:scopeNote`, `skos:example`, then the `ho:` predicates in the order of `ho-def.ttl`, then `skos:broader`/`narrower`/`related`/`closeMatch`, then `dcterms:`, then any remainder sorted by IRI as a string.
3. **Fixed object order** within a predicate: for literally-valued fields, the JSON array order; for IRI-valued fields, natural sort by local name.
4. **Fixed formatting:** four-space continuation indent, one predicate per line, ` ;` terminator, `.` on the last, one blank line between subjects, UTF-8 without BOM, LF line endings.
5. **Fixed literal form:** human-readable text is `"..."@en`; enumerated codes, ids, IRIs and dates are plain `"..."`; counts are `"N"^^xsd:integer`; yields `"N.NN"^^xsd:decimal`; booleans `"true"`/`"false"^^xsd:boolean`. Never inherit a language tag or datatype from the ledger.
6. **No clocks, no randomness, no host paths.** No generation timestamp; the only date is `dcterms:created` if the ledger supplies one. Subject IRIs are built from identifiers, never from run order.

## Integrity repairs (apply, then log — never silent)
| Condition | Action |
|---|---|
| `skos:related` asserted one-way | Assert the inverse; log both IRIs. |
| `skos:closeMatch` asserted one-way | Assert the inverse; log both IRIs. |
| `ho:clashesWith` asserted one-way | Assert the inverse (the property is symmetric); log both IRIs. |
| `skos:related` between two concepts already joined by a broader/narrower path | Drop the `related` triple; log it with the path that supersedes it (SKOS S27). |
| `broader_ids` and `narrower_ids` disagree | Treat `broader_ids` as authoritative, add the missing inverse, log the disagreement. |
| `skos:broader` or `skos:related` names an id absent from `concepts` | Drop the triple and log an error with subject and target. Do not create a stub concept. |
| `metadata_15` value is an empty string or empty array | No triple; log as a completeness warning. |
| `pass_number` duplicated | Stop. This is a ledger defect, not a repair. |

Every repair appears in the export report with subject, predicate, object and reason. The report is part of the artifact; a TTL whose repairs are unlisted is incomplete.

## Gate (all must pass; failure writes no file)
1. **Schema gate.** Every predicate emitted is either declared in `ho-def.ttl` or belongs to the W3C allowlist (`skos:`, `dcterms:`, `rdf:`, `rdfs:`, `owl:`, `xsd:`). Any other predicate fails the run with its IRI named.
2. **Coverage gate.** Every ledger field with a non-empty value is either in the mapping tables or in *Explicitly not exported*. Every `metadata_15` key exists in `15-property-spec.json`. An unmapped populated field or an unlisted `metadata_15` key fails the run.
3. **Reference gate.** Every IRI-valued object exists as a subject in the same export.
4. **Identity gate.** Concept ids are unique; dissent ids are unique; `pass_number`s are unique.
5. **Shape check (warn, do not fail).** Report top-concept count, depth histogram, and single-child chains. Structure is P7's gate, not the exporter's; the exporter only makes the shape visible.
6. **Fidelity gate.** Every dimension string in the render is identical to its ledger string; recomputed word counts equal stored `dimension_word_counts`; no roster member's prose was shortened, reflowed, or tabulated. A failed comparison stops the run and names the member and dimension.

Partial output is not permitted. Either the file is written whole and the report says `status: "written"`, or nothing is written and the report says `status: "failed"` with the failing gate.

## Prohibited
- Generating, summarising, expanding, or rewriting any prose. Strings are copied verbatim from the ledger.
- Shortening a persona for layout, a summary, or a "highlights" section. The roster has one form: full.
- Merging, splitting, renaming, or reordering concept identity; dropping a dissent, a pass, or a concept that lacks metadata (export it with its `ho:status` instead).
- Inventing a predicate, a prefix, a catalog IRI, or a language tag.
- Recomputing saturation, marginal yield, or hierarchy.
- Writing into `skos:`, `dcterms:`, or any W3C namespace.

## Output
1. `<run_id>.ttl` in the run directory, with the fixed prefix block, one `owl:Ontology` comment header naming `ho-def.ttl`'s IRI and version.
2. `<run_id>.export-report.json`: `status`, counts per resource class and per predicate, every repair, every warning (including every roster budget shortfall), failing gate if any.
3. The roster render (run note section, or `<run_id>.roster.md`), verbatim per *Roster fidelity*.
4. One line in the chat: `05-exporter — <N> triples, <M> concepts, <K> repairs, status <written|failed>`.
