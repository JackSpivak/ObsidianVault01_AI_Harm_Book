---
type: session
status: developing
tags: [handoff, ontology/harm, ontology/vocabulary, ontology/skos]
aliases: [Hub and Spoke Vocabulary Handoff, Tradition Catalog Anchor Handoff]
created: 2026-12-07 12:40 AM
updated: 2026-12-07 3:25 PM
workstream: Harm Ontology / v0.03.01 / Perspectives and Catalogs (HO-II.d)
latest_session: "[[2026-12-07 Hub and Spoke Vocabulary Layer Session]]"
parent_handoff: "[[Handoff - Harm Ontology]]"
previous_handoff: "[[Handoff - Perspective Vocabulary and v3 Follow-ups]]"
---

# Handoff — Hub and Spoke Tradition Vocabulary

*Rolling, forward-facing note. Overwrite it at each session close; history lives in the session notes and in git. Attach this note to start a new chat.*

**The question this workstream has to answer:** what, in the v0.03.01 vocabulary layer, anchors a perspective's catalog and a contested schema property — and what is the smallest structure that makes cross-tradition comparison legible without reconciling traditions into one container?

## Status
- Analysis only. **A was adopted by the author in session (2026-12-07):** one home per `PerspectivalHarmCategory`, sharing only by `skos:closeMatch`/`skos:exactMatch`. The missing 2026-12-07 row was **restored to `Decisions_Log.md` on 2026-12-10**, and its fourth clause was **amended the same day** (see below).
- The anchor edge (`PerspectiveType hasVocabulary skos:ConceptScheme`) is design-settled by A but not minted in the model. No ontology file, catalog or design note was edited.
- Blocking: HD30 still bars any `usesHarmCategory` link, any `skos:inScheme` generation, any definition edit and any mapping grade (a grade is a judgement about definitions). Ledger V1, V2, O10, S19 remain open; V2 blocks O10.

## Where we are
- **Five bags (do not conflate):** catalog (7, one per perspective; members = harm categories) · terminology scheme (~11, one per discipline; owner unresolved) · hub scheme (1, no owner) · value scheme (per property) · value classification (per perspective, item 3). A catalog is a role, not a synonym for "scheme".
- **A (adopted 2026-12-07; logged and amended 2026-12-10):** one home catalog per category; home and origin are one fact (`skos:historyNote` for origin). No shared harm categories. Invariant: **no scheme in the vocabulary layer may contain categories from two perspectives.** `V1HarmCatalog`, `HarmCategory`, `MergedHarmCatalog` leave the layer (v1 categories re-home later with `prov:wasDerivedFrom`). `<Perspective>HarmCatalog` naming; `LegalPerspectiveVocab` retired as an object name. No universal root — per-catalog `skos:hasTopConcept`; "all harms" is a union query.
- **A's mapping clause, amended 2026-12-10.** (a) *Home:* every category carries exactly one `skos:inScheme`, and no mapping edge may be the only statement of where a category belongs. (b) *Identity:* `skos:exactMatch` is never asserted inside one catalog — two IRIs for one category contradict one home per category, and transitivity (S45) would collapse a branch. (c) *Similarity:* `skos:closeMatch` **may be asserted inside a catalog or across catalogs**; symmetric only (S44), not transitive (§10.6.3), so it claims substitutability for some retrieval purposes and forms no class. (d) *Hierarchy:* no **asserted** `skos:broader` crosses a catalog; where the true parent sits in another catalog use `skos:broadMatch`/`skos:narrowMatch` and accept the entailed `skos:broader` (S41). The old wording "`closeMatch`/`exactMatch` never inside one" is withdrawn: it treated a similarity edge as an equivalence edge, and its diagnosis (a mixed 12-08 scheme) was wrong — that artifact is one perspective across 11 traditions, and `ho:tradition` is orthogonal to the partition.
- **Council = producer; `PerspectiveType` = holder.** A council (`dul:Collection`) never holds, owns or asserts; ownership follows existence, not content. The council's stylistic/procedural half is a generation profile (method layer), not an owner.
- **Hub survives in one sense only:** a `skos:Concept` naming a **schema property** across perspectives. Belongs to no catalog; has no members; owned by no perspective. Its only non-replaceable justification is the **common measure** (distance from a neutral account, including zero) — it does not align or reconcile. A hub is never minted for a harm category, `exactMatch` included.
- **Pass 1b (term-level, 49 rows):** 6 properties at degree ≥3 (`congruence` 5, `effectOnHolder` 5, `method` 4, `omission` 4, `foundationalCommitments` 3, `divergesFrom/convergesWith` 3) and 6 at degree 2 (`accountabilityLocus`, `whoseVoice`, `moralCircle`, `unitOfMeasure`, `consentToBeSeen`, `costBearer`). Council coverage ≠ discipline degree (`accountabilityLocus` recovers via `pa:` Thompson inside the Logic council). Four rows were non-namings (~9%).
- **Drafting result:** 6 neutral accounts are writable (`congruence`, `costBearer`, `consentToBeSeen`, `accountabilityLocus`, `whoseVoice`, `moralCircle`); 6 are not (`effectOnHolder`, `foundationalCommitments`, `omission`, `divergesFrom/convergesWith`, `method`, `unitOfMeasure`). $H$ revises 12 → 6 (floor, not budget). Split before a hub: `effectOnHolder`, `foundationalCommitments`, `omission`, `divergesFrom/convergesWith`.
- **Generative-mechanism caveat:** the property set is gap accretion by seven personas (endoxa; self-diagnosed). Magnitude roughly right for the lens facet (~90), distribution skewed (law/epistemics heavy; power/infrastructure/ecology/collective thin; four ★ properties unvisited). Adequacy criterion reframed: enough properties to make what this lens cannot find *legible*, not to find all harm (HO-004/HO-005).
- **Build order:** build the `namesProperty` anchor first, hold the hubs. The anchor is one triple per term and stable under a growing property population; authored neutral definitions are not.

## Pending (proposed, not decided)
- **~~Restore/log the A decision row~~ — done 2026-12-10:** row restored to [[Decisions_Log]] and its mapping clause amended.
- **Hub scheme naming:** `NeutralAccountScheme` / `NeutralAccount` (recommended) vs `CommonMeasureScheme` vs keep `hov:HubScheme`. Reject "Language" and "scheme property" (use schema property).
- **Anchor shape:** `hov:namesProperty` with SHACL constraint (not an OWL range, to avoid property/individual punning) vs `rdfs:seeAlso` (documentation only). Subject of the triple (hub concept or discipline concept) unresolved. `hov:documentsProperty` is a placeholder, not declared.
- **Terminology scheme ownership:** disciplines are neither `PerspectiveType`s nor councils (S21 deferred 2026-11-26); a `Discipline` owner class is missing.
- **Value-level material (item 3):** `hov:blindSpot`/`acceptedHarm` are values, not hubs; crosswalk branch mappings are value-level `relatedMatch`/`closeMatch`. Per-perspective value classification (Integral altitude case) unresolved.
- **Prefix split:** `hov:` hubs vs `hovoc:` catalogs/categories — legibility gain, no semantic gain, IRI churn.
- **`hov:hubs` naming defect** (scheme and member share a name) — see [[HO-II.d.3 Hub and Spoke Pattern]] l.41, 48.
- **Failure-mode × discipline grid** (read-only, one sitting) to draw the hole-map; recommended before authoring definitions.
- **Crosswalk `assertedBy` repair:** councils and model are mixed in one field.

## Next step
1. Verify/restore the 2026-12-07 A decision row in [[Decisions_Log]] (do not guess wording; reconstruct from this session's "Decisions made" and the transcript).
2. Run the failure-mode × discipline grid (rows = ~10 failure modes; columns = disciplines, not personas) as a read-only hole-map, **or** record the artefact caveat and move to the anchor.
3. Decide anchor shape and subject; then mint the smallest `namesProperty` pattern (no hub definitions yet).
4. Only after HD30: vet the six drafted accounts (sufficiency, non-privilege, gradeability), then map discipline terms at grades.

## Cautions
- **Do not write `hasVocabulary` / `usesHarmCategory` / `skos:inScheme` before HD30 and the anchor/owner decisions.** The two-word fix is tempting and premature.
- **Do not put `Council` in any range expecting an Agent.** It is `dul:Collection`.
- **HD30 blocks grades too.** A grade is a judgement about definitions; unvetted definitions mean unvetted edges.
- **Neutral ≠ objective.** A neutral account is authored; record provenance.
- **Label is not evidence.** Grades compare definitions; identical labels can be `closeMatch` and different labels can be `closeMatch`.
- **$H = 6$ is a floor over an artefact**, not a budget. Do not treat the six accounts as the final hub population.
- **Do not recreate a container that reconciles perspectives.** "Common measure" compares; it does not merge.

## Read first
1. [[2026-12-07 Hub and Spoke Vocabulary Layer Session]] — this session's full reasoning, passes and drafted accounts.
2. [[2026-12-07 Hub and Spoke Catalogs and Council Ownership Session]] — the prior ownership/topology thread.
3. [[Decisions_Log]] — confirm whether the 2026-12-07 A row is present; restore if missing.
4. [[Harm Ontology v0.03.01 Draft Model]] — "Catalogs & Council Concept Schemes", "Attachment Rule", line 231 (still to be narrowed under HD30).
5. [[HO-II.d.3 Hub and Spoke Pattern]] — logged topology and the `hov:hubs` naming defect.
6. [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]] — worked hubs, mapping grades, `assertedBy` defect.
7. [[PerspectiveStructure (revised)]] — canonical property tree / ★ tier.
8. [[v0.03.01 — Feature Roadmap and Change Ledger]] — V1, V2, O10, S19, HD30.

## Previous sessions
- [[2026-12-07 Hub and Spoke Vocabulary Layer Session]] — disentangled the layer; A adopted (log row missing at close); passes 1/1b; 6 draft accounts; anchor-first order.
- [[2026-12-07 Hub and Spoke Catalogs and Council Ownership Session]] — ownership/topology analysis; no decision logged.
- [[2026-11-28 Harm Ontology Membership and Vocabulary Session]] — single membership record, directional naming, dual typing.
- [[2026-11-20 Harm Ontology Sample Review and Methodology]] — hub and spoke clarified; V2 opened.
- [[Handoff - Perspective Vocabulary and v3 Follow-ups]] — previous note in this line.
