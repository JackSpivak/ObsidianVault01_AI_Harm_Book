---
epoch: 1797367890537
mode: agent
backendId: opencode
sessionId: "ses_d848d2d52ffePEdsN08wsD3H4I"
model: '{"baseModelId":"opencode/big-pickle","effort":null}'
tags:
  - copilot-conversation
topic: "Pipeline v5 top-down design"
usage: '{"usedTokens":39962,"contextWindow":200000,"updatedAt":1797371394083}'
---

**user**: Pipeline v5 top-down design continued
read handoff

start design discussion. don't execute anything until i say so
<!-- copilot-message {"notes":["01_Harm_Ontology_Engine/_Indexes_and_Ledgers/Handoff - Pipeline v5 Top-Down Proposal.md"]} -->
[Timestamp: 2026/12/15 13:51:30]

**ai**: I’ve read the handoff and the two draft design notes (no files changed, nothing executed):

- [[Handoff - Pipeline v5 Top-Down Proposal]]
- [[Design Note - Pipeline v5 - Top-Down Stage Table]] (`01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/`)
- [[Design Note - Pipeline v5 - Module Function Brief]] (same folder)

## Where the design stands

The settled base (not up for re-litigation unless you reopen it):
- Broader/narrower/top are all HarmCategories (`skos:Concept` in one scheme); “grouping” is the tradition-attested source claim. No level numbers.
- One `concept_proposals[]` array; no stored node type. Role is derived from `broader_ids`/`narrower_ids`.
- Admission is a recorded deliberation outcome, not a stage-02 side effect (02 proposes; 02b deliberates; 03 Phase 0 admits; then concepts exist). Stage 02 still writes no `concepts`.
- 02b stays in its slot; its target shifts to proposal batches/groupings (with `grounded_in_proposal_ids`, `target_proposal_ids`, `new_concept`, dissent `proposal_ids`, trajectory hash updated).
- Five-per-member is a cap, not a quota; shortfall is recorded (`proposal_shortfall`), no re-offer (Anti-Symmetry rule 2 still binds).
- Terminology rule is in force (no “class” for HarmCategory vocabulary; `editorialBroaderHarmCategory` rename already recorded).
- Settled second pass: untraced proposal’s *own* trace fails => rejected in place (`textual_provenance_fail`, keeping claimed `trace_attests`); a bad *tag* on an otherwise attested proposal rejects the edge, not the concept. Proposal-grade fields are fixed at 02; full spec obligations wait for 04. Admission lives in 03 Phase 0 (one creator for the admitted set; one-way boundary: admission never edits an admitted concept, realisation never creates one without `admitted_from_proposal_id`).

The proposed shape (stage table + module brief, awaiting your verdict):
- Flow: `01 roster → 02 proposals → 02b deliberation → 03 admission, then realisation ⇄ 03a critique → 03b verification → 04 metadata → 05 export`. No new stage count; 02 gains a pass, 03 gains a phase, 03b becomes verifier-only.
- 02: Pass A (isolated grouping proposals) → consolidation (`proposal_batches[]`, present-only) → Pass B (inventory in view: `raw_inventory[]` + leaf proposals tagged to grouping ids or explicit `untagged_reason`). G-P1 rejects malformed proposals in place; G-P2 replaces hint accounting.
- 02b: unit of deliberation is a grouping + candidates under it (capacity-driven). `admission_recommendations[]`, `trace_readings[]`, batch anchoring (`batch_id`, `target_proposal_ids[]`, `batch_outcome`).
- 03 Phase 0: node verdict + edge verdict separately (`admission[].edge_decisions[]`), writes `broader_ids` only from attested edges. G-A1/G-A2/G-A3 gate before realisation.
- 03b: verifies/normalises only; cycles/redundant edges are now live risks. Redundant edge is recorded but not exported (this specific mechanic is called out in the module brief as needing sign-off).
- 04/05: `verbOfInjury` conditioned on `trace_attests: instance` (grouping names no injury); exporter emits `skos:broader` only for edges attested by admission record; no new export predicates.

## Decisions on the table (your call)

1. **Accept / amend / reject the stage table (§5–§6) and the module function brief.** They’re meant to take the same verdict; a change to one is a change to the other. The brief also explicitly asks for sign-off on the 03b redundancy rule (record redundant attested chain-edge, don’t export it).
2. **Decision 1B (editorial broader HarmCategory).** Both notes recommend dropping it from the pipeline (top-down removes the need; its only run produced thin nodes; it carries the `authorFigure`/`verbOfInjury` contradiction). Fallback is fully specified (dormant G-H4, editorial node only at admission, exporter keeps `ho:nodeType`). The spec fix is separable: condition `verbOfInjury` on `trace_attests`, not on node type — which holds either way.
3. **Rule 4 placement.** Recommendation: move it out of “Core V5 Rules (apply to all stages)” into its own scoped section (the heading currently contradicts the rule). One-line structural edit, no table effect.
4. **P7 containment axis vocabulary.** Axis is now required per grouping and used to resolve overlap (`mechanism` / `locus` / `remedy` / `axis_unstated`; `axis_unstated` blocks admitting children until recorded). The vocabulary itself is still proposed, not settled.

## Pressure points worth discussing before acceptance

A few places where I see mechanical or boundary friction in the draft (questions, not fixes):

- **`proposal_shortfall.stop_condition = inter_council_saturation` vs. Pass A isolation.** Pass A is per-member isolated, but saturation can only be known after consolidation. So a member can’t honestly record that reason during Pass A; it would have to be detected at consolidation/Pass B. Do we want that value restricted to post-consolidation, or reworded?
- **G-A1 / unread-grouping forcing another round vs. turn cap.** §2 says an unread grouping fails G-A1 and “the remedy is another deliberation round, not a quieter record”. That’s the right integrity move, but is there a bound or an exhaustion outcome? (Otherwise a thin deliberation can deadlock.)
- **`batch_outcome` → admission decision mapping.** `batch_outcome` carries contained/excluded/retagged/merged ids; admission records `admitted/merged/rejected` + edge decisions. The mapping is mostly clear, but “retagged” is an action on a leaf’s placement, not a node verdict — worth making explicit so 03 Phase 0 can consume it mechanically without inventing semantics.
- **Export as safety check vs. G-A2.** G-A2 already requires an attested reading before an edge is admitted; 05’s “emit `skos:broader` only when attested” becomes a consistency/assertion check. That’s fine, but we should be clear it’s a guard, not a second decision point.
- **Redundancy normalisation (03b).** The brief’s rule (keep redundant edge in ledger, don’t export) is sensible, but it chooses which path is exported when two attested paths exist. Do you want a deterministic tie-breaker recorded (e.g. shortest path / earliest admitted edge), or is “recorded as redundant” sufficient?

## Suggested discussion order

If useful, we can go in this order (you steer): (1) confirm 1B drop/keep, because it ripples into G-H4/node_type/spec/export rows; (2) walk the stage table §5 row by row for accept/amend; (3) resolve the five pressure points; (4) settle Rule 4 placement and P7 axis vocabulary; (5) only then treat the table as accepted and talk implementation order (§9). 

Which of these do you want to take first, and do you want me to pressure-test any specific module (02/02b/03 Phase 0 are the densest)? I’ll stay in discussion mode until you say otherwise.
<!-- copilot-message {"tools":["read (read): 01_Harm_Ontology_Engine/_Indexes_and_Ledgers/Handoff - Pipeline v5 Top-Down Proposal.md","read (read): 01_Harm_Ontology_Engine/_Indexes_and_Ledgers/Design Note - Pipeline v5 - Top-Down Stage Table.md","read (read): 01_Harm_Ontology_Engine/_Indexes_and_Ledgers/Design Note - Pipeline v5 - Module Function Brief.md","glob (search)","read (read): 01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Design Note - Pipeline v5 - Top-Down Stage Table.md","read (read): 01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Design Note - Pipeline v5 - Module Function Brief.md"]} -->
[Timestamp: 2026/12/15 13:51:30]

**user**: i want new framing discussion of top down approach to iterative HarmCategory concept hierarchy development used in v5 pipeline

i am uploading a note that  includes some very important considerations for acceptability criteria for promoting proposed category claims.
i want to think together about entirely new conversation dynamics, harmcategory proposal and gating tests for admission of proposed categories to candidate inventory and tests to promote candidates to final

my initial thought (just a discussion idea so far not even a proposal) is
build on prior pipeline structure and new available replica in v5 by
0. keeping instantiate council module
0a replace module 02 enumeration with new content

1. round 1: each member of council (using language we have already developed v4) considers comprehensive search of member's tradition literature to discover and propose (claim) what they consider to be that most comprehensive list of top-level harmcategories That they believe will Be the top Concepts In a Hierarchical vocabulary of Harm categories.
2. these harm category proposals are recorded in an inventory along with as much provenance (author, tradition, perspective, archetype, literature citation, harmmechanism, harmsource, harmfuleffectlocus, etc
3. some appropriate set of tests are performed to assess their distinctness (and other criteria for inclusion on a candidate list
4. round 2: deliberation + offer  (attack, acknowledge, confirm, expand) one target claim and then offer their own comprehensive highest level claims - either adding skos:narrower to existing branch or adding sibling higher level node.
5 test new new nodes for subsumption claim (if it is to become legitimate child of a higher branch
6 iterate to continue to build hierarchy by finding highest possible siblings or adding children node and assessing after each iteration
<!-- copilot-message {"notes":["copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests.md"]} -->
[Timestamp: 2026/12/15 14:34:30]

**ai**: Read the attached note ([[Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests]]). No files changed.

## What the note gives us (usable test machinery)

The note supplies a concrete test stack we can build gating around (sourced to the pasted snippet, not yet logged in [[Decisions_Log]]):

- **Identity split (§1).** “Same harm” is ambiguous: *token* identity (same event) vs *type* identity (same kind of harm). The pipeline mostly needs type identity; token identity matters only if we ever represent co-occurring distinct harms from one event.
- **9-dimension type signature (§2).** Type identity is a sufficiency test over: (1) Object Class, (2) Mechanism Type, (3) Cause Type, (4) Violated Good, (5) Evaluative Lens, (6) Modal/Temporal Profile, (7) Agential/Consent Posture, (8) Baseline Type, (9) Emergent Scope. Divergence on any dimension => subtype, orthogonal cross-classification, or distinct taxon (not “same type”).
- **Subsumption, not equivalence (§3).** Category membership is $Harm_{candidate} \sqsubseteq Category_{existing}$: candidate must satisfy every constrained dimension of the target category and contradict none. Per dimension: specialize/pass, conflict/fail, open/inherit.
- **Placement tests (§4).** Beyond “does it fit?”: genus–differentia (lowest satisfying parent), spine-vs-attribute choice for cross-cutting harms (polyhierarchy pressure), lump-vs-split when 8/9 match but one conflicts, and a 4-step workflow (profile → filter by lens+violated good → constraint check → resolve granularity).
- **Open items (§5).** Spine choice, which dimensions are mandatory at which tier, evaluative lens as identity vs assessment layer, cause/perpetrator required-vs-abstracted, core-constraint rule for lump/split, risk-harm handling.

This is structural/semantic machinery. It does not replace the v5 settlement that a HarmCategory/grouping claim needs source traceability (a passage that states the grouping/attestation). The two have to compose: a proposal can be structurally well-formed and still untraced.

## Your rough sketch (0–6), mapped to that machinery

Reading your sketch as a discussion seed (not a proposal):

- **0/0a keep council instantiator, replace 02 enumeration.** Fits: 01 gives `tradition_boundary` (already a v5 settlement); 02 is the right place to change the generation object.
- **1. Round 1 — each member searches its tradition literature and proposes the most comprehensive list of top-level HarmCategories** (top concepts of a hierarchical vocabulary). This is the top-down move. Two tensions to surface: “most comprehensive list” presses against the cap/shortfall discipline (v5 settled: five is a cap, not a quota; shortfall recorded, no re-offer). And “top-level” is undefined until we pick a provisional spine/constraint profile (top by violated good? by evaluative lens? by emergent scope?).
- **2. Record proposals in inventory with provenance** (author, tradition, perspective, archetype, literature citation, harmmechanism, harmsource, harmfuleffectlocus, etc.). Good fit with v5 proposal-grade fields + trace. The named fields overlap but don’t identical-match the 9 dimensions (e.g. harmsource ~ cause type; harmfuleffectlocus ~ object class/locus; harmmechanism maps directly; violated good / evaluative lens / baseline / consent posture / modal profile are not named). That’s a design choice, not a bug.
- **3. Tests for distinctness / other criteria for candidate-list admission.** This is where the note plugs in directly: distinctness = not type-equivalent to an existing candidate (or else synonym/merge); admission = has minimum signature + trace + boundary. The 9-dimension signature gives the comparison surface.
- **4. Round 2 — deliberation + offer (attack, acknowledge, confirm, expand) one target claim, then offer own comprehensive highest-level claims** (add `skos:narrower` to existing branch or add sibling top node). This is a genuinely new dynamic: it mixes deliberation on a target with generation of next claims in the same turn. It also makes growth moves explicit (child vs sibling-top). Needs a record shape so “attack/acknowledge/confirm/expand” is auditable, not just chat.
- **5. Test new nodes for subsumption claim** if child of a higher branch. Direct match to note §3/§4: subsumption check on constrained dimensions + genus–differentia (lowest satisfying parent) + lump/split rule on conflict.
- **6. Iterate to build hierarchy** by finding highest possible siblings or adding children and assessing after each iteration. This gives an iterative growth loop. The open question is the stopping/coverage rule and what “assessing after each iteration” gates (candidate stays? promoted? split?).

## The design choices I think we need to make (to turn this into a v5 framing)

I’d separate the discussion into five objects/decisions. Each one can be settled independently.

### A. The proposal object (what a HarmCategory claim must carry)
Minimum for *candidate inventory* admission vs. for *promotion/final*. The note suggests a 9-dimension profile; v5 already requires trace/provenance/boundary. We need to decide:
- Which of the 9 dimensions are required at proposal time, which are “open/inherited” for top groupings, which wait for promotion?
- How your named fields map (harmmechanism, harmsource, harmfuleffectlocus, etc.) to the 9-dimension signature — are they aliases, a subset, or a parallel schema?
- Does a top-level grouping proposal need `trace_attests: grouping` (a passage that states the grouping) *and* a dimension profile, or can one substitute early?

### B. Candidate-inventory admission tests (gate into inventory)
A small, mechanical gate. Candidate possibilities (for discussion):
- **Trace gate** (v5 settled): resolvable grouping/attestation, inside `tradition_boundary`.
- **Signature minimum**: enough dimensions filled to be comparable (which ones?).
- **Distinctness / non-equivalence**: not type-identical to an existing candidate across the required dimensions (else merge/synonym). This uses §2’s sufficiency rule.
- **Boundary statement**: what the grouping does not cover (already in v5 draft).
- **Placement intent**: proposed as top sibling, or proposed as child under named candidate (declares the subsumption claim being made).

### C. Conversation dynamics (the new deliberation shape)
Your sketch proposes: pick one target claim → attack/acknowledge/confirm/expand → offer own claim (sibling top or narrower child). That’s different from 02b batch-anchored turns. Things to decide:
- Is the unit one target claim per turn, or one grouping + its children (current 02b)?
- What does each move mean as a record? (e.g. `attack` = dimension-conflict or trace-fail; `acknowledge` = constrained-match; `confirm` = subsumption passes / trace attested; `expand` = propose narrower child or split).
- Can a member both deliberate and generate in the same turn (your sketch says yes) — and if so, how do we keep generation auditable (the old v4/v5 “no concepts/edges in deliberation” boundary was there for a reason)?
- How do we preserve anti-centroid / anti-symmetry / no-repeat friction with these new move types?

### D. Subsumption / promotion tests (candidate → final/promoted)
This is where note §3–§4 becomes the gate:
- **Subsumption test** (for child placement): every constrained dimension of parent satisfied or specialized; no constrained dimension conflicts. Record per-dimension outcome (specialize / conflict / open).
- **Genus–differentia**: placed under lowest satisfying parent, not just any satisfying ancestor.
- **Lump/split rule**: on conflict, widen parent only if accidental over-restriction; otherwise sibling/split. Needs a “core constraint” criterion (note open item 5).
- **Spine check**: if cross-cutting, which dimension is the tree spine and which are properties (note §4.2, open item 2).
- **Trace/promotion gate**: still needs G-A2-like attested grouping reading for a `skos:broader` edge? (I’d say yes, but worth stating.)
- **Critique**: does 03a-style fault-finding still run on promoted HarmCategories?

### E. Iteration / growth rule
- When does the council add a **top sibling** vs. a **narrower child**?
- What triggers another round (unread/unresolved target, new child proposed, split required, coverage shortfall)?
- Stopping condition: saturation? no unresolved proposals? depth/cap? (v5 dropped 10% marginal discovery because the sweep was removed; iteration reintroduces a stopping question.)
- What is “final”? (e.g. admitted + metadata complete + critique-closed + exportable — or a distinct promoted status?)

## A concrete tension to resolve early

The biggest fork I see: your sketch makes round 4 do *both* deliberation and generation (“attack/confirm… then offer their own…”). The v5 settlement deliberately separated proposal (02), deliberation (02b), and admission/creation (03 Phase 0). If we merge them, we gain conversational momentum but we lose the clean “02 writes no concepts / admission writes no edits” boundary and make replay/gating harder. If we keep them separate, we need to define how the new move types map onto the existing stage boundaries.

I don’t have a recommendation yet — it depends on which property you value more: live iterative growth in one conversational loop, or auditable stage-gated records.

## Where to start?

My suggestion for the next step (discussion only): pick **one** of these and we pin it down before touching the others.

1. **Define the HarmCategory proposal signature** (A) — map your field list to the note’s 9 dimensions and decide required-vs-open by tier. This will make the tests concrete.
2. **Define candidate-admission vs promotion gates** (B/D) — decide what gets into inventory and what “final” means.
3. **Define the conversation dynamic** (C/E) — the round structure, move types, and how generation+deliberation coexist with record boundaries.

Which one do you want to think through first? Or if you’d rather, I can take your 0–6 sketch and rewrite it as a neutral “option frame” (keeping your steps, making the implied record/gate points explicit) so we have a single object to mark up.
<!-- copilot-message {"tools":["read (read): copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests.md"]} -->
[Timestamp: 2026/12/15 14:34:30]

**user**: lets come back toi where to start in a minute.
first another open question for me.

Module 4 (i think) is a metadata populator that provides values for rich text narrative regarding collection of skos: dcterms: and hovoc properties that describe each HarmCategory in detail.  I am thinking that it makes sense (and avoids later drift and rework) to extract the necessary values for those rich text fields and store them by category in the inventory.  this is overhead for items that might never be promoted from proposed to accepted/landed.  However i am concerned that if we don't handle the extraction at this stage there may be "ungrounded" search space later if we want the metadata populator to Provide values, and those values have not yet been established.. Somehow it would have to go looking for them and. And reconcile them against whatever is in the inventory which Might be a lossy or drifting process. What do you think?
<!-- copilot-message {"notes":["copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests.md"]} -->
[Timestamp: 2026/12/15 14:41:07]

**ai**: Yes — this is a real risk, and the v5 draft already contains a partial answer, but not a full one.

## The tension (as v5 currently frames it)

The stage table settles a split:
- **02 proposal** carries what is needed to *judge* the claim (trace, quote, boundary, harm_mechanism/domain for leaves, etc.), and explicitly excludes “`skos:definition` in final form, `skos:altLabel`, examples, `dcterms:bibliographicCitation`, usage notes, tradition history, and any `prov:wasDerivedFrom` IRI.”
- **04 metadata populator** is the only stage judged against `concept-property-spec.json`; it composes the full record. The draft already carries two evidence-to-metadata bridges: `boundary_statement` becomes `skos:scopeNote`, and `gloss` seeds `skos:definition` (rewritten to budget, not copied as final).

The reason for the split is good: if 02 writes full records, rejected proposals become expensive and 04 has nothing real to gate. But your concern points at the gap in that split: **“don’t compose final narrative early” is different from “don’t capture the evidence early.”**

## My view

I think you’re right to capture the *necessary values* early, but they should be stored as **grounded evidence slots** (structured captures), not as 04’s finished rich-text fields.

That gives you the thing you want:
- 04 has a grounded input bundle per HarmCategory; it **renders/composes** rather than **goes looking**.
- No ungrounded search space later, no reconciliation against a possibly lossy/drifting inventory memory.
- The evidence is captured at the moment it is closest to the source (proposal/deliberation), which is when traceability is strongest.

And it avoids the thing the current split is protecting:
- 04 still owns narrative form, word budgets, cardinality, and spec conformance (`metadata_complete` means the spec is satisfied).
- A rejected candidate still carries a cheap structured claim, not polished SKOS/dcterms prose.
- We don’t turn 02 into a metadata stage.

So the rule I’d propose for discussion:

> **Capture evidence at proposal/admission time; compose metadata at 04.**  
> A proposal/candidate record must hold the source-linked values 04 will need, but 04 remains the only writer of spec-compliant narrative fields.

## What that would mean concretely

For each candidate HarmCategory, the inventory would carry an “evidence bundle” (names tentative) alongside the judgment fields:

- **Identity/provenance evidence**: source member/tradition/perspective/archetype, `source_text`, `quote_record` / grouping statement, author/figure where attested, `tradition_boundary` basis.
- **Signature evidence** (from the note + your list): harm mechanism, harm source/cause type, harmful-effect locus/object class, violated good, evaluative lens, modal/temporal profile, agential/consent posture, baseline type, emergent scope — with “open / not attested / not applicable” allowed where the tier genuinely doesn’t constrain it.
- **Placement evidence**: boundary statement, containment axis, proposed parent/child relation claim, why-this-not-that note (lowest satisfying parent / lump-split rationale when relevant).
- **Promotion evidence**: trace reading id, subsumption check outcome per constrained dimension, dissent/objection refs.

Then 04’s job becomes deterministic in input, not in wording:
- `skos:definition` ← composed from gloss + signature evidence (within budget)
- `skos:scopeNote` ← boundary statement (+ placement caveat if needed)
- `dcterms:bibliographicCitation` / `prov:wasDerivedFrom` ← from captured source/quote/proposal ids
- `ho:verbOfInjury` / `ho:authorFigure` etc. ← from captured attestation/signature fields (with the `trace_attests` condition)

## The overhead tradeoff

Your overhead concern is real, but it can be bounded:
- Make the evidence bundle **minimal-but-sufficient** (required slots, small values, citations/ids over prose).
- Allow explicit nulls like `not_attested` / `open` rather than invented content.
- Don’t require polished altLabels/examples/usage notes until promotion (or until 04).
- Optionally mark fields as `needed_for_judgment` vs `needed_for_metadata` so we can see what’s truly extra.

The cost of *not* capturing is worse in the direction you named: 04 would reconstruct from memory/search, which is exactly where ungrounded prose, citation drift, and “looks plausible” values creep in. That’s the same failure mode v5 has been trying to eliminate with trace gates.

## One small design caution

The only thing I’d avoid is making every 9-dimension field mandatory for every top-level grouping at proposal time. Top groupings will often be intentionally “open” on some dimensions (the note’s own §3/§4 point). So the capture rule should be: **required where constrained or attested; explicit `open` where the grouping inherits generality; never invented to fill a slot.**

If this fits your thinking, the next concrete step (when you’re ready) is to draft a “proposal evidence bundle” field list and mark each field as: *required at candidate admission*, *required before promotion*, or *04-composed only*. That would connect cleanly to where you said we should start next. Which of those three timing tiers do you want to define first?
[Timestamp: 2026/12/15 14:41:07]

**user**: i think you speak of "capturing" As though it is one thing. I'm not convinced that it is. I think we have two very distinct things that we need to capture. One is evidence that is judgable for. Whether or not a given harm category belongs in the inventory, and if it does, what level does it belong at?. I think a second thing. That's distinct that we need to capture is. Some notion of what? The. Rich narrative material should be for a particular harm category.. You point out that It might not be best to capture that narrative at this point, but rather some evidence of it. What is that evidence? Is it simply a citation? Record.?  Am I correct in understanding that there are two quite different things we are speaking about when we talk about capturing?
<!-- copilot-message {"notes":["copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests.md"]} -->
[Timestamp: 2026/12/15 14:49:13]

**ai**: You’re right — they’re distinct. I collapsed them under “capture,” and that blurs a real boundary.

## Two different things

### 1. Placement-judgment evidence
**Question it answers:** Does this proposed HarmCategory belong in the inventory at all, and if so where does it belong (top sibling, child of X, merge with Y)? 

**Consumers:** 02b deliberation, admission (03 Phase 0), 03b verification, subsumption/placement checks.

**What it contains (comparative/decisive):**
- The claim being made: grouping or leaf HarmCategory; proposed placement (`top` / narrower under candidate X).
- Source trace that makes it *judgable* as attested (grouping statement or instance attestation, quote record, source locator, `tradition_boundary` fit).
- Boundary/containment: what it covers / does not cover; containment axis.
- The structural signature needed for comparison: the dimensions that distinguish it (e.g. harm mechanism, harm source/cause type, harmful-effect locus/object class, violated good, evaluative lens, modal/temporal profile, consent posture, baseline, emergent scope — whichever are constrained for this claim).
- Distinctness/subsumption basis: why not equivalent to an existing candidate; if child, which parent constraints it satisfies/conflicts with.

**“Enough” means:** another member can judge admit/reject/merge/retag/place without guessing.

### 2. Narrative-grounding material
**Question it answers:** What grounded material should 04 draw on when it composes the rich `skos:`/`dcterms:`/hovoc narrative for this HarmCategory?

**Consumers:** 04 metadata populator (and later human review/export audit).

**What it contains (compositional/source material):**
- Citation/locator bundle (work, section, page/anchor; stable ids where possible).
- The relevant verbatim passage(s) / key terms in the tradition’s own wording (not just “see source”).
- The proposer’s gloss/paraphrase of what the source is saying (seed, not final definition).
- Scope/boundary notes, including what must not be claimed.
- Attested labels/aliases/term variants, if present.
- Any provenance facts 04 must render (author/figure, tradition, perspective/archetype) as attested facts, not inferred prose.
- Notes on narrative obligations: e.g. “this is a grouping, no verbOfInjury”; “risk/probabilistic profile”; “cross-cutting property, not spine”.

**“Enough” means:** 04 can compose spec-compliant narrative by *rendering captured material*, not by searching the tradition again and deciding what it probably meant.

## Why they’re not the same

| | Placement-judgment evidence | Narrative-grounding material |
|---|---|---|
| Main question | Belongs? Where? Distinct? | What should the finished description say, grounded in what? |
| Used by | deliberation/admission/placement gates | metadata composition (04) |
| Shape | comparative, structured, gate-readable | source-rich, compositional, renderable |
| Failure mode if missing | bad admission/placement (wrong tree) | ungrounded/drifting prose (wrong record) |
| Can be minimal for rejected items? | Yes — must exist to judge | Can be thinner, but the anchors must already be there if captured at proposal time |

They overlap (source, quote, boundary, provenance), but their sufficiency tests differ: a citation plus a dimension-signature may be enough to judge placement, while the same citation may be too thin for 04 to write a good scope note/definition without going back to the text.

## Direct answer to your question

No — it’s not simply a citation record.

A **citation record** is the anchor for both. But:
- for **placement judgment**, citation alone is insufficient; you also need the structural claim (signature/boundary/placement claim) that the citation is supposed to support.
- for **narrative grounding**, citation alone is also insufficient; you need the specific passage/terms/gloss/scope/provenance facts that the narrative will be composed from. Otherwise 04 has a pointer but still has to “go looking,” which is the drift you’re worried about.

So I’d name three layers, not one:

1. **Citation/trace anchor** (shared) — where it comes from.
2. **Judgment evidence** — why it belongs here.
3. **Narrative grounding material** — what 04 can faithfully say from it.

Layer 1 is necessary for both; layers 2 and 3 are distinct. The design question then becomes: which parts of layer 3 must be captured at proposal time (because they’re only visible at the source), and which can safely be composed later by 04 from layers 1–2? Where do you want to draw that line?
[Timestamp: 2026/12/15 14:49:13]