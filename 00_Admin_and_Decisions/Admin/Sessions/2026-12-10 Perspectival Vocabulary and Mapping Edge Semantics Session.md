---
type: session
status: archived
tags:
  - session/harm-ontology
  - session/vocabulary
  - session/skos
  - session/remedy
aliases: [Mapping Edge Session, Perspectival Vocabulary Session, Amended A Session]
created: 2026-12-10 16:40
session_date: "2026-12-10 08:35"
participants: [Author, "Copilot: opencode/big-pickle"]
source: copilot/copilot-conversations/agent__based_on_discussions_chats,_notes,_and_attached_resources_in_the@20261210_083547.md (this chat)
workstream: Harm Ontology → [[Handoff - Mapping Edges and Catalog Conformance]]
harvested_through: 2026-12-10 16:40
continued_in:
topics: [harm category, perspective, lens, agency, remedy, dul:Norm, council, instantiation, skos:closeMatch, skos:exactMatch, skos:broader, mapping properties, pair discipline, catalog partition, exporter]
---

# 2026-12-10 Perspectival Vocabulary and Mapping Edge Semantics

## Summary

One long session in four movements, ending in the first clean audit of what A's mapping clause was ever protecting.

- **The perspective was separated from its holders.** The author rejected "the perspective applies / uses a category" as a category error: *"it is fundamentally incorrect to claim a Perspective can apply anything. it is a lens held by or used by an agent"*, and a `HarmCategory` is *"a framing that enables classification"*, never the subject of an agentive verb. That killed the earlier "applicability/use" property axis and moved the whole `respond` axis onto agents.
- **The remedy layer was designed by subtraction.** `RemedialObligation` is a `dul:Norm`, not an action (the author's counter-example: a requirement that binds under a moral perspective with no enforcement authority); the document that states it is a separate carrier (`dul:expresses`), either declarative or performative; `RemedialIntervention` is a recipe (`dul:Plan`); `RemedialAction` is an ordinary `Factor` in a chain, differing only by intent (S47–S52).
- **Run 05 was found to be blocked on a missing field.** The exporter needs to know which perspective it is exporting, and stage 01 never says. That produced the council analysis: a council is neither the lens nor a set (S53), a lens admits many seatings and one seating is one version (S55), and stage 01 must declare `ledger.perspective` (S54).
- **The blocking rule was then audited and found defective.** Chasing whether two similar categories may be `skos:closeMatch` inside one catalog exposed that A's clause — "`closeMatch`/`exactMatch` never inside one" — had **no recorded rationale anywhere in the vault**, rested on a diagnosis of the 12-08 artifact that was factually wrong, and aimed at the wrong property. It was replaced by a four-part clause and a separate pair-discipline rule, both logged.

## Decisions made

All rows written to [[Decisions_Log]] this session; the ledger (`S43`–`S55`) carries the proposals and their dependency wiring but **no** settled-row entries for the two 2026-12-10 decisions below.

- **2026-12-10 — A's mapping clause amended (logged).** (a) *Home:* every category carries exactly one `skos:inScheme`, and no mapping edge may be the only statement of where a category belongs. (b) *Identity:* `skos:exactMatch` is never asserted inside one catalog — two IRIs for one category contradict one home per category, and transitivity (S45) would collapse a branch. (c) *Similarity:* `skos:closeMatch` may be asserted inside a catalog or across catalogs; symmetric only (S44), not transitive (§10.6.3), so it claims substitutability for some retrieval purposes and forms no class. (d) *Hierarchy:* no **asserted** `skos:broader` crosses a catalog; where the parent sits elsewhere use `skos:broadMatch`/`narrowMatch` and accept the entailed `broader` (S41). Author: *"this sounds good".*
- **2026-12-10 — Pair discipline: at most one relation per ordered pair (logged).** (1) `broader`/`narrower` with `related` is inconsistent (S27 via S22) and the exporter must **refuse and report**, not drop silently; the 12-08 CP-08 → CP-09 drop is that rule applied as a courtesy. (2) `broader` with `closeMatch` on one pair is barred — a specialisation cannot be interchangeable with its parent, and symmetry makes the pair claim interchangeability both ways; use `broadMatch`. (3) At most one mapping grade per pair. (4) `related` alongside `closeMatch` is redundant but allowed.
- **2026-12-07 — adopt A restored to [[Decisions_Log]]** in its intended form, flagged "row restored 2026-12-10; clause 4 amended 2026-12-10". The row was stated in chat on 2026-12-07 and never written; three later documents relied on it as though it were logged.

## Positions reached (not logged)

- **Lens ≠ holder ≠ category.** A `PerspectiveType` is a `dul:Description` and cannot use, apply, respond or voice. Agency belongs to holders, assessors and the convened instrument. `framesHarmCategory` is the only stored direction; `framedByPerspective` is read or generated (S44).
- **A council is an instantiated agent, in three layers.** `PerspectiveType` (lens) → council specification (the stage-01 recipe: roster, budgets, seed, lens) → instantiated council-agent. The relation is **instantiation**, not membership. `dul:Collection` is rejected: a set does not act, and a collection with a seed makes membership determine behaviour (S53).
- **One lens, many seatings.** Seating a second Classical council does not create a second perspective; the version is the specification/the run, and framing is specification-relative (S55). This is what makes the "accumulate into one Classical catalog" ambition representable at all.
- **No merge, many `closeMatch`.** A later seating adds categories to the same catalog and links near-duplicates laterally; merging them would misrepresent how many traditions actually endorsed the category.
- **A's clause had no argument behind it.** The only recorded justification was the 2026-12-09 diagnosis of the 12-08 artifact, and that diagnosis is wrong: the artifact holds **one** perspective (the ancient council) across **11** traditions, and `ho:tradition` is orthogonal to the partition by its own definition.
- **The clause also disabled the pipeline.** The ledger has `close_match_ids` and the exporter emits `skos:closeMatch`; it has no `exact_match_ids`. So the clause barred the only mapping the pipeline can write, in the only catalog shape the main case produces.
- **The one real semantic objection is `exactMatch`.** In-scheme `exactMatch` says two IRIs are one category with two homes, and its transitivity can collapse a branch. That objection belongs to `exactMatch` alone; `closeMatch` entails nothing beyond symmetry.
- **The independence rule was rejected as unenforceable.** "A grade is evidence only between independently produced categories" sounds right but cannot be checked: within a run the members deliberate, and across seatings the later council may have seen the earlier catalog. A reason note on every grade was deferred, not adopted — HD30 already blocks every grade.
- **`broadMatch` exposes a defect in the old wording.** Because `broadMatch ⊑ broader` (S41), "`broader` never crosses a catalog" is violated by correct use of SKOS's own cross-catalog property unless it is read as *asserted* `broader`.

## Concepts introduced

- **Assertion-scoped rule:** a constraint on what may be *written*, as distinct from what may be *entailed* — the distinction the old `broader` clause lacked. → promote? (y)
- **Pair discipline:** one relation per ordered pair, with formally inconsistent pairs refused rather than repaired. → promote? (y)
- **Retrieval substitutability:** the exact claim `skos:closeMatch` makes — interchangeable "in some information retrieval applications", not identical and not same-home. → promote? (y)
- **Specification-relative framing:** a category is visible through the seating that produced it; type-level visibility is a query over the type's specifications. → promote? (y)
- **Refuse-and-report:** the exporter fails the pair and says so, instead of silently dropping one edge (the CP-08/CP-09 precedent). → promote? (y)

## Retractions recorded

The session produced more corrections than conclusions; all are recorded here so they are not re-derived.

- **"In-scheme `closeMatch` violates A"** — withdrawn. It violated a project convention, and the convention was amended.
- **"Banning it duplicates a derivable fact"** — my citation was wrong. The 2026-11-28 rule is about two *stored copies* drifting (`usesHarmCategory` vs hand-written `skos:inScheme`), not about predicate choice. The accurate complaint is narrower: the ban buys no new distinction and removes an available claim.
- **"Siblings + `closeMatch` contradicts `ho:harmMechanism`"** — too strong. `ho:harmMechanism` carries a *purpose* clause ("separates sibling categories that share an effect but not a mechanism"); two siblings with one mechanism violate the purpose, not a constraint.
- **"`closeMatch` is A's replacement for shared membership"** — narrowed to a graph-shape description. Which catalogs the endpoints sit in is read from `inScheme`, not from the edge.
- **"The 12-08 export failed its own design / roughly seven traditions"** — corrected in place in [[2026-12-09 Output, Naming and Catalog Partitioning Session]]: one perspective, eleven traditions.
- **One-to-one membership accounting** — was attached to `closeMatch`; it is an `exactMatch` argument (author's correction).

## Open questions

- **Council agent's class:** `dul:CollectiveAgent`, a new instrument class, or an `Action` whose agent is the council? Also whether a roster of persona-roles may be typed as an agent at all, or must be labelled an instrument fiction (S53 open).
- **The lens's identity:** does the `PerspectiveType` get its own individual, or is the catalog its handle? Blocks S54's `iri` member and the exporter's perspective field.
- **P12's wording:** "a cross-tradition council run emits N per-perspective catalogs" contradicts S53/S55 — such a council is one perspective and emits one catalog. Needs a one-line correction row; left for explicit author approval because it changes a settled row's substance.
- **Sixteenth property:** `schemas/15-property-spec.json` has `skos:related` but no `closeMatch` and no `exactMatch`. Permitting in-scheme `closeMatch` requires spec, exporter and SHACL changes.
- **Exporter enforcement:** switching the S27 drop to refuse-and-report is a code change, not yet made.
- **Stage-05 amendment contract:** what the exporter may emit under the amended A and S54's fields (no generated `skos:inScheme`, no `PerspectiveType` minted at stage 05) is unwritten.
- **The distinction the vault has never addressed:** are two "essentially substitutable" categories one category with two groundings (A's one-home reading) or two categories that retrieve alike (`closeMatch`'s reading)? Item 5 of the clause audit ended here.

## Original wording

> "i think it is fundamentally incorrect to claim a Perspective can apply anything. it is a lens held by or used by an agent. I think it is exactly the 'lens' that made a particular HarmCategory visible."
- **Attribution:** Author

> "RemedialObligation is not an Act or an Action in my opinion. it may be an obligation (a requirement or constraint) on an Actor (individual or collective) who may or may not act in accordance with this obligation. example: It may be a requirement only from a Moral Perspective"
- **Attribution:** Author

> "i think in the sense we are using it thinking of a Council as a 'set' is problematic and sets up a semantic collision"

> "a given run might version a perspectivel... each time we run the skill/pipeline it is possible to convene/seat different tradition holding council members. in this case it could still be a ClassicalPhilosophy council holding a legitimate but different ClassicalPhilosophyPerspectiveType."
- **Attribution:** Author

> "if a category makes it in, we could have as many skos:closeMatch as needed."
- **Attribution:** Author

> "i think the ban itself may have either been an ill formed requirement or simply misguided. or too strong. i want to better understand what it was intended to protect... then we can decide whether to lift it entirely or reword it more precisely to do its job surgically"
- **Attribution:** Author

> "i can easily see a problem with asserting both skos:broader and skos:closeMatch or the other case skos:broader and skos:related because in the first, hierarchally they are quite different. close implies closeness. in the second case the problem is that broader is inherently a relationship and that would conflate or overload the sense of skos:related"
- **Attribution:** Author

> "please undo any change you just wrote. i want to discuss this without making any changes until i explicitly confirm i am satisfied and ready."
- **Attribution:** Author — governing instruction for the second half of the session; every later change waited for "this sounds good".

## External references

| Reference | Used for | Status |
|---|---|---|
| [SKOS Reference](https://www.w3.org/TR/skos-reference/) §10.1 | `closeMatch` definition: "sufficiently similar that they can be used interchangeably in some information retrieval applications" | Read directly 2026-12-10 |
| §10.6.1 | "By convention, the SKOS mapping properties are only used to link concepts in different concept schemes" — convention, not condition | Read directly 2026-12-10 |
| §10.6.3, Example 65 | `closeMatch` is not transitive; a chain does not entail the end-to-end link | Read directly 2026-12-10 |
| §10.4, S46 | The only mapping-property condition: `exactMatch` disjoint with `broadMatch`, `relatedMatch` | Read directly 2026-12-10 |
| Conditions S22, S27, S41, S43, S44, S45 | `broader ⊑ broaderTransitive`; `related` disjoint with `broaderTransitive`; `broadMatch ⊑ broader`; `narrowMatch` inverse of `broadMatch`; `closeMatch` symmetric; `exactMatch` symmetric and transitive | Read directly 2026-12-10 |

## Artifacts touched

- **Created:** this note; [[Handoff - Mapping Edges and Catalog Conformance]].
- **Edited:** [[Decisions_Log]] (two 2026-12-10 rows; the restored 2026-12-07 adopt-A row; P12 row status); [[v0.03.01 — Feature Roadmap and Change Ledger]] (S43–S55 added earlier in the session); [[Design Note - Remedy as Perspectival Classification (proposal)]] (§1–§8, open questions 1–11, question 3 reworded); [[Design Note - Generative Council Instrument - Persona Instantiation Conversational Dynamics and Modularization]] (§3.1 three layers, versions, D19); [[Handoff - Hub and Spoke Tradition Vocabulary]] (A + amended clause; A row struck from pending); [[Handoff - Catalog Partitioning and Run Outputs]] (blocking line, amended A, corrected 12-08 diagnosis, waiting-on-author line); [[2026-12-09 Output, Naming and Catalog Partitioning Session]] (dated correction sub-bullet); [[2026-12-07 Hub and Spoke Vocabulary Layer Session]] (restore + amendment note).
- **Not edited:** no TTL regenerated; `ho-def.ttl` unchanged (4 classes, 34 properties); `15-property-spec.json` unchanged (still 15 predicates); `export-ttl.ps1` unchanged (still drops S27 silently); no category IRI minted or changed; no SHACL written. HD30 unchanged.

## Follow-ups

- [ ] Correct the P12 row's "N per-perspective catalogs" sentence (needs explicit approval — changes a settled row).
- [ ] Decide the council agent's class and the lens's identity (the two author calls).
- [ ] Write the stage-05 amendment contract against S54 and the amended A.
- [ ] Add `skos:closeMatch` to the property spec (and decide whether `exactMatch` is ever reachable).
- [ ] Switch the exporter's S27 drop to refuse-and-report with a report line.
- [ ] Add `ledger.perspective` to the stage-01 schema and module 01.
- [ ] Decide whether the two 2026-12-10 decisions get ledger (`S56`/`S57`) rows as well as `Decisions_Log` rows.

## Closing checklist

A session = one Copilot chat, from its first message to this checklist. Pauses don't end it.
- [x] Harvest new ideas (incremental, from `harvested_through`)
- [x] Update `harvested_through`
- [x] Add anything after the last update to this note
- [x] Rewrite the workstream's Handoff note (forward-facing, short)
- [x] Set `status: archived`; later set `continued_in`
- [ ] Rename the chat in Copilot history: "[CLOSED] perspectival vocabulary and mapping edge semantics → see session note"
- [ ] Start a new chat with the Handoff note attached. Don't reopen this one; read its transcript selectively if needed.

## Related

- [[Handoff - Mapping Edges and Catalog Conformance]] — the forward-facing note for this workstream.
- [[Handoff - Catalog Partitioning and Run Outputs]] — the sibling workstream (run outputs, IRIs, namespaces).
- [[Handoff - Hub and Spoke Tradition Vocabulary]] — where A was adopted.
- [[2026-12-07 Hub and Spoke Vocabulary Layer Session]] · [[2026-12-09 Output, Naming and Catalog Partitioning Session]]
- [[Design Note - Remedy as Perspectival Classification (proposal)]] · [[Design Note - Generative Council Instrument - Persona Instantiation Conversational Dynamics and Modularization]]
- [[Harm Ontology v0.03.01 Draft Model]] · [[ho-def.ttl]] · [[v0.03.01 — Feature Roadmap and Change Ledger]]
