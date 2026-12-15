# Module 04: Metadata Populator (V5)

## Objective
Populate the descriptive, provenance and citation properties of every `skos:Concept` in controlled batches, so that each record is complete against the spec, keeps editorial and doctrinal history apart, and preserves the full scope of the source text. The property set is **not a fixed number**: it is whatever `schemas/concept-property-spec.json` declares with `populated_by: "04-metadata-populator"`. Adding a property is a spec edit, never a renumbering of a block.

## Authoritative inputs
- `schemas/concept-property-spec.json` — property names, cardinality, word budgets, citation rules and the `legacy_key_aliases` map. This file is the single source; the module paraphrases it, it does not replace it.
- `schemas/ledger-schema.json` — the record shape. The block to write is `concept.properties`, keyed by prefixed property name.
- `01_Harm_Ontology_Engine/v0.03.01/05_Schema_and_Technical/ho-def.ttl` — the declared predicates. A `ho:` key that is not declared there must not be written.
- The concept's own `source_text`, `harm_category_mechanism`, `domain_of_impact`, `tradition`, `archetype`, `author_figure` and `debate_origin` — the evidence the prose must stay inside.

## Procedure
1. Read the spec and take only the entries whose `populated_by` is `04-metadata-populator` and whose `in_metadata_block` is not `false`. Structural links (`skos:broader`, `skos:narrower`, `skos:related`, `skos:closeMatch`) and lifecycle state (`ho:status`, `ho:nodeType`, `ho:topConceptJustification`) belong to stage 03 and 03b and are carried as flat ledger fields; never type them into `properties`. Placement (`skos:broader`, `skos:narrower`, `ho:nodeType`, `ho:topConceptJustification`) is written only by 03b.
2. Filter `ledger.concepts` for records whose `status` is `enumerated_unmerged` or `merged_metadata_pending`, or whose `properties` block is incomplete. A record already `metadata_complete` is not rewritten in this pass.
3. Process at most `batch_size` concepts per turn (default: `4`). The limit exists to keep each concept's prose at full budget; it is not a target to fill.
4. For each concept, write one entry per spec property into `concept.properties`, using the prefixed name as the key. Never write a tenth property because the others were short, and never skip a required one because the batch is large.
5. Validate the block against the spec (see *Gate*). Only when every rule passes, set `status: "metadata_complete"`.
6. Report the remaining pending count and append `"04-metadata-populator"` to `ledger.completed_stages` once no concept remains pending.

## Property set (from the spec; budgets in words)

| Property | Cardinality | Budget | What it must say |
|---|---|---|---|
| `skos:prefLabel` | 1 | ≤ 10 | One canonical label, not a synonym list. |
| `skos:altLabel` | 0..n | ≤ 10 each | Synonyms, legal terms of art, tradition-specific names. Labels, not definitions. |
| `skos:definition` | 1 | 15–65 | The harm mechanism: what is done, to what, by what pathway. No examples, no scope carve-outs. |
| `skos:scopeNote` | 1 | 15–60 | Inclusion criteria and the near cases this category excludes. Points at the neighbour; does not restate the definition. |
| `skos:note` | 1 | 150–250 | The rich narrative: why this counts as a harm, how it is lived, what turns on it. This is the long-form carrier — not a longer definition, not a history note. |
| `skos:example` | 1..3 | 8–45 each | Concrete world-instances of the phenomenon. An instance, not an application of the label. |
| `ho:usageNote` | 0..1 | 40–90 | The test an assessor runs, the evidence that settles it, the mistake to avoid. |
| `ho:usageExample` | 0..2 | 30–60 each | A case stated and then classified with this category, showing the reasoning. |
| `skos:editorialNote` | 0..1 | 25–150 | Caveats and open verification notes that fit neither split below. |
| `ho:neighborNote` | 0..1 | 40–120 | The named nearest-confusable neighbour and why the boundary sits where it does. |
| `skos:historyNote` | 0..1 | 60–250 | General reception/reuse history that fits neither scoped history below. |
| `ho:ontologyHistoryNote` | 1 | 150–250 | The category's life inside the ontology: pass, merge, split, absorption, reversal, and why. |
| `ho:traditionHistoryNote` | 1 | 150–250 | The tradition's own treatment of the harm across its texts and commentaries. |
| `ho:tradition` | 1 | 1–6 | The roster member's tradition, copied from the persona header. |
| `ho:archetype` | 1 | 1–6 | The functional archetype from the persona header, not the figure's name. |
| `ho:authorFigure` | 0..1 | ≤ 8 | The figure whose text anchors the category. Required for every text-anchored concept; exempt for an editorial broader HarmCategory. |
| `ho:verbOfInjury` | 0..1 | ≤ 12 | The verb the primary text uses, kept in the text's vocabulary. |
| `ho:harmCategoryMechanism` | 1 | 12–60 | The causal pathway as the source states it. Siblings share an effect, not a mechanism. |
| `ho:domainOfImpact` | 1 | 1–8 | Controlled phrase: bodily, psychic, relational, political, material, spiritual. |
| `ho:debateOrigin` | 1 | 8–60 | The council exchange (member, round, move) or inventory entry that produced the category. |
| `dcterms:source` | 1..n | ≤ 40 each | Working anchors: author, work, locus, one per anchor. |
| `dcterms:bibliographicCitation` | 0..n | ≤ 60 each | The work's formatted citation string, one per work, carried verbatim. Do not reformat, merge or shorten. |
| `prov:wasDerivedFrom` | 0..n | IRI only | Link to the predecessor resource (v1 class, source record, transcript). Absolute `http`/`https`/`urn` IRI; a bare id is refused. |
| `dcterms:created` | 1 | `YYYY-MM-DD` | Date this entry was created in this catalog. Not the source date, not today's export date. |
| `dcterms:contributor` | 1..n | ≤ 8 each | The author figure plus the pipeline stages that wrote the record. Names, not roles in prose. |

`ho:saturationNote` is populated by `03-perspective-iterator` and carried through; 04 must not invent or overwrite it. If the flat field `saturation_notes` already holds a value, leave it in place.

## Required vs. allowed-empty
- **Required** (cardinality starts with `1`): `skos:prefLabel`, `skos:definition`, `skos:scopeNote`, `skos:note`, `skos:example`, `ho:ontologyHistoryNote`, `ho:traditionHistoryNote`, `ho:tradition`, `ho:archetype`, `ho:harmCategoryMechanism`, `ho:domainOfImpact`, `ho:debateOrigin`, `dcterms:source`, `dcterms:created`, `dcterms:contributor`.
- **Allowed empty** (cardinality starts with `0`): `skos:altLabel`, `ho:usageNote`, `ho:usageExample`, `skos:editorialNote`, `ho:neighborNote`, `skos:historyNote`, `ho:verbOfInjury`, `dcterms:bibliographicCitation`, `prov:wasDerivedFrom`. "Allowed empty" means the record is valid without it, not that an available value may be discarded. A usage note or citation that exists in the source is written, not omitted to save budget.
- **Conditional:** `ho:authorFigure` is required for a text-anchored concept and exempt when `node_type` is `editorialBroaderHarmCategory`. The exemptions listed in the spec (`editorial_broader_harm_category_exemptions`) apply only to that node type.

## Field semantics that are easy to collapse
- **Rich narrative goes in `skos:note`.** It is the only property budgeted at 150–250 words of explanation. It may range across experience, stakes and consequence; it must not become a second definition.
- **Splits are subproperties, not replacements.** `ho:ontologyHistoryNote` and `ho:traditionHistoryNote` are `rdfs:subPropertyOf skos:historyNote`; `ho:neighborNote` and `ho:saturationNote` are subproperties of `skos:editorialNote`; `ho:usageNote` and `ho:usageExample` are subproperties of `skos:note`. A value belongs in the most specific applicable term. The generic term is for what neither split covers.
- **Two citation roles, not one.** `dcterms:source` names the working anchor ("Aristotle, Politics III.9–13"); `dcterms:bibliographicCitation` states the work's formatted citation ("Aristotle. Politics. Trans. C.D.C. Reeve (1998)."); `prov:wasDerivedFrom` points at the predecessor resource by IRI. Do not duplicate one into the others.
- **History, ontology history, tradition history.** Internal lineage (this run, this catalog) goes to `ho:ontologyHistoryNote`. Doctrinal lineage (the tradition's texts and reception) goes to `ho:traditionHistoryNote`. Reception of the *category* by later scholarship, fitting neither, goes to `skos:historyNote`.
- **Legacy keys.** `skos:usageNote` and `skos:usageExample` are not SKOS Reference terms. Write `ho:usageNote` and `ho:usageExample`; the exporter accepts the legacy keys through `legacy_key_aliases` and logs a migration repair, but a new record must not use them.
- **Scope integrity.** Where a tradition documents concrete physical, relational, political or institutional impact, that impact appears in `skos:definition`, `skos:scopeNote`, `skos:example` and `skos:note`. Do not reduce a tradition's harm claims to its root metaphysical thesis.

## Gate (hard; a failed concept is not marked complete)
For each concept in the batch, all of the following must hold:
1. Every required property in the spec is present and non-blank.
2. Every present value satisfies its cardinality (`1`, `0..1`, `1..3`, `0..n`, `1..n`).
3. Every scalar value is inside `min_words`/`max_words`; every array item is inside `min_words_per_item`/`max_words_per_item`. Over-budget prose is rewritten, not truncated; under-budget prose is developed, not padded with filler.
4. `dcterms:created` matches `YYYY-MM-DD`.
5. Every `prov:wasDerivedFrom` value is an absolute IRI with an `http`, `https` or `urn` scheme.
6. No key outside the spec, no structural key, no `metadata_15` block written by this stage.
7. `ho:tradition` and `ho:archetype` match the persona header; `ho:authorFigure` names a roster figure.

A concept that fails any check stays at its previous status and is reported with the failing property, the observed value and the rule. The batch does not advance on a promise to fix it later.

## Ledger output
- Write `concept.properties` (canonical). `metadata_15` is a pre-2026-12-11 name: read it if present, migrate it into `properties`, and never write a new `metadata_15` block.
- Set the flat field `status` to `metadata_complete` only after the gate passes (the exporter emits it as `ho:status`).
- `ledger.completed_stages` gains `"04-metadata-populator"` when zero concepts remain pending.
- Report: concepts processed, concepts remaining, and the gate result per concept. Do not report a concept as complete on the strength of a property count.
