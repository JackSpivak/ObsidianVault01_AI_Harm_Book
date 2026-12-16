---
fileClass: DesignIdea
type: design-idea
status: seed
# seed → developing → mature/open → settled (untested) → settled (verified) → decided → pending implementation → implemented → superseded
# "decided" is set only after the Decisions_Log row exists, then frozen.
decision_ref:
# [[Decisions_Log|<date> <short title>]], filled only when status is decided
bookmark: draft
canonical_id: ho-di-llm-spoke-expansion-narrative-match-testing
territory: new
revisits:
tags: [harm-ontology, design-idea, hub-and-spoke, skos, llm, vocabulary, mapping, narrative]
aliases: [LLM Spoke Expansion, Narrative Enrichment, Match Testing]
created: 2026-12-14
---

# Design Note: LLM Spoke Expansion, Narrative Enrichment, and Match Testing (open)

## Why this is distinct
- [[Design Note - Hub and Spoke Mapping Edges - Sparse Authoring and LLM Alignment (open)]] covers LLM-proposed mapping edges (candidate proposer, provenance, forward/backward verification) and sparse authoring. It does not define how to expand a spoke vocabulary (new branches/leaves) or how to populate the narrative fields those mapping judgments depend on.
- [[Handoff - Hub and Spoke Tradition Vocabulary]] and [[Modular Council Pipeline - Five Skills, Candidate Register and Saturation Gates]] cover council/pipeline generation, but not the specific SKOS narrative-enrichment and match-testing workflow for hub/spoke alignment.

This note harvests proposals from [[Hub and Spoke design in Harm Vocabulary Layer]] (Gemini transcript) and complements the existing mapping-edges note.

## Anticipated direction
- Treat rich narrative properties as prerequisites for responsible LLM matching: no match proposal without sufficient `skos:prefLabel`, `skos:definition`, `skos:scopeNote`, and (where relevant) `skos:example`/`skos:historyNote`/source context.
- Use LLMs to *propose* spoke branches/leaves and candidate matches, but require structured tests, provenance, and human/council adjudication before promotion.
- Use explicit qualitative dimensions (identity/subsumption tests) to justify `skos:exactMatch` / `closeMatch` / `narrowMatch` / `broadMatch` / `relatedMatch` / no-match decisions.

## Conceptual territory
- Spoke vocabularies are perspective/tradition-specific (`skos:ConceptScheme` members with one home per category under Adopt A).
- SKOS mapping properties carry cross-scheme meaning; they need semantic justification, not lexical similarity alone.
- This vault's model is assessment-centered and perspectival; "harm type" language from external transcripts must be translated carefully.

## The choice
<!-- the open question, in plain words -->
How should LLMs be used to (a) expand spoke vocabularies with candidate branches/leaves, (b) populate narrative properties needed for interpretation, and (c) test whether proposed `skos:*Match` relations are justified?

## Options considered
1. **Manual authoring only.** Highest trust, low throughput; does not scale across many traditions/spokes.
2. **LLM free-form generation.** Fast but high risk of predicate inflation, invented terms, context blindness, and untraceable assertions.
3. **Structured LLM proposal pipeline (recommended direction).** LLM proposes candidates with required evidence fields; deterministic/structured checks filter; human or council adjudicates boundary cases.

## Summary (harvested proposals)

### A. LLM discovery/expansion of spoke branches and leaves
Use LLMs to propose candidate narrower concepts when a spoke/hub area is under-specified, with constraints:
- **Input context:** scheme scope, top concept, existing siblings/ancestors, perspective/tradition rules, known sources/texts, and disallowed moves (no cross-catalog home changes; no invented authorities).
- **Output shape (candidate, not assertion):** proposed `prefLabel`, `altLabel`s, `definition`, `scopeNote`, parent, candidate sources/evidence, and rationale for why it is a new branch/leaf rather than a synonym.
- **Placement tests (from transcript):** place under the most specific parent whose constraints are satisfied; identify the differentia; decide lump/split when one dimension diverges.
- **Promotion rule:** candidates enter a staging/ledger state; only reviewed candidates become concepts/mapping assertions.

This is suitable for "discover additional branches and leaves for individual spoke vocabularies" when a tradition's vocabulary is sparse, but should be run per perspective/catalog (home boundary preserved).

### B. Populating rich narrative properties (prerequisite for matching)
The transcript's SKOS examples consistently use `skos:prefLabel`, `skos:definition`, and `skos:scopeNote` (and scheme-level descriptions). For match quality, populate at least:
- `skos:prefLabel` (plain-language preferred name)
- `skos:altLabel` (tradition terms/synonyms)
- `skos:definition` (what the concept means in that tradition/scheme)
- `skos:scopeNote` (what it includes/excludes; mapping cautions)
- `skos:example` (concrete case/instance)
- `skos:historyNote` / source citation (origin, textual basis, curation note)
- mapping rationale note when a match is asserted

Narrative quality rule: definitions should state the mechanism/value/locus/context needed to distinguish near neighbors; labels alone are insufficient evidence for matches.

### C. Methods for testing `skos:*Match` properties
Combine multiple tests; no single lexical similarity score is sufficient.

1. **Qualitative identity test (type equivalence).** Compare candidate concepts across dimensions before asserting `exactMatch`/`closeMatch`:
   - object class/entity affected
   - mechanism/process
   - cause/initiating factor
   - violated good/protected interest (or locus)
   - evaluative lens/normative frame
   - modal/temporal profile
   - agential/consent posture
   - baseline type
   - emergent/systemic scope
   If all align, equivalence is plausible; if one differs, relation may be subtype, overlap, related, or disjoint.

2. **Subsumption test (category placement).** For spoke concept -> hub concept, test whether candidate values are same/more specific than the target constraints. Use this for `narrowMatch`/`broadMatch` decisions and to find the most specific parent.

3. **Predicate rubric test.** Require an explicit reason for the chosen SKOS mapping predicate (`exactMatch`, `closeMatch`, `narrowMatch`, `broadMatch`, `relatedMatch`, or `NO_MATCH`) and reject "upgrade" when evidence only supports association.

4. **Forward/backward narrative test (from mapping-edges note).** Forward: "which hub concept captures this spoke concept's structural impairment/meaning?" Backward: "does the spoke concept violate hub definition/exclusions?" Disagreement flags adjudication.

5. **Cross-catalog rule test (project-specific).** Enforce settled constraints: no `exactMatch` inside one catalog; `closeMatch` may be inside/across; `broader` not asserted across catalogs (use `broadMatch`/`narrowMatch`); at most one relation per ordered pair (per Decisions Log / handoff).

6. **Evidence/provenance test.** Every proposed match carries source text, rationale, proposer (model/human), date/run, confidence/review status, and adjudication outcome. Unreviewed proposals stay staged.

## Original wording
- **Full source text (verbatim):** [[Hub and Spoke design in Harm Vocabulary Layer]] (vault root). This is the preserved reference copy/transcript; the note above is a harvest/summary, not a replacement.
- **Source provenance (from file):** Gemini conversation transcript (link in source file: https://gemini.google.com/app/023f7e1d8826466a). Gemini responses are external proposal material, not vault decisions.

Selected verbatim prompts (from source):
- "If one tries to determine if two arms are actually identical..." / "Yes. Let's narrow the same question to the qualitative tests regarding the type or classification of harm itself" / "if I was trying to characterize a particular type of horn [harm] and determine whether it belonged in an existing category of harm are these same tests the ones that I would use"
- "Propose exhaustive skos:topConcept roots and second-level narrower concepts for MechanismFacetScheme and AgentialPostureFacetScheme." (example of LLM-assisted branch/leaf expansion)

Related prior prompt (different source, already captured verbatim in [[Design Note - Hub and Spoke Mapping Edges - Sparse Authoring and LLM Alignment (open)]]):
- "if there is a corpus of rich text descriptive narrative for each branch and leaf concept in both spoke and hub vocabularies could a llm make these *Match edges responsibly?"

## Real-world examples
- Stoic *Kakia* vs legal conversion/material loss: same event touches different loci and yields different verdicts; mapping requires lens-aware narrative, not label similarity.
- Algorithmic redlining: candidate may satisfy constraints of multiple branches (material/resource + relational/social), requiring polyhierarchy/cross-link decision and explicit rationale.
- "Fraudulent misrepresentation" vs "epistemic distortion": may be narrow/broad or related depending on definition boundaries; predicate must follow the semantic test, not surface plausibility.

## Why it matters to the book
- The book's harm vocabulary needs both breadth (many traditions) and inspectability (why a concept sits where it does). LLMs can accelerate expansion and mapping, but only if narrative evidence and match tests make every proposed branch/edge auditable.

## Open questions
- **Minimum narrative bundle.** Which fields are mandatory before a concept is eligible for LLM match proposals (`definition` + `scopeNote` + source?).
- **Candidate schema.** Where do proposed branches/leaves live before promotion (ledger, staging graph, draft note)?
- **Review gate.** What confidence/rationale threshold moves a candidate from "proposed" to "asserted"?
- **Dimension weighting.** Are all judgment-signature dimensions equal, or are some decisive for certain match predicates? (See canonical list: [[Design Distillation - 2026-12-15 v5 Top-Down Framing and Capture Rules]] §5.)
- **Model-fit translation.** How to restate "harm type" dimensions in this vault's assessment/claim/category model.
- **Automation boundary.** Which tests can be scripted (pair constraints, scheme membership) vs. require judgment (shared structural impairment, lens nuance).

## Implementation
<!-- build state and what is pending; leave empty until decided -->
- 

## Development notes
<!-- dated entries appended over time; earlier entries are not edited -->
### 2026-12-14 — Harvested from attached file + prior mapping note (Copilot, opencode/big-pickle)
- Harvested from [[Hub and Spoke design in Harm Vocabulary Layer]] sections on qualitative identity/subsumption tests, candidate placement, and LLM-proposed facet expansions; linked to [[Design Note - Hub and Spoke Mapping Edges - Sparse Authoring and LLM Alignment (open)]] for the existing mapping-edge guardrails.
- Framed as proposal/seed: no decisions, no schema changes, no index updates.

## Follow-on notes
- 

## Related
- [[Hub and Spoke design in Harm Vocabulary Layer]]
- [[Design Note - Hub and Spoke Mapping Edges - Sparse Authoring and LLM Alignment (open)]]
- [[Design Note - Faceted Harm Hub Vocabularies and OWL Attachment (open)]]
- [[HO-II.d.3 Hub and Spoke Pattern]]
- [[Handoff - Hub and Spoke Tradition Vocabulary]]
- [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]]
- [[Modular Council Pipeline - Five Skills, Candidate Register and Saturation Gates]]
- [[Decisions_Log]]
