---
fileClass: DesignIdea
type: design-idea
status: developing
# seed → developing → mature/open → settled (untested) → settled (verified) → decided → pending implementation → implemented → superseded
# "decided" is set only after the Decisions_Log row exists, then frozen.
decision_ref:
# [[Decisions_Log|<date> <short title>]], filled only when status is decided
bookmark: draft
canonical_id: ho-di-catalog-attachment-origin-home-use
territory: new
revisits:
tags: [harm-ontology, design-idea, hub-and-spoke, skos, perspective, catalog, vocabulary]
aliases: [Origin Home Use, Catalog Attachment, hasVocabulary anchor]
created: 2026-12-14
---

# Design Note: Catalog Attachment and Category Identity — Origin, Home, Use (open)

## Why this is distinct
- [[HO-II.d.3 Hub and Spoke Pattern]] explains the hub/spoke pattern (shared idea vs discipline version) but does not specify how a perspective's catalog (`skos:ConceptScheme`) is attached to the ontology, or how a category's "basis perspective" is identified.
- [[Handoff - Hub and Spoke Tradition Vocabulary]] records the pending work (add `hasVocabulary`, settle origin property) but not the option analysis.
- [[Decisions_Log]] 2026-12-07 ("Adopt A") settles one home per `PerspectivalHarmCategory` and that home/origin are one fact for the adopted case; it does not resolve the scheme-level anchor property or the case where origin and home diverge (e.g. an adopted concept).

This note harvests the analysis from [[agent__Hub_and_Spoke_Vocab_Catalog_-_resolving_tradition_vocab@20261207_134701|agent__Hub_and_Spoke_Vocab_Catalog_-_resolving_tradition_vocab@20261207_134701]] (2026-12-07).

## Anticipated direction
- Make the scheme-level owner explicit with `PerspectiveType hasVocabulary skos:ConceptScheme` (or an equivalent named property), so the generator does not guess a scheme from an IRI.
- Keep `PerspectiveType usesHarmCategory PerspectivalHarmCategory` as the stored membership source and `skos:inScheme` as generated (per 2026-11-28 decision), but make the scheme-owner edge the missing anchor that makes generation deterministic.
- Treat "basis perspective" as three distinct relations (origin, home, use) and record only the ones the model actually needs; do not overload `skos:inScheme` with all three.

## Conceptual territory
- Current settled membership (2026-11-28): `PerspectiveType usesHarmCategory PerspectivalHarmCategory` is the only stored membership; `skos:inScheme` is generated from it and never hand-edited; SHACL checks for stale/orphan scheme membership.
- Current gap: no property states which scheme is a given perspective's catalog. `hasVocabulary` existed only as superseded skeleton proposal S19 (Draft, blocked by S21/S22) and was not carried into [[Harm Ontology v0.03.01 Draft Model]]. The generator must infer the target scheme by convention.
- Adopt A (2026-12-07, logged/restored 2026-12-10): one home catalog per category via `PerspectiveType hasVocabulary skos:ConceptScheme`; home and origin are one fact; origin history in `skos:historyNote`; no shared harm categories; sharing by mapping edges (`closeMatch`/`exactMatch`/`broadMatch`/`narrowMatch`) under the amended clause-4 rules.
- Council/ownership constraint: a `Council` is `dul:Collection` (not an Agent) and must not be treated as the owner/asserter of a catalog; see [[Design Note - Council as Generation Profile, Not Owner (open)]].

## The choice
<!-- the open question, in plain words -->
How should a perspective's harm-category catalog be anchored in the ontology, and which of origin/home/use should be explicit edges when "basis perspective" is invoked?

## Options considered
### Catalog attachment (scheme-level anchor)
1. **Revive `hasVocabulary`** (`PerspectiveType -> skos:ConceptScheme`) as the scheme-level attachment; keep `usesHarmCategory` for membership; generate `skos:inScheme` from the pair. Cost: two statements about one scheme, but they say different things (home scheme vs member categories).
2. **Key by convention** (scheme IRI derived from perspective IRI). No new property, but hides the link in naming and breaks for a perspective with two schemes.
3. **Store `skos:inScheme` and derive `usesHarmCategory`**, reversing the 2026-11-28 direction. Cheapest semantically, but contradicts the settled single-source decision.

### Meaning of "basis perspective" (category identity)
| Reading | Question | What records it today | Anchor? |
|---|---|---|---|
| **Origin** | Which perspective's definition was this category curated from? | Nothing explicit. `assertedBy`, `dcterms:source`, `skos:historyNote` are annotations, not a perspective link. | No (provenance) |
| **Home** | Which catalog does it sit in? | `skos:inScheme`, generated; but the scheme->perspective edge is missing. | Yes (ontology anchor) |
| **Use / recognition** | Which perspectives apply/adopt it? | `usesHarmCategory` (stored source); under A, cross-perspective recognition is expressed by lateral mapping edges, not shared membership. | No (lateral alignment) |

The conversation's diagnosis: "basis perspective" was being used to mean all three. Under Adopt A, home and origin collapse for newly minted local concepts (one home per category), but origin can still diverge from home for adopted/imported concepts unless provenance is recorded.

## Summary
- The catalog attachment is underspecified: a catalog is assumed to belong to a perspective, but no triple states that relation. This makes the "hub and spoke catalog" a vocabulary layer with no ontology anchor.
- Option 1 (explicit `hasVocabulary`) is the recommended anchor because it makes the generator's target scheme declarative and queryable.
- "Basis perspective" should be decomposed into origin/home/use. Home is the anchor; origin is provenance; use/recognition is membership or mapping depending on topology.
- Under Adopt A, `usesHarmCategory` becomes a home/membership fact aligned 1:1 with the category's single home catalog, while cross-perspective commonality is represented by `skos:closeMatch`/`exactMatch`/`narrowMatch`/`broadMatch` edges (not shared category nodes).

## Original wording
- **Full source text (verbatim):** [[agent__Hub_and_Spoke_Vocab_Catalog_-_resolving_tradition_vocab@20261207_134701|Copilot agent conversation, 2026-12-07 13:47:01]] (`copilot/copilot-conversations/agent__Hub_and_Spoke_Vocab_Catalog_-_resolving_tradition_vocab@20261207_134701.md`, sessionId `ses_daea5d488ffemcw4rgQ6CS1i2d`). The note above is a harvest/summary; the conversation file is the preserved verbatim record.

Selected verbatim excerpts (from source):
- Author (2026-12-07, establishing the gap): "In our current design direction we have a decision to use a hub and spoke design for a skos:ConceptScheme to provide a catalog of domain/discipline/perspective specific vocabularies of harm types.  to what objects is this catalog attached and with what specific object properties in the current proposed iteration"
- Author (2026-12-07): "A PerspectivalHarmCategory is a concept that, according to our core principles,  is inherently perspective based.  It's basis perspective is represented by and recorded explicitly by the skos:Concept membership within the skos:ConceptScheme.  is this correct so far?"
- Author (2026-12-07, pressing the partial-sharing point): "regarding option A:  i am thinking we have already designed past the \"shared concept\" point.  whenever concepts are shared by perspectives or traditions or disciplines the \"sharing\" is most often \"partial\" or nearly true.  A skos:closeMatch rather than a skos:exactMatch.   And i thought we took a decision to use hub and spoke with hub for each perspective (typically generated by a council) with concepts \"held\" by multiple perspectives identified by skos:closeMatch (or possibly but rarely by skos:exactMatch) with a concept in a different hub."
- Author (2026-12-07): "the decision above of origin vs home vs use has to do with whether, how and where to attach or anchor the hub. correct?"

## Real-world examples
- Bentham's hedonic harm category: may originate in a utilitarian/Classical perspective, be used by Legal and Ethics perspectives, and appear in more than one catalog under a shared-membership design. Under Adopt A it would instead have one home concept and lateral `closeMatch`/`narrowMatch` links from other perspectives' local concepts.
- `hovoc:V1HarmCatalog` prefLabel admitted the gap: "v1 harm categories (source perspective not yet recorded)" — an origin gap, not a home gap.

## Why it matters to the book
- The book's pluralism claim depends on being able to say, for any harm category, whose conceptualisation it is, where it lives, and whether another tradition is using the same concept or a near match. If "basis perspective" is ambiguous, cross-tradition comparisons become rhetorical rather than inspectable.

## Open questions
- **Property name/shape for home anchor.** Reuse/restore `hasVocabulary` (S19) as `PerspectiveType -> skos:ConceptScheme`, or name it more narrowly (`hasHarmCategoryCatalog`)?
- **Origin edge.** Is `skos:historyNote` + `dcterms:source` sufficient for origin, or is an explicit object property needed (e.g. `originatedInPerspective` / provenance record) when an adopted concept's origin differs from home?
- **Cardinality under A.** If one home per category is settled, should `usesHarmCategory` be treated as maxCount 1 per concept (home) with cross-perspective recognition moved entirely to mapping edges?
- **Generator contract.** Once `hasVocabulary` exists, the generator should read it rather than infer scheme by IRI; this needs a schema/exporter decision.
- **Scheme-per-perspective plurality.** Can a perspective have multiple schemes (catalog + value scheme + terminology scheme) with only one being the harm-category catalog? (The handoff's "catalog is a role, not a synonym for scheme" points to yes.)

## Implementation
<!-- build state and what is pending; leave empty until decided -->
- 

## Development notes
<!-- dated entries appended over time; earlier entries are not edited -->
### 2026-12-14 — Harvested from 2026-12-07 conversation (Copilot, opencode/big-pickle)
- Created by harvesting [[agent__Hub_and_Spoke_Vocab_Catalog_-_resolving_tradition_vocab@20261207_134701|agent__Hub_and_Spoke_Vocab_Catalog_-_resolving_tradition_vocab@20261207_134701]]. The conversation's options/table were condensed into this note; original wording preserved for the key prompts.
- Related settled context (not restated as new decisions here): [[Decisions_Log]] 2026-11-28 membership/single-source rule; 2026-12-07 Adopt A (restored 2026-12-10); 2026-12-10 mapping-clause amendment.
- This note intentionally separates the still-open attachment/identity questions from the already-settled Adopt A topology.

## Follow-on notes
- [[Design Note - Council as Generation Profile, Not Owner (open)]]

## Related
- [[HO-II.d.3 Hub and Spoke Pattern]]
- [[Handoff - Hub and Spoke Tradition Vocabulary]]
- [[Handoff - Catalog Partitioning and Run Outputs]]
- [[Harm Ontology v0.03.01 Draft Model]]
- [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]]
- [[Decisions_Log]]
- [[agent__Hub_and_Spoke_Vocab_Catalog_-_resolving_tradition_vocab@20261207_134701]]
- [[2026-12-07 Hub and Spoke Catalogs and Council Ownership Session]]
- [[2026-12-07 Hub and Spoke Vocabulary Layer Session]]
