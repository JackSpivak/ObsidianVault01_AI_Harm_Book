---
type: session
status: developing
tags: [handoff, ontology/harm, ontology/vocabulary, ontology/skos]
aliases: [Hub and Spoke Vocabulary Handoff, Tradition Catalog Anchor Handoff]
created: 2026-12-07 12:40 AM
updated: 2026-12-07 12:40 AM
workstream: Harm Ontology / v0.03.01 / Perspectives and Catalogs (HO-II.d)
latest_session: "[[2026-12-07 Hub and Spoke Catalogs and Council Ownership Session]]"
parent_handoff: "[[Handoff - Harm Ontology]]"
previous_handoff: "[[Handoff - Perspective Vocabulary and v3 Follow-ups]]"
---

# Handoff — Hub and Spoke Tradition Vocabulary

*Rolling, forward-facing note. Overwrite it at each session close; history lives in the session notes and in git. Attach this note to start a new chat.*

**The question this workstream has to answer:** what, in the v0.03.01 ontology, anchors a tradition's harm catalog — and is the fictitious council an owner, a version marker, or nothing at all?

## Status
- Analysis only. **No decision was logged on 2026-12-07.** The anchor edge is still absent from the model.
- Settled earlier and not reopened: `PerspectiveType usesHarmCategory PerspectivalHarmCategory` is the single stored membership; `skos:inScheme` is generated; names are directional (2026-11-28). Per-perspective category branches alongside shared core concepts were allowed on 2026-12-02.
- Blocking: HD30 (vet and confirm category definitions) still bars any `usesHarmCategory` link and any definition edit. Ledger V1 (scheme naming), V2 (scheme keyed to discipline or tradition) and O10 (keying; where hub narrative lives) remain open, with V2 blocking O10.

## Where we are
- **The catalog has no ontology attachment.** A `skos:ConceptScheme` is the vocabulary layer for a source perspective, but no object property connects a scheme to a `PerspectiveType` or a `Council`. `hasVocabulary` exists only as superseded skeleton item S19.
- **Membership is not origin, home or use at once.** `usesHarmCategory` records *use* (many-to-many, stored). `skos:inScheme` is generated from it. *Origin* has no explicit edge — `hovoc:V1HarmCatalog` still reads "source perspective not yet recorded". *Home* cannot be resolved because the scheme has no owner.
- **The author's topology is not the logged topology.** Logged: hub = cross-discipline idea in `hov:hubs`, spokes = perspective terms in the perspective scheme. Described in session: one hub **per perspective**, with lateral graded `skos:closeMatch` between concepts in different hubs. If adopted, it supersedes the shared-core part and makes `skos:inScheme` one-to-one.
- **Partial sharing is already the discipline.** `exactMatch` rare and defended; `closeMatch` normal; `closeMatch` is not transitive, so convergence must be computed as a connected component, not inferred.
- **Council is not an owner.** It is `dul:Collection` in the draft model, not an Agent. If council = "a name for the perspectival and stylistic rules", it adds no owner. But it is not identical to the perspective either: the style/procedure half (anti-centroid entry, steelman-before-strike, Distinct-Mechanism Gate, saturation threshold) belongs to the method, not the tradition.
- **Ownership follows existence, not content.** A `PerspectiveType` is intersubjectively real; a council is a prompt. Collapsing them would also collapse `heldBy`/`transmittedBy`.

## Pending (proposed, not decided)
- **Topology.** (a) Mesh of per-perspective catalogs with lateral graded links; (b) logged cross-discipline hub with perspective spokes; (c) hybrid with a thin derived hub layer for navigation and counting.
- **What "hub" names.** The scheme/catalog, a top `skos:Concept`, or an emergent cluster. Do not use one word for all three.
- **Home anchor.** `PerspectiveType hasVocabulary skos:ConceptScheme` (assistant's recommendation), `Council` as a versioning node, or IRI convention only.
- **Source of membership.** Keep `usesHarmCategory` stored with `maxCount 1` per concept (needed if home is exclusive), or store `skos:inScheme` and derive `usesHarmCategory`.
- **Origin edge.** A separate `originatedInPerspective`, or `dcterms:source` + `assertedBy` + `skos:historyNote` only.
- **Council's resting place.** Deleted, or kept as a `GenerationProfile` in the method layer referenced by a `prov:`-flavoured generation record.

## Next step
1. Fix the topology first. Nothing below is safe to mint before it, because (a) and (b) need different cardinalities.
2. State the council answer in one line for the ledger: *council = generation profile, not owner*.
3. If topology is per-perspective, log the supersession of the logged hub/spoke shape explicitly, then log `PerspectiveType hasVocabulary skos:ConceptScheme`.
4. Add the generation record: attribute the artifact to the real author and model, cite the council as a used profile, and keep grounding in real documents.
5. Only then reopen S19/V2/O10 and the `maxCount 1` membership rule.

## Cautions
- **Do not write `hasVocabulary` before the topology decision** — it looks settled because it is a two-word fix, and it is not.
- **Do not put `Council` in any range that expects an Agent.** It is `dul:Collection`. A council-level ownership edge would be the same species of error as v1's OWL harm classes.
- **The crosswalk already carries the defect.** The `assertedBy` column in [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]] mixes `Legal Council` / `Classical Council` with `Claude Opus 5.5 (this session)`. The note discounts for non-independence in prose; the structure does not.
- **Convergence is weaker than it looks.** All seven councils were voiced by one model. Treat multi-council agreement as structured friction, not independent evidence.
- **HD30 stays closed.** Category definitions are unvetted, so matching and `usesHarmCategory` links are premature.
- **Fiction is fine; unmarked fiction is not.** The vault already runs fictional toy cases and labels them. The failure mode is a fiction in a position reserved for real holders, producers or asserters.

## Read first
1. [[2026-12-07 Hub and Spoke Catalogs and Council Ownership Session]] — the full reasoning and the author's own wording.
2. [[Harm Ontology v0.03.01 Draft Model]] — "Catalogs & Council Concept Schemes", "Attachment Rule", relations, `Council`, `ClassificationClaim`.
3. [[HO-II.d.3 Hub and Spoke Pattern]] — the logged topology and its open questions.
4. [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]] — worked hubs, mapping grades, the `assertedBy` problem.
5. [[Design Note - Perspectives, Disciplines, Traditions and Agency (open)]] §9 — generator design; "fails if a perspective has no vocabulary scheme".
6. [[v0.03.01 — Feature Roadmap and Change Ledger]] — V1, V2, O10, S19, HD30.
7. [[Modular Council Pipeline - Five Skills, Candidate Register and Saturation Gates]] — what a council actually is as a procedure.

## Previous sessions
- [[2026-12-07 Hub and Spoke Catalogs and Council Ownership Session]] — current.
- [[2026-11-28 Harm Ontology Membership and Vocabulary Session]] — single membership record, directional naming, dual typing.
- [[2026-11-20 Harm Ontology Sample Review and Methodology]] — hub and spoke clarified; scheme keying question (V2) opened.
- [[Handoff - Perspective Vocabulary and v3 Follow-ups]] — the previous note in this line.
