---
type: session
status: seed
tags:
  - session/harm-ontology
  - session/vocabulary
  - session/skos
aliases: [Council Ownership Session, Hub and Spoke Anchor Session]
created: 2026-12-07 12:40 AM
session_date: "2026-12-07 12:40"
participants: [Author, "Copilot: opencode/big-pickle"]
source: agent__hub_and_spoke_tradition_vocabulary (this chat)
workstream: Harm Ontology → [[Handoff - Hub and Spoke Tradition Vocabulary]]
harvested_through: 2026/12/07 00:40
continued_in:
topics: [hub and spoke, skos:ConceptScheme anchor, PerspectivalHarmCategory, council as fiction, PerspectiveType, provenance]
---

# 2026-12-07 Hub and Spoke Catalogs and Council Ownership

## Summary
- The chat opened by asking **to what objects the hub-and-spoke catalog (`skos:ConceptScheme`) is attached, and by which object properties**, in the current v0.03.01 iteration. Finding: it is not attached at scheme level at all. The only stored edge is category-level `usesHarmCategory`; `skos:inScheme` is generated; no property links a scheme to a `PerspectiveType` or a `Council`.
- It then reviewed **meaning, use, rationale and a worked example** for the four core objects — `PerspectiveType`, `PerspectiveSpecification`, `PerspectivalHarmCategory`, `Assessment`/`HarmAssessment` — against the goal of discovering, classifying and assessing harm in a description of a situation. Five loose points were named.
- The author proposed that a category's **"basis perspective" is recorded explicitly by `skos:inScheme` membership**. The answer separated three readings of "basis" — origin, home, use — showed that only use is currently stored, and that the scheme has no modelled owner.
- The author then described a **topology of one hub per perspective**, with sharing carried by lateral graded `skos:closeMatch`. This was flagged as differing from the logged topology (hub = cross-discipline concept, spokes = perspective terms) and as potentially superseding the shared-core part of the 2026-12-02 decision.
- The closing thread tested the author's integrity worry: **the councils are fictitious generative devices**, so any council owns/produces claim collapses into "the perspective owns/produces the catalog". The answer: the identity holds for *content* and fails for *existence*; ownership is an existence relation; `Council` is already `dul:Collection`, not an Agent. Council is therefore not an owner, but also not redundant — its stylistic half is method.

## Decisions made
- **None.** No row was added to [[Decisions_Log]] this session. Every conclusion below is analysis awaiting the author's call; only prior decisions were cited (2026-11-28 single membership record and directional naming; 2026-12-02 per-perspective category branches alongside shared core).

## Positions reached (not logged)
- **The scheme has no ontology anchor.** `hasVocabulary` exists only as superseded skeleton item S19; the generator design says it writes "the scheme of that perspective" but nothing says which scheme that is. Deriving it from the IRI is a naming convention, not a modelled fact.
- **Membership ≠ basis perspective.** `skos:inScheme` records *use* (and is generated), not origin and not ownership. Origin currently has no explicit edge; the v1 placeholder admits it ("source perspective not yet recorded").
- **Origin / home / use are three edges, not three settings.** Only home is an ontology anchor; origin is provenance; use is lateral alignment.
- **Council is not an owner.** If council = a name for the perspectival plus stylistic rules, the council adds no owner. But it is also not identical to the perspective: the style rules (anti-centroid entry, steelman-before-strike, Distinct-Mechanism Gate, saturation threshold) are not part of the tradition. That half is method.
- **Ownership follows existence, not content.** A `PerspectiveType` is intersubjectively real (texts, practitioners, institutions, transmission); a council is a prompt. Collapsing bodies into contents would also collapse `heldBy`/`transmittedBy`, destroying the distinction between a tradition and the people who carry it.
- **What breaks if council ownership is recorded:** (1) holder confusion — a fiction becomes queryable beside the claimant's expert, the operators' association and the appeal court; (2) evidence laundering — the citation chain terminates in a body that does not exist; (3) version opacity — a dated generation is attributed to a timeless frame, reintroducing the type/use confusion `PerspectiveSpecification` exists to prevent.
- **Recommended shape:** `PerspectiveType hasVocabulary skos:ConceptScheme` as a descriptive home edge; `usesHarmCategory` stays the stored membership with `skos:inScheme` generated; a generation/provenance record (`prov:`-flavoured) attributes the artifact to the real author and model and cites the council as a used profile; grounding terminates in real documents.

## How the thinking moved
- **"Attached" was the wrong question.** The first pass looked for a scheme-level property and found none; the attachment is at category level, and the scheme edge is generated. That reframed the whole thread from "which object owns the catalog" to "which relation are we actually looking for".
- **One membership → three readings.** Treating `skos:inScheme` as the record of the basis perspective assumed one relation. Splitting origin/home/use showed the assumption carried three facts and recorded only one of them, and that the one recorded is the generated copy, not the source.
- **Shared concept → per-perspective concept.** The author's "we have already designed past the shared concept point" is a genuine topology change: if every concept has one home and adoption is lateral `closeMatch`, multi-membership disappears and `usesHarmCategory`/`skos:inScheme` become one-to-one. Recognised as superseding, not as a clarification of, the logged shape.
- **"Council = perspective" → true of content, false of existence.** The decisive move was asking what kind of thing can own something. The draft model already types `Council` as `dul:Collection`, so an ownership property from it would be a category error of the same species as v1's OWL harm classes.
- **Redundant → but not empty.** The council's stylistic half is not in the perspective, so the identity is inexact. That rescued the council as a method-layer generation profile while removing it from the ontology as an owner.
- **A live defect surfaced.** The `assertedBy` column in [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]] mixes `Legal Council` / `Classical Council` with `Claude Opus 5.5 (this session)` — a method profile and a real model agent in one field, typed as interchangeable. The note already discounts for it in prose ("not independent"); the structure does not.

## Concepts introduced
- **Mode-of-existence test for ownership**: an ownership or production claim is valid only if the subject exists as an agent; equal content does not imply equal standing. → promote? (n — belongs in the decision record)
- **Body vs content collapse**: identifying a council with a perspective's rules is an identity of content, not of existence. → promote? (n — keep in the session)
- **Generation profile**: the council as a named, reproducible procedure (perspective principles + style rules + roster + round structure), a method-layer value referenced by provenance rather than a subject in the ontology. → promote? (y — Method note candidate)
- **Evidence terminal test**: every grounding chain must terminate in a real document; a fiction may appear as procedure, never as warrant. → promote? (n)
- **Three edges of "basis"**: origin, home and use, with only home being an ontology anchor. → promote? (y — likely part of the vocabulary decision note)

## Open questions
- **Topology:** mesh of per-perspective catalogs with lateral graded links (author's description), the logged cross-discipline hub with perspective spokes, or a hybrid with a thin derived hub layer for navigation and counting?
- **What does "hub" name** — the catalog/scheme, a top `skos:Concept` inside it, or an emergent cluster? The logged rule says a hub is a `skos:Concept`.
- **Home anchor:** `PerspectiveType hasVocabulary Scheme`, or `Council` as a versioning node, or IRI convention only?
- **Membership cardinality:** keep `usesHarmCategory` as the stored source with `maxCount 1` per concept, or store `skos:inScheme` and derive `usesHarmCategory`? One must be the source.
- **Origin property:** does origin need its own edge (`originatedInPerspective`), or are `dcterms:source` + `assertedBy` + `skos:historyNote` enough?
- If the council becomes a generation profile, where does it live — `00_Methods/`, the ontology's provenance layer, or only in the session/pipeline notes?
- Should `assertedBy` be range-restricted to real agents (author, model) with the council moved to a separate `usedProfile` edge?
- Does the fiction issue require a status annotation on generated concepts at generation time, beyond `skos:editorialNote` and the still-closed HD30 vetting gate?

## Original wording
> "In our current design direction we have a decision to use a hub and spoke design for a skos:ConceptScheme to provide a catalog of domain/discipline/perspective specific vocabularies of harm types. to what objects is this catalog attached and with what specific object properties in the current proposed iteration"
- **Attribution:** Author

> "please review the meaning, use and rationale with an example for each PerspectiveType / PerspectiveSpecification / PerspectivalHarmCategory / Assessment (and presumably subclass HarmAssessment) specifically with respect to the goal of discovering, classifying and assessing harm in a description of a situation"
- **Attribution:** Author

> "A PerspectivalHarmCategory is a concept that, according to our core principles, is inherently perspective based. It's basis perspective is represented by and recorded explicitly by the skos:Concept membership within the skos:ConceptScheme. is this correct so far?"
- **Attribution:** Author

> "i am thinking we have already designed past the "shared concept" point. whenever concepts are shared by perspectives or traditions or disciplines the "sharing" is most often "partial" or nearly true. A skos:closeMatch rather than a skos:exactMatch. And i thought we took a decision to use hub and spoke with hub for each perspective (typically generated by a council) with concepts "held" by multiple perspectives identified by skos:closeMatch ... the decision above of origin vs home vs use has to do with whether, how and where to attach or anchor the hub. correct?"
- **Attribution:** Author

> "the councils are all fictitious. they are generative fictional devices used procedurally to artificially operate from a set of perspectival principles and stylistic rules to generate a 0. classified catalog of harm types that would be 1. consistent with the membership, tradition and literature of the "council's" perspectival focus 2. historically and academically grounded in cited evidence 3. comprehensive - iteratively assembled with a residual sequential value added endpoint"
- **Attribution:** Author

> "any claim that a council owns or produces a catalog of harms would be identical with saying that a perspective owns or produces the catalog because the fictitious council is simply a name for the perspectival and stylistic rules around which it is constructed"
- **Attribution:** Author

## External references
| Reference | Used for | Status |
|---|---|---|
| None | No web source consulted; every claim came from vault notes | — |

## Artifacts touched
- Read: [[Harm Ontology v0.03.01 Draft Model]] (relations, Council, Catalogs & Council Concept Schemes, Attachment Rule, v1 import); [[Decisions_Log]]; [[2026-11-28 Harm Ontology Membership and Vocabulary Session]]; [[2026-12-06 Causal Chain, Harm Grammar and AIAAIC Session]]; [[HO-II.d.3 Hub and Spoke Pattern]]; [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]]; [[Design Note - Perspectives, Disciplines, Traditions and Agency (open)]] §9; [[Harm Ontology v0.03.01 Design Notes - Part 1 - Assessment Architecture and Core Realizations]]; [[v0.03.01 — Feature Roadmap and Change Ledger]] (V1, V2, O10, S19, HD30); [[Harm Ontology v3.1 - Skeleton Schema (proposed)]]; [[Design Idea - Vocabulary Placement - Narrative, OWL Classes or Mixed]]; [[Design Idea - Import AIAAIC as a Graded SKOS Catalog]]; [[Handoff - Perspective Vocabulary and v3 Follow-ups]]; [[Modular Council Pipeline - Five Skills, Candidate Register and Saturation Gates]]; [[HO-III.b Reusing Expert Domain Vocabularies]]; `Templates/Session.md`; `Templates/Handoff.md`.
- Created: this note; [[Handoff - Hub and Spoke Tradition Vocabulary]].
- Edited: none outside the two new notes.

## Follow-ups
- [ ] Decide the topology (mesh / logged hub / hybrid) before any property is minted.
- [ ] Decide what "hub" names, and retire the plural `hov:hubs` confusion if the answer is "scheme".
- [ ] Answer the council question in one line for the ledger: council is a generation profile, never an owner.
- [ ] If adopted, log `PerspectiveType hasVocabulary skos:ConceptScheme` and the `maxCount 1` membership rule.
- [ ] Repair the `assertedBy` fields in the crosswalk so councils and the model are not in one column.
- [ ] Check whether HD30 (category definition vetting) should stay closed until the anchor decision lands.
- [ ] Confirm whether the harvested "generation profile" and "three edges of basis" deserve their own idea/method notes.
- [ ] Add this handoff to the relevant bookmark index entry.

## Closing checklist
A session = one Copilot chat, from its first message to this checklist. Pauses don't end it.
- [x] Harvest new ideas (incremental, from `harvested_through`)
- [x] Update `harvested_through`
- [x] Add anything after the last update to this note
- [x] Rewrite the workstream's Handoff note (forward-facing, short)
- [ ] Set `status: archived`; later set `continued_in`
- [ ] Rename the chat in Copilot history: "[CLOSED] Hub and spoke anchor → see session note"
- [ ] Start a new chat with the Handoff note attached. Don't reopen this one; read its transcript selectively if needed.

## Related
- [[Handoff - Hub and Spoke Tradition Vocabulary]]
- [[Handoff - Harm Ontology]]
- [[Handoff - Perspective Vocabulary and v3 Follow-ups]]
- [[Harm Ontology v0.03.01 Draft Model]]
- [[HO-II.d.3 Hub and Spoke Pattern]]
- [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]]
- [[Design Note - Perspectives, Disciplines, Traditions and Agency (open)]]
- [[v0.03.01 — Feature Roadmap and Change Ledger]]
- [[Modular Council Pipeline - Five Skills, Candidate Register and Saturation Gates]]
- [[Decisions_Log]]
