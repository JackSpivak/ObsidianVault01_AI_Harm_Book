---
canonical_id: ho-index-v0-03-01
type: index
iteration: "0.03.01"
status: current
design_folder: "Design Ideas 0.03.01"
aliases: [Harm Ontology v0.03.1 Master Index, Harm Ontology v0.03.01 Master Index]
---

# Harm Ontology v0.03.01: Bookmark Index

The iteration index for v0.03.01 work. Every v0.03.01 note is listed here. The `Harm Ontology` folder's own index (`_Harm Ontology Bookmark Index`) is the **topic index**: it owns the `HO-*` numbering across all releases. This index scopes v0.03.01 only.

Status key: **Settled** = logged in the decisions log · **Proposed** = drafted, awaiting author confirmation · **Scratch** = working file, not part of the design.

## 1. Design foundations
- [[Harm Ontology v0.03.01 Design Guide - Vision, Principles, Commitments, Rationale|Design Guide: vision, principles, commitments, rationale]] · Proposed
  - Core premise: harm is an assessment, never an intrinsic property. Three layers: neutral backbone, judging layer, discipline modules.

## 2. Design notes and decisions
- [[Harm Ontology v0.03.01 Design Notes - Harmfulness, Imagined Harm and Causal Chains|Design notes: harmfulness, imagined harm and causal chains]] · Proposed
  - Temporal split (AssessedHarm past or present, AssessedImaginedHarm future); harmfulness as assessment; causal chains as occurrent structures; modular TBox over a shared ABox.
- [[Harm Ontology v3.1 - Feature Roadmap and Change Ledger|Change ledger (features S1 to S41, K1 to K5, and others)]] · Proposed
  - Open items with status, blockers and source. Inherited from v3.1; new v0.03.01 items should be added here.
- [[Release Plan - v0.03.01|Release plan (view only, no-drift)]] A� View
  - Version-scope pointer to the canonical global ledger; not a second editable ledger.
- [[Design Note - Generative Council Instrument - Persona Instantiation Conversational Dynamics and Modularization|Design note: generative council instrument (persona, deliberation, modularization)]] · Proposed
  - P1–P9 (persona fidelity, anti-centroid, stochastic turns, uptake, stage separation, generativity, hierarchy, namespace and export, metadata fidelity draft) and decisions D1–D19. P1 is implemented (D17); its budgets now gate stage 01. D19 (§3.1) makes the council an **agent, not a set**: stage 01 assembles it and declares the lens it holds, stages 02–03 the method it follows; the draft model's `Council` becomes a specification (`dul:Collection` rejected).
- [[Design Note - Remedy as Perspectival Classification (proposal)|Design note: remedy as perspectival classification]] · Draft proposal
  - Remedy gets the harm treatment: `PerspectivalRemedyCategory` in per-perspective catalogs, a framing edge to `PerspectiveType`, `RemedialAssessment` → `RemedialDetermination`, and the remedy-harm recursion. `RemedialObligation` is a `Norm` on an actor, carried by an information artifact that declares or creates it — not an act; a `RemedialIntervention` is a `dul:Plan` (recipe), and a `RemedialAction` is a neutral `Factor` in a causal chain, not an effect. Opens ledger items S43–S52; `RemedyType` collision (S46) blocks the rest.
- [[Design Note - Hub and Spoke Mapping Edges - Sparse Authoring and LLM Alignment (open)|Design note: hub-and-spoke mapping edges, sparse authoring and LLM alignment]] · Draft
  - Author-supplied substance (verbatim §1). Two claims: map at the highest valid branch and override only on divergence; an LLM may propose `*Match` edges if guarded. Commentary flags the load-bearing gap (SKOS mapping properties are not inherited, so sparse authoring needs a declared closure rule or exporter-side materialisation), the `exactMatch` / one-home tension with Decisions 2026-12-07 and 2026-12-10, and the provenance/format cost of edge-level annotation. Open; none of it logged in [[Decisions_Log]].
- [[2026-12-09 Persona Fidelity and Roster Completeness Session|Session: persona fidelity and roster completeness]] · Settled (D17, D18; implementation record)

## 3. Core model: neutral backbone (Layer 1)
- [[Harm Categories Causal Chain Methodology Part 1|Causal chain methodology, part 1: the extended progression]] · Scratch (source of candidate roles, not schema)
- [[Harm Categories Causal Chain Methodology Part 2|Part 2: how standards name the chain]] · Scratch (contains errors; see corrections in the crosswalk work)
- [[Harm Categories Causal Chain Methodology Part 3|Part 3]] · Scratch
- [[Harm Categories Causal Chain Methodology Part 4 philosophy|Part 4: philosophy]] · Scratch

## 4. Judging layer (Layer 2)
- [[Harm Ontology v0.03.01 Draft Model|Proposed class tree with DUL alignment, definitions and descriptions]] · Proposed (IRI reference only; DUL links marked provisional where unchecked)
- Not yet filed as separate v0.03.01 notes. The consolidated candidate requirements (R1 to R23) and the candidate tree live in chat and need to be filed here once the wording is confirmed.

## 5. Discipline modules (Layer 3)
- Not yet started for v0.03.01. Earlier discipline work is in the parent `Harm Ontology` folder and will be linked here when reviewed.

## 6. Test cases
- [[Model Structure Test Note - Competency Questions and Coverage|Model structure test note: competency questions, case tests, coverage matrix]] · Proposed
- Scratch: Fire door case, dinner party case, dealer case, 2008 crisis extraction test (`Scratch - 2008 Crisis Extraction Test Sketch.md.bak`, a non-.md scratch file; not part of the note graph).

## 7. Schema, vocabulary and technical artifacts
- [[ho-def.ttl]] — model/schema layer (`ho:`): 4 classes and 34 property declarations, no individuals. Namespace IRI provisional (D16). New 2026-12-09: `ho:clashesWith`, `ho:dissentingMember`.
- [[Handoff - Catalog Partitioning and Run Outputs]] — open workstream: run artifacts, `run_id`, per-perspective namespace partition, category local names (P10–P13).
- [[Handoff - Mapping Edges and Catalog Conformance]] — open workstream: which relations may be asserted inside/across catalogs (A's amended clause 4), pair discipline, exporter legality and refuse-and-report.
- [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]] — authoritative three-layer split: `ho:` / `hosh:` / `hov:` / `hovoc:`.
- [[Handoff - Hub and Spoke Tradition Vocabulary]] — hub design; its `hov:namesProperty` / `hov:documentsProperty` are flagged as vocabulary-layer properties that belong in `ho:` (P8).

## Naming rules in use (proposed)
- **Assessment** is the act of judging; **Determination** is its output, versioned and persistent.
- **Harm** (realised) and **Harmfulness** (source-side) are always qualified as Assessed, Determination or Imagined where relevant.
- **Causal boundary** is the set of stop nodes of a chain, with reasons. **Temporal horizon** bounds the time an assessment considers. The two are not interchangeable.
