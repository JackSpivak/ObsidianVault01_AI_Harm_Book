---
fileClass: DesignNote
type: design-note
status: developing
bookmark: draft
tags: [ontology/harm, design-note, pipeline-v5, top-down, harm-category, capture-rules, HISL]
aliases: [2026-12-15 v5 Top-Down Framing and Capture Rules, v5 capture rules distillation]
created: 2026-12-15
updated: 2026-12-15
related:
  - "[[Handoff - Pipeline v5 Top-Down Proposal]]"
  - "[[Design Note - Pipeline v5 - Top-Down Stage Table]]"
  - "[[Design Note - Pipeline v5 - Module Function Brief]]"
  - "[[Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests]]"
  - "[[v0.03.01 — Feature Roadmap and Change Ledger]]"
---

# Design Distillation — 2026-12-15 v5 Top-Down Framing and Capture Rules

*Distillation of the 2026-12-15 design conversation (v5 top-down continued). Records clarifications, decisions, and open items. Not a stage-table amendment by itself; changes to the v5 draft/spec are noted where already applied.*

## 1. Context

The conversation returned to v5 top-down framing after the 2026-12-13 settlements. It used the attached source note [[Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests]] (type-identity/subsumption dimensions; subsumption-not-equivalence; placement tests) as candidate test machinery, and focused on (a) the new framing for iterative top-down HarmCategory hierarchy development, (b) what must be captured early vs composed later, and (c) semantic collisions around mechanism/domain/impact-scope terms.

## 2. Decisions applied in this conversation

1. **`ho:harmMechanism` renamed to `ho:harmCategoryMechanism` (category-level clarity).** Namespace remains `ho:` (`https://w3id.org/ho/def#`, schema/definition namespace). `hovoc:` remains the vocabulary/catalog instance namespace for HarmCategory concept IRIs. Rationale: the property is a schema term applied to HarmCategory concepts; it is not an instance IRI and not an assessed-harm-instance property. The rejected alternative was renaming to an "assessed..." form; rejected because the current definition is already category-level ("separates sibling categories that share an effect but not a mechanism").
2. **Core schema + v5 artifacts updated** (ho-def.ttl term/label; v5 spec `property` + `ledger_field`; v5 modules 02/03/03a/04/05; ledger schema/sample; export/check scripts; fixtures; v5 stage table/module brief field names; v5 CHANGELOG Edit 3). Historical v4/runs/session records not rewritten.
3. **v5 draft description corrected** where it said `harm_category_mechanism` is "the injury this leaf names" — replaced with schema-aligned meaning: causal pathway by which the harm is produced, as the source states it. (The separate question of whether a different "injury named / violated good" field is also needed remains open.)
4. **HISL cluster logged as top-priority open issue S47** in [[v0.03.01 — Feature Roadmap and Change Ledger]] and tagged `HISL`.

## 3. Capture model (clarified)

### 3.1 Three distinct layers

| Layer | Question it answers | Consumer | Sufficiency test |
|---|---|---|---|
| **1. Citation/trace anchor** (shared) | Where does this claim come from? | judgment + 04 | resolvable source/quote locator inside `tradition_boundary` |
| **2. Placement-judgment evidence** | Does this proposed HarmCategory belong, and where (top sibling / child of X / merge)? Is it distinct? | 02b deliberation, 03 Phase 0 admission, 03b verification, subsumption/placement checks | another member can judge admit/reject/merge/retag/place without guessing |
| **3. Narrative-grounding material** | What grounded material may 04 compose from? | 04 metadata populator, review/export audit | 04 can compose spec-compliant narrative by rendering captured material, not by searching/reconstructing |

A citation record is necessary for both (1) and (2)/(3), but sufficient for neither.

### 3.2 Rule

> **Capture evidence at proposal/admission time; compose metadata at 04.**

- **Finalize now (frozen source material):** source-visible, placement-independent evidence/material. Immutable except obvious transcription correction.
- **Derive later:** placement-dependent wording and spec-shaped metadata fields, but only after placement/admission is stable.
- **04 role (target):** constrained renderer/validator — may compose only from frozen source-visible material + admitted placement/edge decisions; may not add new claims/citations/mechanism/violated-good facts not already captured; gaps/fails missing required source-grounded fields rather than inventing them.

### 3.3 Placement-independence test

A field is safe to finalize early only if it stays true under: retagged to a different parent, promoted to top, moved as a sibling, or merged with an equivalent proposal.

- **Source-grounded and placement-independent** → finalize early.
- **Embeds a placement claim** ("narrower kind of X", "unlike sibling Y", "this top-level category", merge-dependent wording) → defer / constrain / derive after placement.

### 3.4 Field status (current 04 populator-owned fields)

| Field | Status | Early-finalize? |
|---|---|---|
| `skos:prefLabel` | Mixed | Provisional early; revise on merge/split |
| `skos:altLabel` | Independent | Yes |
| `skos:definition` | Mixed | Finalize mechanism content/facts early; render final spec text after placement (no placement claims) |
| `skos:scopeNote` | Placement-dependent | Capture boundary/exclusion facts early; finalize neighbor-pointing note after placement |
| `skos:note` | Mixed (should be independent) | Yes, if no placement claims |
| `skos:example` | Independent | Yes |
| `ho:usageNote` | Independent | Yes |
| `ho:usageExample` | Independent | Yes |
| `skos:editorialNote` | Mixed | Source caveats early; placement/merge caveats after deliberation |
| `ho:neighborNote` | Placement-dependent | No/provisional only |
| `skos:historyNote` | Mostly independent | Yes, when source-grounded |
| `ho:ontologyHistoryNote` | Process-dependent | Seed later/finalize after placement/admission/critique events |
| `ho:traditionHistoryNote` | Independent | Yes (strong early-capture candidate) |
| `ho:tradition` | Independent | Yes |
| `ho:archetype` | Independent | Yes |
| `ho:authorFigure` | Independent | Yes (attested) |
| `ho:verbOfInjury` | Independent | Yes when attested (and only where `trace_attests: instance` per v5 draft) |
| `ho:harmCategoryMechanism` | Independent | Yes |
| `ho:domainOfImpact` | Mostly independent (but semantically unresolved) | Provisional early; see HISL/S47 |
| `ho:debateOrigin` | Process-dependent | Record incrementally; finalize at/after admission |
| `dcterms:source` | Independent | Yes |
| `dcterms:bibliographicCitation` | Independent | Yes |
| `prov:wasDerivedFrom` | Mixed / process-dependent | Capture proposal/source ids early; finalize IRIs at admission/export |
| `dcterms:created` | Process-dependent | Set at catalog record creation |
| `dcterms:contributor` | Process-dependent | Seed author/proposer early; finalize as record completes |

Not 04-populated but relevant: `ho:saturationNote` (03, placement/process-dependent), `ho:topConceptJustification` (03b, placement-dependent), `skos:broader/narrower` (placement), `skos:related/closeMatch` (identity/placement), `ho:nodeType` (placement/type, 1B-dependent), `ho:status` (process).

## 4. Proposed HarmCategory record shape (working model)

A proposed HarmCategory carries four buckets:

- **A. Trace/identity anchor** — source/quote/locator, `tradition_boundary` fit, proposer identity.
- **B. Judgment signature** — HarmCategory judgment-signature dimensions (canonical list in §5), as a structured human-readable JSON block with stable field names and machine-checkable values/status/source refs. Used for distinctness, subsumption, placement, lump/split.
- **C. Early-finalized source-grounded narrative/provenance material** — placement-independent fields/material 04 will map/render (no placement claims).
- **D. Placeholders for placement/process-derived fields** — not finalized on proposal (neighbor note, ontology history, debate origin, created/contributor finalization, final provenance IRIs, top-concept justification, edges/status).

This refines (not replaces) the earlier "capture everything early" impulse: capture *source-visible material* early; do not finalize *placement-dependent/spec-shaped* text early.

## 5. HarmCategory judgment signature (canonical list, v5)

This is the **canonical list** (single source of truth). Other notes should reference this section rather than hardcoding a count. The signature is an extensible typed set: add a dimension only when it changes distinctness, subsumption, or mapping judgments.

1. **Target of impact** (Object Class / bearer type) — who/what is harmed. Settled as `ho:harmCategoryTargetOfImpact` (specific `dul:Entity` subclass; not `dul:Entity` itself).
2. **Dimension of impact** (locus/dimension/capacity of impairment) — how/in what respect the target is harmed. Settled as `ho:harmCategoryDimensionOfImpact` (category-local; enum reconciliation pending).
3. **Mechanism type** — pathway/process by which harm is produced. Mapped to `ho:harmCategoryMechanism` (category-level; pathway description).
4. **Cause type** — what kind of cause/source initiates the harm (candidate signature dimension; schema mapping open).
5. **Violated good** — the good/value/capacity violated (candidate signature dimension; schema mapping open).
6. **Evaluative lens** — lens/perspective-relative evaluative framing relevant to the category judgment (candidate signature dimension; subject-level mapping open per S47).
7. **Modal/temporal profile** — modality/temporality (actual, risk, ongoing, delayed, etc.) (candidate signature dimension; schema mapping open).
8. **Agential/consent posture** — agency/consent relation (candidate signature dimension; schema mapping open).
9. **Baseline type** — baseline against which impairment is judged (candidate signature dimension; schema mapping open).
10. **Emergent scope** — individual vs systemic/group-level manifestation (candidate signature dimension; S47 collision with scope/locus axes open).
11. **Organizational level of impact** — level of organization at which impact manifests (subcellular…organism…social/ecological/political/planetary). **Deferred/open-TBD** (`ho:harmCategoryOrganizationlLevelOfImpact`); not required to unblock the current judgment-signature slice.

Working shape (illustrative): a `judgment_signature` JSON object with per-dimension `value`, `status` (`constrained`/`open`/`deferred`/etc.), and `source` (quote/proposal ref). Exact schema is open.

## 6. Open items / next decisions

1. **HISL (S47, top priority):** resolve `domainOfImpact` enum/meaning drift and the object-class / emergent-scope / harmful-effect-locus / socialScope / developmentalAltitude / moralCircle collisions by subject level and canonical mapping.
2. **Map the judgment-signature dimensions to schema fields (canonical list in §5):** for each dimension decide map-to-existing `ho:` field / derive-from-existing / proposal-only judgment field / new core-schema candidate. Especially: #3 Mechanism Type vs `ho:harmCategoryMechanism` (pathway description, category-level); #1 Target of impact / #2 Dimension of impact vs legacy `ho:domainOfImpact`; #10 Emergent scope and #11 Organizational level of impact remain S47-sensitive.
3. **Fix v5 draft `domain_of_impact` enum** to align with core schema or make an explicit schema revision decision (do not silently diverge).
4. **Proposal signature field list (A/B/C/D):** decide required-at-candidate-admission / required-before-promotion / 04-composed-only for each field.
5. **Conversation dynamics:** user's 0–6 sketch (top-level proposal round, candidate admission, deliberation+offer moves, subsumption test, iterative growth) still needs a concrete record/gate design; key fork is whether deliberation and generation co-occur in one turn or remain stage-separated.
6. **Module 04 contract update (when implementing):** make "constrained renderer/validator, no outside reconstruction" explicit; add field-status (`finalized_at_source` vs `derived_after_placement`).
7. **`explanation` / `traditionHistoryNote` writing constraint:** may be finalized early, but must not embed placement claims unless the relation is itself an attested recorded fact.

## 7. Changes made this conversation (files)

- `01_Harm_Ontology_Engine/v0.03.01/05_Schema_and_Technical/ho-def.ttl`
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/schemas/concept-property-spec.json`
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/schemas/ledger-schema.json`
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/schemas/sample-ledger.json`
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/modules/02-domain-enumerator.md`
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/modules/03-perspective-iterator.md`
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/modules/03a-critic.md`
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/modules/04-metadata-populator.md`
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/modules/05-exporter.md`
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/scripts/export-ttl.ps1`
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/scripts/check-critiques.ps1`
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/scripts/tests/fixtures/base-03a.ledger.json`
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/scripts/tests/fixtures/base-03b.ledger.json`
- `01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Design Note - Pipeline v5 - Top-Down Stage Table.md`
- `01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Design Note - Pipeline v5 - Module Function Brief.md`
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/CHANGELOG.md`
- `01_Harm_Ontology_Engine/_Indexes_and_Ledgers/v0.03.01 — Feature Roadmap and Change Ledger.md`
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests.md` (HISL tag)
- this distillation note
