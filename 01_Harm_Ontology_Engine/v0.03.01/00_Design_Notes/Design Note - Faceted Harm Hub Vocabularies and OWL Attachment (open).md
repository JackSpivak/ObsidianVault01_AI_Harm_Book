---
fileClass: DesignIdea
type: design-idea
status: seed
# seed → developing → mature/open → settled (untested) → settled (verified) → decided → pending implementation → implemented → superseded
# "decided" is set only after the Decisions_Log row exists, then frozen.
decision_ref:
# [[Decisions_Log|<date> <short title>]], filled only when status is decided
bookmark: draft
canonical_id: ho-di-faceted-harm-hub-vocabularies-owl-attachment
territory: new
revisits:
tags: [harm-ontology, design-idea, hub-and-spoke, skos, owl, facets, vocabulary, harm-types]
aliases: [Faceted Harm Hub, CauseFacet Hub, Locus of Impairment Hub]
created: 2026-12-14
---

# Design Note: Faceted Harm Hub Vocabularies and OWL Attachment (open)

## Why this is distinct
- [[HO-II.d.3 Hub and Spoke Pattern]] records the hub/spoke rationale but is a stub and predates the faceted-hub proposal.
- [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]] and [[Handoff - Hub and Spoke Tradition Vocabulary]] focus on perspective/tradition catalogs and mapping discipline; they do not define an upper-level harm-type hub scheme or how multiple organizing principles coexist.
- [[Design Note - Hub and Spoke Mapping Edges - Sparse Authoring and LLM Alignment (open)]] covers how match edges are authored; this note covers *what hub schemes/facets might exist* and *where they attach in OWL*.

This note harvests design material from [[Hub and Spoke design in Harm Vocabulary Layer]] (vault-root markdown file; Gemini conversation transcript, 2026-12 context as saved in file). The content is an external proposal (Gemini-generated in that transcript) and has **not** been adopted.

## Anticipated direction
- Evaluate the 7-root locus-of-impairment hub as a candidate *upper-level crosswalk hub* (not a replacement for perspective harm-category catalogs).
- If used, keep each organizing principle in its own `skos:ConceptScheme` (faceted pattern) rather than mixing locus/cause/mechanism in one hierarchy.
- Bind SKOS facet hubs to the OWL model through explicit object properties with range restrictions (`skos:inScheme`), anchored to the project's actual harm-assessment model (not a generic `HarmType` class) — this needs reconciliation with [[Harm Ontology v0.03.01 Draft Model]].
- Use the Stoic tradition as a stress test before treating any upper-level partition as "exhaustive".

## Conceptual territory
- Current project direction (settled/working): harm is assessed, not intrinsic; perspectives/catalogs are first-class; one home per `PerspectivalHarmCategory` (Adopt A); sharing via mapping edges; `skos:closeMatch` common across traditions.
- The harvested proposal assumes a "harm type" hub. In this vault's model, harm categories are perspectival (`PerspectivalHarmCategory`) and harm determinations/assessments are central. Any imported hub proposal must be translated into that model.
- Facet (knowledge-organization term): an independent classification axis / organizing principle; one facet per `skos:ConceptScheme`. Aspect is used more loosely in the transcript (property of harmed entity or perspectival framing) — keep terminology explicit.

## The choice
<!-- the open question, in plain words -->
Should the harm vocabulary layer include one or more normatively neutral upper-level SKOS "hub" facet schemes (e.g., locus of impairment, cause, mechanism), and if so how are they attached to the OWL harm-assessment model without collapsing perspectival categories into a single universal harm-type tree?

## Options considered
1. **No upper-level universal harm hub; only perspective catalogs + lateral mappings.** Simplest, avoids false neutrality; but cross-perspective navigation/querying relies entirely on pairwise mappings.
2. **Single locus-of-impairment hub** (7 top concepts) as a crosswalk target for spoke/perspective concepts. Gives a neutral navigation spine; risks smuggling one organizing principle in as "the" harm taxonomy.
3. **Faceted hub family** (parallel ConceptSchemes: impaired locus, cause, mechanism, agential posture, etc.), each mapped independently. More expressive and avoids faceted pollution; higher modeling/curation cost and requires clear OWL attachment.
4. **Facet hubs attached to OWL classes/properties** (compositional anchor) so incidents/assessments can be classified by multiple axes. Powerful for reasoning/validation, but must be reconciled with the vault's assessment-centered model (`HarmAssessment`/`HarmDetermination`/`ClassificationClaim`) rather than a generic `HarmType`.

## Summary (harvested proposals)

### A. Locus-of-impairment upper hub (7 proposed top concepts)
The transcript proposes a normatively neutral `skos:ConceptScheme` partitioned by primary locus of impairment:

| Proposed top concept | Scope (summary) | Example cross-tradition mappings (from transcript) |
|---|---|---|
| `SomaticAndBiologicalHarm` | Bodily survival/integrity/health | tort bodily injury; morbidity/mortality; bodily health; Stoic bodily dispreferred indifferents |
| `CognitiveAndEpistemicHarm` | Reasoning, belief formation, epistemic agency, truthfulness | Stoic *agnoia*/false assent; fraud/misrepresentation; epistemic injustice; AI manipulation/hallucination |
| `AffectiveAndPsychologicalHarm` | Emotional/mental equilibrium, trauma, distress | Stoic *pathe*; emotional distress tort; psychiatric impairment |
| `AgentialAndAutonomyHarm` | Self-governance, consent, practical reason, moral character | Stoic *kakia*; coercion/false imprisonment; capability deprivation; loss of human oversight |
| `MaterialAndResourceHarm` | Property, wealth, livelihood, subsistence/resources | theft/conversion; allocative harm; poverty; material deprivation |
| `RelationalAndSocialHarm` | Trust, belonging, reputation, privacy, civic standing | Stoic *oikeiosis* disruption/*adikia*; defamation/privacy/discrimination; representational harm |
| `SystemicAndEcologicalHarm` | Institutions, infrastructure, culture, ecology, shared systems | civic discord/*stasis*; public nuisance/systemic risk; ecosystem collapse; institutional trust erosion |

Claimed design properties (to be tested): axiological neutrality, polyhierarchical mapping, completeness across scales (internal/micro to macro/systemic).

### B. Faceted hub pattern (orthogonal schemes)
The transcript's key architectural correction: do **not** mix locus and cause (or mechanism/posture/profile) in one `skos:ConceptScheme`. Use parallel facet schemes, e.g.:
- `ImpairedLocusHubScheme` (what is degraded)
- `HarmCauseHubScheme` (what initiates)
- `HarmMechanismHubScheme` (how it operates)

Example cause-facet top concepts proposed: `InternalSelfGeneratedCause`, `ExternalHumanIndividualCause`, `InstitutionalAndCollectiveCause`, `AutonomousAndTechnicalSystemCause`, `BiophysicalAndEnvironmentalCause`, `StructuralAndSystemicCause` (each with narrower values). This is a proposal, not a settled vocabulary.

### C. OWL attachment pattern (needs translation to this vault)
The transcript proposes a central OWL class (`HarmType` / `HarmOccurrence`) with object properties whose ranges are restricted to concepts in a specific scheme (`owl:Restriction` on `skos:inScheme`). This is structurally useful, but **conflicts with this vault's current modeling stance** where harms are assessed (assessments/determinations/claims) rather than represented as intrinsic harm-type instances. Any adoption would need to attach facets to `HarmAssessment` / `HarmDetermination` / `ClassificationClaim` / `PerspectiveSpecification` as appropriate.

### D. Supporting analysis in the source (harvested, not fully reproduced)
- **Stoic stress test:** Stoic tradition treats only moral vice (*kakia*) as true harm; external harms are dispreferred indifferents. This is a good stress test for any "neutral" hub (it maps across locus facets while preserving Stoic axiology in the spoke).
- **Harm-category judgment-signature identity/subsumption tests (canonical list: [[Design Distillation - 2026-12-15 v5 Top-Down Framing and Capture Rules]] §5):** target of impact (object class), dimension of impact, mechanism type, cause type, violated good, evaluative lens, modal/temporal profile, agential/consent posture, baseline type, emergent scope, organizational level of impact (deferred/TBD). Useful for mapping and category placement; overlaps with but is richer than current mapping rubric.
- **Ontological-shift detection (OWL reasoner + SHACL CWA gate):** leaf-subsumption failure, out-of-vocabulary primitive, disjointness collision, explanatory-completeness failure. Relevant to missingness/boundary detection and future validation pipeline.
- **Impossibility-of-complete-harm-specification framing:** cites Young (2025, as named in transcript) to motivate bounded/inspectable structure over completeness.

## Original wording
- **Full source text (verbatim):** [[Hub and Spoke design in Harm Vocabulary Layer]] (vault root). This is the preserved reference copy/transcript; the note above is a harvest/summary, not a replacement.
- **Source provenance (from file):** Gemini conversation transcript (link in source file: https://gemini.google.com/app/023f7e1d8826466a). Gemini responses are external proposal material, not vault decisions.

Selected verbatim prompts (from source):
- "Hub and Spoke design in Harm Vocabulary Layer"
- "First explore an example of a radically divergent perspective/lens on harm (Greek Stoic Tradition) to see how Hub and Spoke mappings might work or break and reflect on design and implementation issues"
- "Propose a generic but exhaustive upper level skos:topConcept root for a skos:ConceptSchema specifically designed to be a \"hub\" mapping individual discipline vocabularies describing HarmCategories from various discipline/tradition perspectives"
- "these all seem to be organized around the object or target of harm. would i need an entirely different hub if i wanted to organize around, say cause of harm? where would this hub attach to the owl model?"
- "would the choice of organizing principle for a hub then be equivalent to \"facets\" or \"aspects\" of the HarmCategories? or am i misusing the terms"

## Real-world examples
- Stoic *kakia* (moral vice/corruption of ruling center) vs bodily/material dispreferred indifferents: same tradition splits "true harm" and "disvalue" by evaluative lens; a locus hub can crosswalk loci while spoke preserves axiology.
- Algorithmic redlining: can map to both material/resource and relational/social loci (polyhierarchical mapping case).
- Deceptive financial advertising: same event may be legal fraud and epistemic corruption under different evaluative lenses (judgment-signature lens/violated-good divergence).

## Why it matters to the book
- A neutral upper hub could make cross-tradition comparison navigable (a reader can see where Stoic, legal, clinical, AI-safety vocabularies converge/diverge). But a poorly grounded "universal" hub would silently impose one taxonomy and conflict with the project's perspectival/non-intrinsic harm stance.

## Open questions
- **Model fit.** Can a "harm type" topConcept hub be reconciled with `PerspectivalHarmCategory` + assessment-centered modeling, or should the hub target a different object (e.g., impaired locus / violated good / cause facet values used in claims)?
- **Neutrality claim.** Are the 7 loci actually normatively neutral, or do they encode a modern welfare/capability framing? (Stoic stress test suggests partial fit, not neutrality proof.)
- **Facet set.** Which facets are first-class hubs (locus, cause, mechanism, agential posture, temporal profile, baseline, evaluative lens/scope)? Which are properties on assessments/claims instead of SKOS hubs?
- **Attachment point.** If facets are used, where do they attach in the OWL model: `HarmAssessment`, `HarmDetermination`, `ClassificationClaim`, `PerspectiveSpecification`, or a new harm-specification node? (Transcript's `HarmType` anchor does not match current model.)
- **Naming/namespace.** `hovoc:` / `hub:` examples in transcript are illustrative only; real IRIs must follow project namespace decisions.
- **Adoption path.** Treat as inspiration only, or select specific facets for prototype schemas? No adoption without Decisions_Log entry.

## Implementation
<!-- build state and what is pending; leave empty until decided -->
- 

## Development notes
<!-- dated entries appended over time; earlier entries are not edited -->
### 2026-12-14 — Harvested from attached vault file (Copilot, opencode/big-pickle)
- Harvested from [[Hub and Spoke design in Harm Vocabulary Layer]] (vault root). The source file is a Gemini conversation transcript containing external proposals; this note extracts the hub-and-spoke design candidates and flags model-fit issues.
- Did not copy the full transcript into this note (source file remains the primary record). Preserved key prompts and condensed the main proposals.
- Flagged a core reconciliation issue: transcript uses `HarmType`/occurrence framing; this project models harms as assessed/perspectival.

## Follow-on notes
- 

## Related
- [[Hub and Spoke design in Harm Vocabulary Layer]]
- [[HO-II.d.3 Hub and Spoke Pattern]]
- [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]]
- [[Handoff - Hub and Spoke Tradition Vocabulary]]
- [[Design Note - Hub and Spoke Mapping Edges - Sparse Authoring and LLM Alignment (open)]]
- [[Design Note - Catalog Attachment and Category Identity - Origin Home Use (open)]]
- [[Harm Ontology v0.03.01 Draft Model]]
- [[Harm Ontology v0.03.01 Design Guide - Vision, Principles, Commitments, Rationale]]
- [[Decisions_Log]]
