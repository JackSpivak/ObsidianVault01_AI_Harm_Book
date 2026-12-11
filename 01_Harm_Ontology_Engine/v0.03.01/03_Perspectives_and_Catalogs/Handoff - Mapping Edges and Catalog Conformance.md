---
type: session
status: developing
tags: [handoff, ontology/harm, ontology/vocabulary, ontology/skos, ontology/pipeline]
aliases: [Mapping Edge Handoff, Conformance Handoff]
created: 2026-12-10 16:40
updated: 2026-12-10 16:40
workstream: Harm Ontology / v0.03.01 / mapping edges, catalog conformance and export legality
latest_session: "[[2026-12-10 Perspectival Vocabulary and Mapping Edge Semantics Session]]"
parent_handoff: "[[Handoff - Harm Ontology]]"
previous_handoff: "[[Handoff - Catalog Partitioning and Run Outputs]]"
---

# Handoff — Mapping Edges and Catalog Conformance

*Rolling, forward-facing note. Overwrite it at each session close; history lives in the session notes and in git. Attach this note to start a new chat.*

**The question this workstream has to answer:** which relations may be asserted between harm concepts — inside one catalog and across catalogs — and what must happen when the ledger asks for a combination the graph cannot legally hold?

## Status

- **Settled 2026-12-10 and logged.** A's fourth clause was replaced after an audit found it had no recorded rationale and was aimed at the wrong property. The replacement has four parts: **home** (exactly one `skos:inScheme` per category; no mapping edge may be the only statement of where a category belongs), **identity** (`skos:exactMatch` never asserted inside one catalog), **similarity** (`skos:closeMatch` permitted inside or across; symmetric, non-transitive, forms no class), **hierarchy** (no *asserted* `skos:broader` crosses; `broadMatch`/`narrowMatch` elsewhere, accepting the entailed `broader`).
- **Settled 2026-12-10 and logged: pair discipline.** One relation per ordered pair. `broader`+`related` is inconsistent (S27 via S22) and must be **refused and reported**, not silently dropped. `broader`+`closeMatch` on one pair is barred (use `broadMatch`). At most one mapping grade per pair. `related`+`closeMatch` is redundant but allowed.
- **A is now properly logged.** The 2026-12-07 adopt-A row was restored to [[Decisions_Log]] on 2026-12-10, dated as adopted, with the amendment noted. Nothing else in this workstream survived on an unlogged premise.
- **Nothing is unblocked by these decisions.** HD30 still bars every mapping grade — a grade is a judgement about definitions and the 31 definitions are not vetted. These settle the rule, not the schedule.
- **The exporter now maps the grades the rule allows, but not the refusal.** `scripts/export-ttl.ps1` reads `schemas/concept-property-spec.json` and maps `skos:broader`, `skos:narrower`, `skos:related` and `skos:closeMatch` from a ledger field. The old `15-property-spec.json` was retired 2026-12-11, which closed the missing-`closeMatch` gap; `skos:exactMatch` stays unmapped because the ledger has no `exact_match_ids`. The S27 pair is still **dropped and logged as a repair**, not refused.

## The SKOS facts this workstream runs on

Verified against the Reference on 2026-12-10; do not re-derive from memory.

| Fact | Consequence here |
|---|---|
| `closeMatch` has super-property `mappingRelation` only, and is `owl:SymmetricProperty` (§10.2, S44) | Claims substitutability, never identity; direction cannot be carried on the edge |
| `closeMatch` is **not** transitive (§10.6.3, Example 65) | A chain `A–B–C` entails nothing about `A–C`; no equivalence class, so no hidden second home |
| `exactMatch` is symmetric **and** transitive, and a sub-property of `closeMatch` (S45) | The only property that can collapse a branch; the in-scheme objection belongs to it alone |
| §10.6.1: mapping properties are cross-scheme **"by convention"** | In-scheme use is legal and meaningful, merely unexpected; there is no condition to violate |
| §10.4 has one condition bearing on mappings, S46: `exactMatch` disjoint with `broadMatch`/`relatedMatch` | No SKOS condition mentions schemes in relation to `closeMatch` |
| `related` is disjoint with `broaderTransitive` (S27); `broader ⊑ broaderTransitive` (S22) | `broader`+`related` on one pair is a contradiction, in either direction |
| `broadMatch ⊑ broader` (S41); `narrowMatch` is its inverse (S43) | Correct cross-catalog hierarchy **entails** `broader`; hence the rule must say *asserted* |
| No local DUL OWL file exists | Any DUL hierarchy claim stays flagged until checked (S41) |

## Where we are

- **The clause audit, in one line.** The old clause ("`closeMatch`/`exactMatch` never inside one") had no argument in the vault; its only recorded justification was a wrong diagnosis of the 12-08 artifact (which holds **one** perspective across **11** traditions, with `ho:tradition` orthogonal); and it disabled `close_match_ids` for every single-perspective catalog while `exact_match_ids` does not exist to be guarded.
- **The catalogue shape is unchanged.** One home catalog per perspective; no scheme holds two perspectives; per-catalog `skos:hasTopConcept`; "all harms" is a union query. The amendment touched only which edges may be written.
- **The 12-08 artifact is a prototype, not a non-conforming catalog.** Its real defects are run-local `CP-` ids in published form (P13 wants `<CODE>-<NNNN>`), a scheme named after the run, and no perspective field in the ledger (S54). It also demonstrates the rules: 4 `broader` pairs, 5 `closeMatch` pairs, no pair in both, one `related` dropped for S27.
- **The perspective workstream is upstream of this one.** S53 (council = instantiated agent, three layers), S54 (stage 01 declares `ledger.perspective`), S55 (one lens, many seatings) are the apparatus this export depends on. Two of their questions are still the author's.

## Pending (proposed, not decided)

- **P12's wording error.** The logged row says "a cross-tradition council run emits N per-perspective catalogs". Under S53/S55 a council spanning eleven traditions is still one perspective and emits **one** catalog. Replacement sentence, awaiting explicit approval: *"a council spanning several traditions is still one perspective and emits one catalog; categories from different traditions within it are linked by `skos:closeMatch`."*
- **~~Sixteenth property~~ — closed 2026-12-11.** `skos:closeMatch` is an entry in `schemas/concept-property-spec.json` with the `close_match_ids` mapping already present in the ledger, and it is in the exporter's predicate map. Whether `exactMatch` is ever reachable remains a separate call: the ledger has no `exact_match_ids`, so for now it would be an unreachable predicate.
- **Refuse-and-report.** The exporter's S27 drop should become a refusal with a report line naming the pair and the condition. The 12-08 CP-08/CP-09 case is the test fixture.
- **Stage-05 amendment contract.** What the exporter may emit under the amended A and S54: no generated `skos:inScheme` (HD30), no `PerspectiveType` minted at stage 05, `skos:inScheme` taken from the perspective declaration, `closeMatch` emitted only when a definition-level grade has been made.
- **The unresolved distinction.** Are two "essentially substitutable" categories *one category with two groundings* (A's one-home reading) or *two categories that retrieve alike* (`closeMatch`'s reading)? Nothing in the vault has ever addressed it, and it decides whether a later seating adds categories or adds groundings.

## Next steps

1. **Get the two author calls.** (a) The council-agent's class: `dul:CollectiveAgent`, a new instrument class, or an `Action` whose agent is the council. (b) The lens's identity: its own individual, or the catalog as its handle. Both block S54's `iri` member.
2. **Correct P12** — one row, after approval.
3. **Write the stage-05 contract** against S54's four fields and the amended A, with acceptance tests: a ledger with an S27 pair must fail the export; a ledger with an in-scheme `closeMatch` must succeed; a category without exactly one `inScheme` must fail.
4. **Then, and only then,** amend the property spec and exporter (step 3 defines the behaviour the code must implement).
5. **Leave HD30 alone.** No mapping grade may be written until the definitions are vetted, whatever the rule now permits.

## Do not re-litigate

- **In-scheme `closeMatch` is permitted.** It is not a conformance question; §10.6.1 is a convention and there is no condition.
- **"The ban duplicates a derivable fact" is not the argument.** The 2026-11-28 rule is about two *stored copies* drifting (`usesHarmCategory` vs hand-written `skos:inScheme`), not about predicate choice. The real argument is that the ban buys nothing and removes a claim.
- **`closeMatch` is not A's replacement for shared membership** as a semantic claim. Which catalogs the endpoints sit in is read from `inScheme`.
- **Siblings with one mechanism do not contradict `ho:harmMechanism`.** That property carries a purpose clause ("separates sibling categories that share an effect but not a mechanism"); purpose mismatch is not inconsistency.
- **`broader`+`closeMatch` is legal SKOS and barred by this project, deliberately.** Do not "fix" it by citing SKOS in either direction.
- **The independence rule was considered and rejected** as unenforceable. Do not reintroduce it as a gate; if a reason note is wanted, it is a later, separate decision.

## Boundaries

- This note owns **which edges may be asserted** and **what the exporter does about illegal ones**. It does not own: namespace/IRI form and run artifacts ([[Handoff - Catalog Partitioning and Run Outputs]]); council roster and deliberation ([[Handoff - Deliberation Stage]]); the remedy vocabulary's own open items ([[Design Note - Remedy as Perspectival Classification (proposal)]]); hub/neutral-account questions ([[Handoff - Hub and Spoke Tradition Vocabulary]]).
- **HD30 is the gate, not this note.** Nothing here authorises a write to a definition, a `usesHarmCategory` link, a generated `skos:inScheme` or a mapping grade.
