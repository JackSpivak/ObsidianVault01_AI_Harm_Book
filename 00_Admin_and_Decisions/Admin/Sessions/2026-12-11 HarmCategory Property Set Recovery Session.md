---
type: session
status: developing
tags:
  - session/harm-ontology
  - session/pipeline
  - session/skos
  - session/schema
aliases: [Property Set Recovery Session, Concept Property Spec Session, Count-Agnostic Spec Session]
created: 2026-12-11
session_date: "2026-12-11"
participants: [Author, "Copilot: opencode/big-pickle"]
source: this chat (no conversation export recorded)
workstream: Harm Ontology / v0.03.01 / pipeline v4 concept property spec + exporter
harvested_through: 2026-12-11
continued_in:
topics: [concept property spec, metadata_15, skos:note, ho:usageNote, ho:usageExample, ho:nodeType, ho:topConceptJustification, ho:neighborNote, ho:saturationNote, dcterms:source, dcterms:bibliographicCitation, prov:wasDerivedFrom, word budgets, exporter gates, legacy migration, determinism]
---

# 2026-12-11 HarmCategory Property Set Recovery

## Summary

The v4 pipeline carried a property contract named for a count — `schemas/15-property-spec.json` — and the name had become the requirement. This session replaced the whole arrangement with a count-agnostic spec, restored the Draft Model properties that the count had pushed out, split the two bundled history-note ideas into declared sub-properties, gave citations three distinct roles, moved every word budget out of prose and into data, and made the exporter read the spec instead of a hard-coded block.

The rule that governed the session is the author's: *"I do not want 15. fifteen was an approximate count at some point and spawned the error as if it were my command."* Nothing in the result is numbered, and no artifact is named for how many properties it holds.

No files were committed by this chat; every change is a working-tree edit.

## The defect

- **The count was load-bearing.** `metadata_15` was both the ledger block name and a claim that the set was complete at fifteen entries. Fields outside it did not get "deferred"; they got dropped, because nothing named them.
- **Dropped Draft Model properties.** `skos:note` (the rich narrative), usage guidance, and `dcterms:bibliographicCitation` were absent from the spec while being described in the Draft Model.
- **Declared but unwired.** `ho:nodeType`, `ho:topConceptJustification`, `ho:neighborNote` and `ho:saturationNote` were declared in `ho-def.ttl` and reachable in the module text, yet had no ledger field, no render rule and no budget. A concept could not pass a coverage gate while carrying them.
- **`skos:closeMatch` was missing entirely,** so the only mapping grade the ledger can express (`close_match_ids`) could not be exported.
- **The two history notes were capped at 55 and 65 words.** Those caps came from compression, not editorial judgement, and they made the split properties useless for the job they were minted to do.

## Decisions made

One row written to [[Decisions_Log]] (2026-12-11, newest); the row carries the numbered clauses, the evidence and the status.

- **Count-agnostic spec.** `schemas/concept-property-spec.json` (schema_version 2.0.0, 33 properties) is the single source; a property is added by adding an entry, never by renumbering a block. `15-property-spec.json` is deleted, not archived in place, and its `supersedes` block records why.
- **`concept.properties` is the canonical ledger block.** `metadata_15` is read as legacy and logged `migrated`; existing runs still export, with warnings instead of a failure.
- **Restore, don't delete.** Every dropped Draft Model field is wired and populated. `ho:usageNote` and `ho:usageExample` were minted because `skos:usageNote` and `skos:usageExample` are not SKOS terms; both are `rdfs:subPropertyOf skos:note`.
- **Splits are specialisations, not replacements.** `ho:ontologyHistoryNote`, `ho:traditionHistoryNote`, `ho:neighborNote` and `ho:saturationNote` are `rdfs:subPropertyOf` their generic SKOS parents (`skos:historyNote`, `skos:historyNote`, `skos:editorialNote`, `skos:note`), so a consumer reading the generic property still sees the value.
- **Rich narrative is `skos:note`, 150–250 words.** No custom `explanation` property: a repo-wide search found none and nothing needs one.
- **Citations split by role.** `dcterms:source` (1..n, the working anchor), `dcterms:bibliographicCitation` (0..n, the verbatim formatted work citation), `prov:wasDerivedFrom` (0..n, absolute IRI object only).
- **Budgets are data.** Every min/max word count lives in the spec; stage 04 populates to it and the exporter validates it.
- **Stage 04 gates, stage 05 reports.** A short note is a diagnostic, not a failed run: the exporter warns, stage 04 adjudicates. Only an unmapped populated field fails the coverage gate.
- **Withdrawn:** the 55/65-word caps on the two history notes, and the idea that fifteen was ever a target.

## What changed

- **Created** `copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/schemas/concept-property-spec.json` — 33 property entries with `populated_by`, `ledger_field`, `render` (`text`/`plain`/`date`/`iri`/`concept-iri`), `cardinality`, min/max word budgets (including `*_per_item`), `budget_source` and a one-line `rule` each; plus `legacy_key_aliases`, `editorial_upper_class_exemptions`, `enforcement` and `supersedes`.
- **Deleted** `schemas/15-property-spec.json`.
- **`ho-def.ttl`** — declared `ho:usageNote` and `ho:usageExample` (`rdfs:subPropertyOf skos:note`); added `rdfs:subPropertyOf skos:editorialNote` to `ho:neighborNote`; removed the usage terms from the pending list; `owl:versionInfo` and `versionIRI` bumped to 0.2; spec-path comment corrected.
- **`scripts/export-ttl.ps1`** — default `SpecPath` is now `concept-property-spec.json`; reads `properties` and, as legacy, `metadata_15` with a `migrated` repair; applies `legacy_key_aliases`; derives the flat-field fill map from each entry's `ledger_field`; renders per `render`; emits `ho:nodeType` (with `invalid_node_type` warning) and `ho:topConceptJustification`; refuses a non-absolute IRI object for `prov:wasDerivedFrom` (`dropped` + `invalid_iri_object`); checks `min_words`/`max_words` and `*_per_item`; reports `missing_required_property` with the `editorial_upper_class_exemptions` skip; adds `prov` to the allowlist and prefix block; new predicate ranks.
- **`modules/04-metadata-populator.md`** — rewritten count-agnostic: per-property budget table, required versus allowed-empty, field semantics, the hard gate, and the ledger output shape.
- **`modules/05-exporter.md`** — spec path, prefix territory, spec-driven concept mapping and render table, budget/completeness reporting, determinism order, the repair list, the gates and the audit codes.
- **`schemas/ledger-schema.json`** — `properties` canonical, `metadata_15` deprecated; added `node_type` (enum) and `top_concept_justification`; concept `required` relaxed to `id, prefLabel, tradition, archetype, status`.
- **`SKILL.md`** (v4) — description and stages 04/05 updated.
- **`schemas/sample-ledger.json`** — `scheme` added; `metadata_15` replaced by `properties`.
- **[[Harm Ontology v0.03.01 Draft Model]]** — the "Standard SKOS Descriptive Properties per Concept" section now points at the spec, states the usage-property minting, the split sub-properties and the three citation roles.
- **Design Note D16** — spec path corrected.
- **v3 `hierarchical-harm-vocabulary-pipeline/SKILL.md`** — one-line "superseded" banner only; not mirrored.

## Validation evidence

Two ledgers, both run through the rewritten exporter.

- **Legacy shape** (`metadata_15`, 31 concepts, no `scheme`, injected for the test): **1386 triples**, all six gates `pass`. Repairs: 155 `migrated`, 30 `symmetrized`, 2 `dropped`. Warnings: 186 `word_budget_underflow`, 93 `structural_key_in_properties`, 55 `no_word_counts`, 31 `missing_required_property`. The warning profile is the diagnosis, not a regression: those notes are compressed (`neighbor_notes` 7–18 words, `saturation_notes` 8–29, `harm_mechanism` 7–19, `debate_origin` 4–13, `scopeNote` 9–21).
- **Migrated `properties` shape:** **1393 triples**, with alias migration (`skos:usageNote` → `ho:usageNote`), an IRI drop exercised, and budget warnings as expected. The `editorialUpperClass` exemption was confirmed by observation, not assumed.
- **Determinism:** two consecutive runs produced byte-identical output — SHA-256 matched on all three files.

## Known gaps (not fixed here)

- `skos:inScheme` and `skos:hasTopConcept` are still not emitted. Home is asserted by the concept IRI and read by query; the triple is missing.
- `ho:nodeType` and `ho:topConceptJustification` are now exportable, but **stage 03 does not write them yet**, so a real run exports nothing there. `ho:saturationNote` is likewise still `populated_by 03`.
- The 2026-12-10 ledgers fail the coverage gate on pre-existing unmapped top-level and dissent keys (`run_seed`, `deliberation_mode`, `trajectory_hash`, `turns`, `candidate_deltas`, `projections`; `turn_ids`, `target_claim_or_recommendation`, `non_negotiable_principle`, `failure_mode`, `conditions_under_which_it_holds`). That is a separate defect and was left alone.
- The S27 `related` drop is still a logged repair, not refuse-and-report.
- No SHACL shapes were written for the new spec; the enforcement is the exporter's own check.

## Original wording

> "I do not want 15. fifteen was an approximate count at some point and spawned the error as if it were my command."
- **Attribution:** Author

## Artifacts touched

- **Created:** this note; `schemas/concept-property-spec.json`.
- **Edited:** [[Decisions_Log]]; `ho-def.ttl`; `scripts/export-ttl.ps1`; `modules/04-metadata-populator.md`; `modules/05-exporter.md`; `schemas/ledger-schema.json`; `schemas/sample-ledger.json`; `SKILL.md`; [[Harm Ontology v0.03.01 Draft Model]]; Design Note D16; v3 `SKILL.md` (banner); [[Handoff - Mapping Edges and Catalog Conformance]] (dangling spec path and the `closeMatch` item corrected); [[Design Note - Enumeration and Dialog Rules - Sequence, Rationale, Effects and Side Effects (review)]] (one dated revision paragraph; findings left as written).
- **Deleted:** `schemas/15-property-spec.json`.
- **Not rewritten:** the 2026-12-10 session notes, and the review note's findings that name the old spec path — records of what was read and run. The review note gained only the dated revision paragraph above; nothing in its findings was edited.

## Follow-ups

- [ ] Stage 03: write `node_type` and `top_concept_justification`; decide whether a top-concept justification is required or optional for a non-`editorialUpperClass` root.
- [ ] Emit `skos:inScheme` from the perspective declaration (blocked on S54's `ledger.perspective` being written by stage 01).
- [ ] Emit `skos:hasTopConcept` per catalog from the same declaration.
- [ ] Map the 02b top-level keys and extended dissent keys into the exporter's known-key lists, so the 12-10 runs stop failing coverage.
- [ ] Switch the S27 drop to refuse-and-report with a report line naming the pair and the condition.
- [ ] Review whether `ho:status` belongs in the concept block at all, or should stay a run-local field.
- [ ] Consider SHACL shapes generated from the spec, so the same contract is checkable outside the exporter.
