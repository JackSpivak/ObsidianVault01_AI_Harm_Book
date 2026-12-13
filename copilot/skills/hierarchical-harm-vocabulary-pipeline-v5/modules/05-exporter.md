# Module 05: Exporter (V5)

## Objective

Serialize the ledger to SKOS/TTL deterministically, using only predicates declared in the ontology schema. The exporter is the only writer of RDF in the pipeline; a TTL file produced without it is not a pipeline artifact.

**This module is now a script.** `scripts/export-ttl.ps1` is the stage; the model's job is to run it and audit its report, not to compose Turtle. The change was accepted 2026-12-10 (see [[Decisions_Log]]): every rule this module already carried — fixed order, fixed formatting, byte-identical output, verbatim strings, no clock, no randomness — is a program's contract, and a 31-concept export at the spec's own ceilings is ~35–40k output tokens, above any single response and linear in category count. Hand-written TTL is now a defect, not a fallback.

## Invocation

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/export-ttl.ps1 `
    <path to run_id.ledger.json> `
    -OutDir <output directory>            # optional, defaults to the ledger's directory
    -SchemaPath <ho-def.ttl>              # optional, defaults to the vault copy
    -SpecPath <concept-property-spec.json>  # optional, defaults to the skill copy
    -Force                                # overwrite an existing .ttl / .roster.md
```

- `-ExecutionPolicy Bypass` is required on this machine: the default policy blocks local scripts. It does not change what the script is allowed to write.
- Exit `0` = TTL and roster written. Exit `1` = a gate failed, no TTL, report written. Exit `2` = an output file already exists and `-Force` was not given; nothing is written, not even the report. Any other exit is a script fault, not a pipeline result.
- Without `-Force`, the script refuses to overwrite an existing `<run_id>.ttl` or `<run_id>.roster.md`. This is deliberate: the 12-08 artifacts are historical and are never overwritten by a test run.
- The script is PowerShell 5.1 (no Python on this machine). It is deterministic, so a re-run over an unchanged ledger is a no-op in content.

## Inputs
- `ledger` — the validated JSON state (`schemas/ledger-schema.json`). Must contain `scheme.scheme_iri`; without it the script stops (precondition gate).
- `schemas/concept-property-spec.json` — the property set: permitted keys, ledger field mapping, render form (text / plain / date / IRI), cardinalities and word budgets. The spec is read at run time; it is the only place a budget is stated numerically. `metadata_15` and its old spec are accepted as legacy on read.
- `01_Harm_Ontology_Engine/v0.03.01/05_Schema_and_Technical/ho-def.ttl` — the declared `ho:` classes and properties. <!-- terminology-ok: model layer --> The script parses `^ho:(\w+)\s+a\s+` to learn both the allowlist and the predicate order, so a schema edit automatically reorders the export; no script edit is needed to add a property.

## Territory
| Namespace | Contents in the export |
|---|---|
| `ho:` | predicates only — every predicate this module writes that is not W3C-owned must be declared in `ho-def.ttl`. Plus `rdf:type` values that are `ho:` classes. <!-- terminology-ok: model layer --> |
| `hovoc:` | individuals only — the catalog (`skos:ConceptScheme`) and its categories, members, dissents, raw items, passes. **Never a predicate.** |
| `skos:`, `dcterms:`, `prov:`, `xsd:`, `owl:`, `rdfs:` | W3C-owned. Used, never redefined. |

If a needed predicate is missing from `ho-def.ttl`, the fix is a decision plus a schema edit. It is never a local prefix, never an inline declaration in the export, and never a predicate minted inside `hovoc:`.

## Prefix block (fixed; only the `hovoc:` base varies)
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
`<CATALOG BASE>` is `ledger.scheme.scheme_iri`, used verbatim including its trailing slash. If that field is absent, the script stops: it does not guess a catalog IRI from the run id or the domain.

## Subject order (fixed by the script)
1. The scheme, `<scheme_iri>` — wrapped in angle brackets, not the `hovoc:` prefix.
2. Council members, natural order by `id`.
3. Raw inventory, natural order by `inventory_id`.
4. Concepts, natural order by `id`.
5. Dissents, natural order by `dissent_id`.
6. Iteration passes, numeric order by `pass_number`.

Natural sort: `CP-2` before `CP-10`. One blank line between subjects.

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

`ho:producedConcept` is derived, not stored: emitted for every concept whose `author_figure` equals the member's `historical_figure` exactly. A roster member may therefore have no produced concepts. If the join is ambiguous (two members share a figure name), nothing is emitted and the ambiguity is logged as warning `ambiguous_produced_concept`.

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
| `properties.<key>` | the predicate named by `<key>`, if the spec lists it (`schemas/concept-property-spec.json`) |
| `metadata_15.<key>` | legacy name for `properties`; read the same way and logged `migrated` |
| a flat field named by a spec entry's `ledger_field` | that entry's `property`, fill-only (for example `neighbor_notes` → `ho:neighborNote`, `tradition` → `ho:tradition`) |
| `node_type` | `ho:nodeType` (plain literal; non-permitted value logged) |
| `top_concept_justification` | `ho:topConceptJustification` (language-tagged text) |
| `broader_ids[]` | `skos:broader` |
| `narrower_ids[]` | `skos:narrower` |
| `related_ids[]` | `skos:related` |
| `close_match_ids[]` | `skos:closeMatch` |
| `status` | `ho:status` (plain literal) |

The flat-field fill list is not hard-coded: the script derives it from each spec entry's `ledger_field`, skipping entries whose `in_metadata_block` is `false`. Adding a property with a flat twin therefore needs no script edit.

`properties` is authoritative for anything it contains; the flat record fields fill gaps only. They must agree — on disagreement, the `properties` value is emitted and the differing flat value is logged as warning `flat_metadata_disagreement`. A `skos:`/`dcterms:`/`prov:`/`ho:` key that the spec does not list is a coverage error. A structural or state key typed into the block is ignored with warning `structural_key_in_properties`; edges are read only from the id arrays.

The literal form is taken from the spec entry's `render`, not inferred from the predicate name:

| `render` | Emitted form |
|---|---|
| `text` | `"..."@en` |
| `plain` | `"..."` (enumerated codes, ids) |
| `date` | `"YYYY-MM-DD"^^xsd:date` |
| `iri` | `<absolute-iri>`; a non-IRI value is dropped, logged as `dropped` and warned `invalid_iri_object` |
| `concept-iri` | never read from the block; resolved from the edge sets |

A concept whose `status` is not `metadata_complete` is still exported, but logged as warning `concept_not_complete`. The exporter does not adjudicate completeness; it makes the state visible.

### Budget and completeness reporting
For every emitted property the script compares the value's word count with the spec's `min_words`/`max_words` (or `*_per_item` for arrays) and warns `word_budget_underflow` or `word_budget_exceeded`. For every required spec property (cardinality starting `1`, `populated_by: 04-metadata-populator`) that is absent, it warns `missing_required_property`, except when `node_type` is `editorialUpperClass` and the property is in the spec's `editorial_upper_class_exemptions`.

These are warnings, not gate failures: the exporter reports what the ledger holds and never rewrites, pads or shortens prose. Stage 04 is where the same rules are a hard gate. A legacy record that predates a budget is exported and named; it is not refused.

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
| `saturation_gate` | `ho:saturationGate` (plain literal) |
| `notes` | `skos:note` |

### Explicitly not exported
- `roster[].dimensions` container object itself — its five children are exported, the object is not.
- `roster[].centroid_note`, `roster[].dimension_word_counts`, `persona_budget` — gate data. Exporting them would publish a quality check as if it were a property of the thinker.
- `properties` / `metadata_15` keys absent from `concept-property-spec.json` — treated as a coverage error, not silently dropped.
- No field is ever dropped for being long, short, or empty of meaning. Empty or whitespace-only values emit no triple and are logged.

## Roster fidelity (verbatim, no compression)

The roster is the run's most detailed artifact and the easiest to damage, because prose invites editing. Three rules, all absolute:

1. **No shortening.** Each of the five dimension strings is copied to its predicate byte-for-byte after newline normalisation. No truncation, no ellipsis, no first-sentence excerpt, no "key points" summary, no re-wrapping, no markdown re-formatting of the author's bullets.
2. **Structure survives.** `mental_models` and `rules_of_engagement` are bullet lists inside one string. Their newlines are content: emitted as `\n` inside the Turtle literal, never collapsed into a space or a semicolon-joined sentence. A reader of the TTL must be able to recover the bullet count.
3. **Word counts are a check, not a decoration.** `dimension_word_counts` is recomputed from the strings and compared with the stored values. A mismatch fails the fidelity gate and names the member and dimension. Never "update the count to match": that hides the edit. A ledger that predates D17 has no stored counts; that is a warning (`no_word_counts`), because there is nothing to compare — not a pass, and not a failure.

No second summary of a persona is written anywhere in the output. If a reader wants the short version, the `skos:prefLabel` (the figure's name) is the short version.

### Roster render
The script writes `<out_dir>/<run_id>.roster.md` on every successful export: one section per member in natural id order, containing `id`, `historical_figure`, `tradition`, `archetype`, `centroid_note` when present, clashes, derived produced-concepts, and all five dimensions in full. Dimension prose is printed as its own headed block, **never inside a table cell**; bullets print as bullets; the file carries no introduction longer than one line. The render is a transcription of the ledger, so it must be diffable against `ledger.roster`: if a sentence is missing from the render, the render is wrong.

`centroid_note` is printed in the render but never exported to the TTL: it is a quality check on the persona, not a property of the thinker.

The script never pads, never re-runs module 01, and never hides a legacy short roster behind a passing render. A member missing `dimensions` fails the fidelity gate; the render still names the member and prints `MISSING` so the failure is legible.

## Determinism rules
Two runs over the same ledger produce byte-identical TTL, and are verified so before the script is trusted (two temp directories, `Get-FileHash` on all three outputs). Therefore:
1. **Fixed subject order** as above.
2. **Fixed predicate order** per subject: `rdf:type`, `skos:prefLabel`, `skos:altLabel`, `skos:definition`, `skos:scopeNote`, `skos:note`, `skos:example`, `skos:editorialNote`, `skos:historyNote`, then the `ho:` predicates in the order they are declared in `ho-def.ttl`, then `skos:broader`/`narrower`/`related`/`closeMatch`, then `dcterms:`, then any remainder sorted by IRI as a string (`prov:` last).
3. **Fixed object order** within a predicate: for literally-valued fields, the JSON array order; for IRI-valued fields, natural sort by local name.
4. **Fixed formatting:** four-space continuation indent, one predicate per line, ` ;` terminator, `.` on the last, one blank line between subjects, UTF-8 without BOM, LF line endings.
5. **Fixed literal form:** human-readable text is `"..."@en`; enumerated codes and ids are plain `"..."`; dates are `"YYYY-MM-DD"^^xsd:date` (the historical 12-08 export's form); counts are `"N"^^xsd:integer`; yields `"N.NN"^^xsd:decimal` (invariant culture); booleans `"true"`/`"false"^^xsd:boolean`; IRI objects are `<...>`, never a quoted string. A language tag or datatype is never inherited from the ledger.
6. **Escaping:** backslash, double quote, tab and newline are escaped (`\\`, `\"`, `\t`, `\n`); all other characters are written as UTF-8. No literal may contain a raw newline.
7. **No clocks, no randomness, no host paths.** No generation timestamp; the only date is `dcterms:created` from the ledger. The header names the *file name* of the source ledger, never its path. Subject IRIs are built from identifiers, never from run order.

## Integrity repairs (apply, then log — never silent)
| Condition | Action |
|---|---|
| `metadata_15` block still used as the property block name | Read it as `concept.properties`; log `migrated` on the record |
| `metadata_15` key still uses the legacy `hovoc:` prefix | Rename to `ho:` (D14) and log `migrated` |
| key is `skos:usageNote` or `skos:usageExample` | Rename to `ho:usageNote` / `ho:usageExample` via the spec's `legacy_key_aliases`; log `migrated` |
| structural key (`skos:broader` etc.) typed into the property block | Ignore it (edges come from the id arrays); log warning `structural_key_in_properties` |
| the same property appears twice with different values in one block | Keep the first; log warning `duplicate_metadata_key` |
| `prov:wasDerivedFrom` object is not an absolute `http`/`https`/`urn` IRI | Drop the triple, log `dropped`, warn `invalid_iri_object` |
| `skos:related` asserted one-way | Assert the inverse; log `symmetrized` |
| `skos:closeMatch` asserted one-way | Assert the inverse; log `symmetrized` |
| `ho:clashesWith` asserted one-way | Assert the inverse (the property is symmetric); log `symmetrized` |
| `skos:related` between two concepts already joined by a broader/narrower path | Drop the `related` triple; log it with the path that supersedes it (SKOS S27) |
| `broader_ids` and `narrower_ids` disagree | Treat `broader_ids` as authoritative, add the missing inverse where the child has no parent, log the disagreement |
| `skos:broader`, `skos:related`, `skos:closeMatch` or a rival/dissent member id names a subject absent from the ledger | Drop the triple and log `dropped` with subject, predicate and target. Never create a stub concept or member. |
| a `broader`/`related`/`clashesWith` edge is a self-loop | Drop and log |
| a property value is an empty string or empty array | No triple; log `empty_metadata_value` |
| `pass_number` duplicated, or any id duplicated within its record type | Stop. This is a ledger defect, not a repair. |

Every repair appears in the export report with `kind`, `subject`, `predicate`, `object` and `reason`. The report is part of the artifact; a TTL whose repairs are unlisted is incomplete.

## Gates (all must pass; failure writes no file)
1. **Precondition gate.** `run_id` present; `scheme.scheme_iri` present and ending in `/`. Missing catalog identity is fatal because it is never guessed.
2. **Schema gate.** Every predicate emitted is either declared in `ho-def.ttl` or belongs to the W3C allowlist (`skos:`, `dcterms:`, `prov:`, `rdf:`, `rdfs:`, `owl:`, `xsd:`). Any other predicate fails the run with its IRI named.
3. **Coverage gate.** Every field present on a ledger object is a known field for its record type; every `properties` (or legacy `metadata_15`) key resolves to a property in `concept-property-spec.json`. An unmapped populated field or an unlisted property key fails the run. Word budgets and missing required values do not fail it: they are warnings, because the exporter reports and stage 04 adjudicates.
4. **Reference gate.** Every `hovoc:` IRI-valued object exists as a subject in the same export.
5. **Identity gate.** Concept ids, dissent ids, roster ids and `pass_number`s are each unique and non-blank.
6. **Fidelity gate.** Recomputed dimension word counts equal the stored `dimension_word_counts`; any roster member missing `dimensions` fails. The gate fails with a message naming member and dimension.
7. **Shape check (warn, do not fail).** The report records top-concept count, top-concept list, depth histogram and single-child parents. Structure is P7's gate, not the exporter's; the exporter only makes the shape visible.

Partial output is not permitted. Either the file is written whole and the report says `status: "written"`, or nothing is written and the report says `status: "failed"` with the failing gate.

## Audit after running (the stage's model half)

Run once, then read the report; do not re-run to "fix" prose. Checklist:

1. `status` is `written`; every entry in `gates` is `pass`.
2. `counts` match the ledger: concepts, roster members, raw items, dissents, passes.
3. Read every entry in `repairs`. Each must be explainable from the ledger; an unexplained repair is a bug in the ledger or the script, never something to write around.
4. Read every entry in `warnings`, grouped by `code`. `no_word_counts` means a pre-D17 ledger (expected for 12-08, never for a new run). `word_budget_exceeded` / `word_budget_underflow`, `missing_required_property`, `concept_not_complete`, `flat_metadata_disagreement`, `invalid_node_type`, `invalid_iri_object` and `ambiguous_produced_concept` must be reported to the author, not silently accepted. On a legacy record, `migrated` repairs for `metadata_15` and the usage keys are expected once and are not a defect.
5. Open the TTL and the roster. Confirm the prefix block, the scheme subject, and that one sampled concept's literals equal the ledger's strings character for character (quotes, dashes, bullets).
6. Report the one-line summary from the script output. The stage is done when the report is audited, not when the file exists.

## Prohibited
- Hand-writing, patching or concatenating TTL. The script is the only writer; a manual edit is invisible to the report and dies at the next export.
- Generating, summarising, expanding, or rewriting any prose. Strings are copied verbatim from the ledger.
- Shortening a persona for layout, a summary, or a "highlights" section. The roster has one form: full.
- Merging, splitting, renaming, or reordering concept identity; dropping a dissent, a pass, or a concept that lacks metadata (export it with its `ho:status` instead).
- Inventing a predicate, a prefix, a catalog IRI, or a language tag.
- Recomputing saturation, marginal yield, or hierarchy.
- Writing into `skos:`, `dcterms:`, or any W3C namespace.
- Running the exporter mid-run, before stage 04 has finished populating metadata, or over a partial ledger. Metadata population is batched by concept for context reasons; the export is not batched, because a concept split across a boundary parses as two half-concepts and no gate catches it until the reference check.

## Outputs
1. `<run_id>.ttl` — the published graph: fixed prefix block, a comment header naming `ho-def.ttl`'s IRI and version, then the subjects in the order above.
2. `<run_id>.export-report.json` — `status`, `failing_gate`, `gates`, `counts`, `triples_by_predicate`, `shape`, `repairs`, `warnings`, `errors`, `identity_errors`, `fidelity_errors`, `coverage_errors`, `outputs`.
3. `<run_id>.roster.md` — verbatim roster render per *Roster fidelity*.
4. One line in the chat: `05-exporter — <N> triples, <M> concepts, <K> repairs, <W> warnings, status <written|failed>`.
