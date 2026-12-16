---
epoch: 1797367890537
mode: agent
backendId: opencode
sessionId: "ses_d848d2d52ffePEdsN08wsD3H4I"
model: '{"baseModelId":"opencode/big-pickle","effort":null}'
tags:
  - copilot-conversation
topic: "Pipeline v5 top-down design"
usage: '{"usedTokens":24241,"contextWindow":200000,"updatedAt":1797381300643}'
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

**user**: i am not sure where to draw that line.  It seems to me that there is only up-side to gathering (and essentially finalizing) narrative data immediately because they are only visible at the source.  So composing them later by V 04, sorry not V04 by module 04 from layers one and two seems to invite drift and. Ungrounded prose. Basically the wrong record or content.
<!-- copilot-message {"notes":["copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests.md"]} -->
[Timestamp: 2026/12/15 14:55:11]

**ai**: I think the instinct is right, but “finalize narrative data” hides an important split. The upside is real only for material that is *source-visible*. The risk comes when we also finalize material that is *placement-dependent*.

## Three cases

### 1. Source-visible narrative material — capture immediately, and treat as frozen
This is the part I agree should be finalized at extraction time (or as close to it as possible), because only the proposing member has the source in view.

Examples:
- verbatim passage(s) / grouping statement (quote record)
- full citation locator (work, section, page/anchor)
- tradition’s own terms/labels for the HarmCategory
- attested facts stated by the source (author/figure, mechanism, locus, who is harmed, what is violated, modality/risk, etc.)
- the proposer’s own gloss in their words
- boundary statement (what it does not cover)
- “must say / must not say” notes when the source is easy to misread

This should be stored in the inventory record and treated as **evidence of record**. Later stages may reference it, but shouldn’t quietly rewrite it. This directly prevents the drift you’re worried about.

### 2. Placement-dependent narrative — do not finalize until placement is stable
Some narrative content depends on where the HarmCategory lands:

- a definition that says “a form of…” / “a narrower kind of…” (depends on parent)
- scope notes that distinguish it from a sibling (depends on which siblings survive)
- merge notes / “equivalent to / distinct from” wording (depends on admission outcomes)
- any text that presupposes top vs narrower status

If we finalize this at proposal time, we risk the opposite wrong record: **well-grounded prose attached to the wrong placement**. Top-down iteration makes this likely (retag, merge, split, promote-to-top, demote-to-child).

### 3. Spec-compliant metadata fields — compose late, but constrain tightly
These are the finished `skos:` / `dcterms:` / hovoc fields (`skos:definition` within budget, `skos:scopeNote`, citation fields, `prov:wasDerivedFrom`, etc.).

I wouldn’t “finalize” these at proposal time. I’d make module 04 a **constrained renderer**, not a researcher:

- 04 may compose only from the frozen source-visible material (case 1) + the admitted placement/edge decisions (case 2).
- 04 may not add new claims, new citations, or new mechanism/violated-good facts that aren’t already in the captured record.
- If required narrative material is missing, 04 fails/gaps the field rather than inventing it.

That gives you the upside you want (no “go looking,” no ungrounded prose) without making 02/03 responsible for final spec formatting before the concept is stable.

## So the line I’d draw

- **Finalize now:** source-visible evidence/material (layer 1 + the source-grounded part of layer 3). Immutable except for correcting an obvious transcription error.
- **Derive later:** placement-sensitive wording and spec-shaped fields (module 04), but mechanically constrained to finalized material.
- **Never do:** let 04 search/reconstruct narrative meaning from outside the captured record.

The key question back to you: when you say “narrative data,” do you mean (a) the source passages/terms/facts/gloss that 04 should render from, or (b) the actual finished `skos:definition`/`scopeNote` text? 

If (a), I’m fully with you — capture/freeze it immediately. If (b), I’d only finalize after admission/placement is settled, with 04 limited to constrained rendering. Which of those did you have in mind?
[Timestamp: 2026/12/15 14:55:11]

**user**: good point.  but placement independant narrative - explanation, bibliographicCitation, traditionHistoryNote, tradition, archetype, perspective etc. should and could be inventoried and finalized early so that Module04 simply uses it to populate triples.  do you agree?
<!-- copilot-message {"notes":["copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests.md"]} -->
[Timestamp: 2026/12/15 14:58:25]

**ai**: I agree, with one guardrail.

## Agreement

For fields whose truth does not depend on where the HarmCategory ends up in the tree, early capture + early finalization is better than late composition. It avoids the exact drift you’re pointing at, and it makes module 04 mostly a **populator/validator** (map fields to triples, check spec/cardinality/format) instead of a prose author.

The fields you named mostly fit:

- `bibliographicCitation` — source fact; finalize early.
- `tradition` — source/roster fact; finalize early.
- `archetype`, `perspective` — proposal/context facts (as long as they’re the proposing tradition’s attested framing, not an inferred label); finalize early.
- `traditionHistoryNote` — usually source-grounded and placement-independent; finalize early if it states how the tradition frames the category.
- `explanation` — often can be finalized early *if* it explains the category on its own terms, grounded in the source.

## The guardrail (placement-independence test)

A field is safe to finalize early only if it stays true under these changes: retagged to a different parent, promoted to top, moved as a sibling, or merged with an equivalent proposal.

So the rule would be:

> Finalize early when the field is **source-grounded and placement-independent**.  
> Defer (or store as constrained seed) when the field embeds a **placement claim**.

Examples of placement claims that can sneak in:
- “a narrower kind of X…” / “under Y…”
- “unlike sibling Z…” (sibling set may change)
- “this top-level category…” (may not remain top)
- merge-dependent wording (“combines A and B…”)

So `explanation` / `traditionHistoryNote` should be finalized early, but with a simple writing constraint: no parent/sibling/level language unless that relation is itself an attested fact being recorded separately.

## What this means for module 04

Module 04 would then:
- **copy/map** finalized placement-independent fields into the right `skos:`/`dcterms:`/hovoc properties;
- **check** requiredness, format, cardinality, and word/shape constraints;
- **compose only** the small residue that is genuinely placement-dependent (or derived from admitted edge decisions);
- **fail/gap** if a required source-grounded field is missing, rather than inventing it.

That keeps the record grounded and makes 04’s work auditable.

The one thing I’d make explicit in the schema is a field status like `finalized_at_source` vs `derived_after_placement` (or equivalent). That way we don’t lose the distinction you just clarified. Do you want `explanation` treated as fully `finalized_at_source` in your model, or as `finalized_at_source` with a “no placement claims” constraint?
[Timestamp: 2026/12/15 14:58:25]

**user**: please list a table of all the rich narrative annotation fields and their design status as placement dependant/independant and why.
<!-- copilot-message {"notes":["copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests.md"]} -->
[Timestamp: 2026/12/15 15:01:20]

**ai**: Based on the current v5 spec (`copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/schemas/concept-property-spec.json`) and [[04-metadata-populator]] (module 04). “Placement” here means the HarmCategory’s eventual tree position: top sibling vs narrower child, which parent, merge/split/retag outcomes.

## Legend
- **Independent** — stays true if the category is retagged, promoted to top, moved, or merged (assuming the merged concept is the same harm).
- **Placement-dependent** — depends on tree position, neighbors, or branch decisions.
- **Process-dependent** — not about tree placement, but not fully knowable at initial proposal time (depends on pipeline events/timing).
- **Mixed** — core content is source-grounded, but the field can easily absorb placement/process claims.

| Field | 04 card. | Status | Why | Early-finalize? |
|---|---|---|---|---|
| `skos:prefLabel` | 1 | Mixed | The name is source/proposer-grounded, but a merge or boundary clarification can force a rename. | Finalize a provisional label early; allow revision on merge/split. |
| `skos:altLabel` | 0..n | Independent | Synonyms/terms of art come from the source tradition; not a tree-position claim. | Yes (as attested). |
| `skos:definition` | 1 | Mixed | Spec requires mechanism/pathway (“what is done, to what, by what pathway”) — source-grounded. But it becomes placement-dependent if written as “a form of X…” or to contrast a parent/sibling. | Finalize the **mechanism content/facts** early; render final spec text after placement, with a no-placement-claim constraint. |
| `skos:scopeNote` | 1 | Placement-dependent | Spec says “inclusion criteria and the near cases this category excludes; points outward to the neighbour”. Neighbors/boundaries change with placement, merge, or split. | Capture source-grounded boundary/exclusion facts early; finalize the neighbor-pointing note after placement stabilizes. |
| `skos:note` | 1 | Mixed (should be independent) | Rich narrative about why it counts as harm/how lived/what turns on it. Core is source-grounded, but writers can smuggle in hierarchy/neighbor claims. | Yes, early, if constrained to source-grounded explanation (no parent/sibling/level claims). |
| `skos:example` | 1..3 | Independent | Concrete world instances of the phenomenon; not tree placement. | Yes (source-grounded/attested examples). |
| `ho:usageNote` | 0..1 | Independent | Assessor test/evidence/mistake-to-avoid; about applying the category, not where it sits. | Yes. |
| `ho:usageExample` | 0..2 | Independent | Worked application/case classification; not tree placement. | Yes. |
| `skos:editorialNote` | 0..1 | Mixed | Caveats/tensions may be source-related (independent) or about unresolved placement/merge (process/placement). | Capture source caveats early; add placement/merge caveats after deliberation. |
| `ho:neighborNote` | 0..1 | Placement-dependent | Explicitly names “the category it is most likely to be confused with” and boundary. The nearest confusable neighbor can change. | No (or only provisional). Finalize after placement/neighbor set is known. |
| `skos:historyNote` | 0..1 | Mostly independent | General reception/reuse/reclassification in later scholarship; external. “Reclassification” is historical, not this tree’s placement. | Yes, when grounded in sources. |
| `ho:ontologyHistoryNote` | 1 | Process-dependent | Internal ontology life: pass, merge, split, absorption, reversal, and why. Many events happen after proposal/admission. | No. Seed/start early if useful, but finalize only after placement/admission/critique events settle. |
| `ho:traditionHistoryNote` | 1 | Independent | Doctrinal lineage: how the tradition treats the harm across texts/commentaries. Source-grounded; not this pipeline’s tree. | Yes (this is a strong early-capture candidate). |
| `ho:tradition` | 1 | Independent | Roster/persona tradition; source/proposal fact. | Yes. |
| `ho:archetype` | 1 | Independent | Functional archetype from persona header; proposal fact. | Yes. |
| `ho:authorFigure` | 0..1 | Independent | Historical figure anchoring the text; source fact. (Conditional under current spec: required for text-anchored concept; exempt for editorial broader HarmCategory.) | Yes. |
| `ho:verbOfInjury` | 0..1 | Independent | The primary text’s own verb; source fact. (v5 draft also conditions this on `trace_attests: instance`.) | Yes, when attested. |
| `ho:harmMechanism` | 1 | Independent | Causal pathway as the source states it; core identity/signature evidence. | Yes. |
| `ho:domainOfImpact` | 1 | Mostly independent | Sphere of life harmed (bodily/psychic/relational/political/material/spiritual). Source-grounded, though scoping can interact with merge. | Yes, provisional-to-final early. |
| `ho:debateOrigin` | 1 | Process-dependent | Council exchange/member/round/move or inventory entry that produced the category. Not knowable until deliberation/admission occurs. | No. Record incrementally; finalize at/after admission. |
| `dcterms:source` | 1..n | Independent | Working anchors (author/work/locus); source fact. | Yes. |
| `dcterms:bibliographicCitation` | 0..n | Independent | Formatted work citation, carried verbatim; source fact. | Yes. |
| `prov:wasDerivedFrom` | 0..n | Mixed / process-dependent | Points to predecessor resource IRIs. The *source/proposal record* identity may be known early; final concept/predecessor IRIs or cross-record links may be known only at/after admission/export. | Capture source-record/proposal ids early; finalize IRIs at admission/export. |
| `dcterms:created` | 1 | Process-dependent | Date entry created in this catalog (not source date). | Set when the catalog record is created (admission/record creation), not at source reading. |
| `dcterms:contributor` | 1..n | Process-dependent | Author figure plus pipeline stages that wrote the record. Stages/contributors accumulate through the pipeline. | Seed with author figure/proposer early; finalize when record is complete. |

## Not 04-populated (but relevant to the same question)

| Field | Populated by | Status | Why |
|---|---|---|---|
| `ho:saturationNote` | 03-perspective-iterator | Placement/process-dependent | Explains why a branch was not expanded further; depends on branch growth decisions. |
| `ho:topConceptJustification` | 03b-hierarchy | Placement-dependent | Written only when held at top; names candidate parents tested and why they failed. |
| `skos:broader` / `skos:narrower` | 03b-hierarchy (v4) / admission+03b (v5 draft) | Placement-dependent | The placement itself. |
| `skos:related` / `skos:closeMatch` | 03-perspective-iterator | Placement/identity-dependent | Non-hierarchical links depend on the final concept set and boundaries. |
| `ho:nodeType` | 03b-hierarchy | Placement/type-dependent | Structural role; also under Decision 1B reconsideration in v5. |
| `ho:status` | 03-perspective-iterator / 04 | Process-dependent | Lifecycle state. |

## Practical read

The clean early-finalize set (source-grounded, placement-independent): `altLabel`, `example`, `usageNote`, `usageExample`, `traditionHistoryNote`, `tradition`, `archetype`, `authorFigure`, `verbOfInjury`, `harmMechanism`, `domainOfImpact`, `dcterms:source`, `dcterms:bibliographicCitation`, plus the source-visible *content* behind `skos:note` and `skos:definition`.

The fields that should **not** be finalized early: `ho:neighborNote`, `ho:ontologyHistoryNote`, `ho:debateOrigin`, `dcterms:created`, `dcterms:contributor`, `prov:wasDerivedFrom` (final IRIs), `ho:saturationNote`, `ho:topConceptJustification`, and any neighbor/parent wording inside `scopeNote`/`definition`.
<!-- copilot-message {"tools":["glob (search)","read (read): copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/schemas/concept-property-spec.json","read (read): copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/modules/04-metadata-populator.md"]} -->
[Timestamp: 2026/12/15 15:01:20]

**user**: this looks good to me for now.  so at this point in time we are carrying on a proposed harmcategory:(as provisional annotations) all the above plus nine "judgement/assessment" related fields.  is this correct?
<!-- copilot-message {"notes":["copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests.md"]} -->
[Timestamp: 2026/12/15 15:09:23]

**ai**: Close, but I’d split it into four buckets. Carrying *all* of the table fields as provisional annotations on the proposal would overstate some of them.

## 1. Judgment / placement signature (the 9-dimension set from the note)
Yes — this is the type-identity/subsumption signature used to judge: same type? distinct? belongs? where?

1. Object Class
2. Mechanism Type
3. Cause Type
4. Violated Good
5. Evaluative Lens
6. Modal/Temporal Profile
7. Agential/Consent Posture
8. Baseline Type
9. Emergent Scope

These are primarily **placement-judgment evidence** (thing 1). Some also feed narrative, but their main job is comparability/subsumption.

Small mapping note: current spec already has `ho:harmMechanism` (≈ #2) and `ho:domainOfImpact` (partly touches #1/#9), but not the full 9 as explicit fields. So “plus nine” means adding/defining that signature, not just reusing existing two.

## 2. Source/trace anchor (shared, required early)
Not one of the 9, but required for both judgment and narrative:
- citation/locator (`dcterms:source`, `bibliographicCitation` candidate)
- quote record / grouping statement / attested passage
- `tradition_boundary` fit / proposer identity
- `tradition`, `archetype`, `authorFigure` (where attested)

## 3. Early-finalized source-grounded narrative/provenance material
Yes — carry these early (finalized/frozen as source material), because they’re visible at source and placement-independent:
- `altLabel`
- source-grounded content for `skos:note` (rich explanation, no placement claims)
- source-grounded mechanism content for `skos:definition` (no parent/sibling wording)
- `skos:example`
- `ho:usageNote`, `ho:usageExample` (if available)
- `ho:traditionHistoryNote`
- `ho:verbOfInjury` (when attested)
- `ho:harmMechanism`, `ho:domainOfImpact` (and any other attested signature facts)
- provenance facts/terms as attested

These are the “module 04 can populate/map, not go looking” fields.

## 4. Seeded / later-derived fields (do **not** finalize on proposal)
Carry only as placeholders/refs or leave empty until the right stage:
- `ho:neighborNote` (placement-dependent)
- neighbor-pointing part of `skos:scopeNote` (boundary facts early; neighbor wording later)
- `ho:ontologyHistoryNote` (process-dependent)
- `ho:debateOrigin` (process-dependent)
- `dcterms:created` (set at record creation)
- `dcterms:contributor` (accumulates)
- final `prov:wasDerivedFrom` IRIs (process/export-dependent)
- `ho:saturationNote`, `ho:topConceptJustification`, `skos:broader/narrower`, status (admission/03b/03-owned)

## So the corrected model

A proposed HarmCategory carries:

- **A. Trace/identity anchor** (required)
- **B. 9-dimension judgment signature** (required/`open` as defined) 
- **C. Early-finalized source-grounded narrative/provenance material** (placement-independent)
- **D. Placeholders for placement/process-derived fields** (not finalized)

That’s a bit more precise than “all the above plus nine judgement/assessment fields,” because some of “the above” belong in D, not as provisional finalized proposal annotations. 

One decision this exposes: do you want the 9 dimensions stored as a structured `signature` block (machine-comparable for subsumption tests), separate from the human-readable narrative fields? That would make the admission/promotion gates much cleaner.
[Timestamp: 2026/12/15 15:09:23]

**user**: when you say structure signature block - do you still mean human readable json that is also machine readable/consumable because it is structured as a "judgement signature" block in the json?
<!-- copilot-message {"notes":["copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests.md"]} -->
[Timestamp: 2026/12/15 15:26:12]

**ai**: Yes — exactly that.

I mean a normal JSON object in the record (human-readable in the ledger/notes) with stable field names, so the same block can be:
- read and argued over by people,
- checked mechanically by gates/scripts (presence, allowed values, dimension-by-dimension subsumption, conflict detection).

Not prose-only, and not something non-human. Just structured JSON.

For example (illustrative only):

```json
"judgment_signature": {
  "object_class": { "value": "individual person", "status": "constrained", "source": "quote/proposal ref" },
  "mechanism_type": { "value": "deception", "status": "constrained", "source": "..." },
  "cause_type": { "value": "human agent or institution", "status": "open", "source": "..." },
  "violated_good": { "value": "epistemic autonomy", "status": "constrained", "source": "..." },
  "evaluative_lens": { "value": "capability / epistemic justice", "status": "constrained", "source": "..." },
  "modal_temporal_profile": { "value": "chronic / cumulative", "status": "constrained", "source": "..." },
  "agential_consent_posture": { "value": "non-consensual manipulation", "status": "constrained", "source": "..." },
  "baseline_type": { "value": "counterfactual worsening", "status": "constrained", "source": "..." },
  "emergent_scope": { "value": "individual", "status": "constrained", "source": "..." }
}
```

The exact shape is debatable (flat strings vs objects with `status/source`), but the idea is the same: human-readable values, fixed keys, machine-checkable structure. That fits the existing v5 pattern (proposal/admission/turn records are also JSON blocks in the design).
[Timestamp: 2026/12/15 15:26:12]

**user**: lets resolve harmMechanism question before deciding
ho:harmMechanism is in core schema namespace.
I think we need to determine if the core schema property is exactly the same "thing" we are talking about here in the skill because if we populate it it will be used elsewhere as well.  also, ho:domainOfImpact has a similar issue. maybe i am confused - they seem to be quite distinct from your table:
ho:harmMechanism	1	Independent	Causal pathway as the source states it; core identity/signature evidence.	Yes.
ho:domainOfImpact	1	Mostly independent	Sphere of life harmed (bodily/psychic/relational/political/material/spiritual). Source-grounded, though scoping can interact with merge.	Yes, provisional-to-final early.

can you explain your concern in more detail
<!-- copilot-message {"notes":["copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests.md"]} -->
[Timestamp: 2026/12/15 15:32:27]

**ai**: The concern is name collision + schema commitment.

`ho:harmMechanism` and `ho:domainOfImpact` are **core ontology properties** (declared in `ho-def.ttl`, with downstream use). If the skill populates them with a meaning different from the schema definition, we create silent drift: the same predicate will carry different kinds of values depending on where it was produced.

## What the core schema actually says

From `ho-def.ttl`:

- **`ho:harmMechanism`** — “The causal pathway by which the harm is produced, as the primary text states it. Separates sibling categories that share an effect but not a mechanism.” (Spec: 12–60 words, required.)
- **`ho:domainOfImpact`** — “The sphere of life the harm falls on: bodily, psychic, relational, political, material, spiritual. Used to test whether two concepts share a unit of analysis.” (Spec: 1–8 words, controlled short phrase.)

## Where the collision shows up

| Term in play | What it means there | Same as core `ho:` property? |
|---|---|---|
| `ho:harmMechanism` (core schema) | Causal **pathway** as the source states it (narrative, 12–60 words); separates siblings sharing an effect but not a mechanism. | — (authoritative) |
| v5 draft proposal `harm_mechanism` (stage table §1.2) | “One line: the injury this **leaf names**. Required for a leaf.” | **No.** “Injury named” drifts toward violated good / harm description, not causal pathway. This is a semantic drift in the draft. |
| Note dimension #2 Mechanism Type | **Type** of process (coercion, deception, physical force) for identity/subsumption comparison. | **Close, but different grain.** #2 is a classificatory type label; `ho:harmMechanism` is the source-stated pathway description. Related (one can inform the other), not identical. |
| `ho:domainOfImpact` (core schema) | **Sphere of life** harmed: bodily, psychic, relational, political, material, spiritual. | — (authoritative) |
| v5 draft proposal `domain_of_impact` (stage table §1.2) | Enum `physical \| relational \| political \| epistemic \| institutional \| ontological`. | **Conflicts.** Different value set from the schema/spec. Also mixes “sphere of life” with epistemic/institutional/ontological categories. |
| Note dimension #1 Object Class | **Kind of entity affected** (individual, ecosystem, institution). | **No.** Entity kind ≠ sphere of life. |
| Note dimension #9 Emergent Scope | Individual vs systemic/relational/group-level impairment. | **No.** Overlaps intuitively, but not the same test. |
| Your “harmful effect locus” (sketch) | Ambiguous: where the effect lands? | **Unclear.** Could be read as object class, domain of impact, or locus of harm — needs mapping. |

## Why this matters

1. **Downstream corruption.** `ho:harmMechanism` / `ho:domainOfImpact` are used elsewhere as schema properties. If the skill stores a “mechanism type label” or “injury named” under `ho:harmMechanism`, consumers won’t know which semantics they’re getting.
2. **Comparison grain mismatch.** The 9-dimension signature needs values that are comparable for subsumption (type-level: “deception”, “coercion”). The `ho:` fields need source-stated pathway/sphere descriptions. A type label can be derived from a pathway, but replacing the pathway with the label loses source fidelity.
3. **Enum conflict already exists.** The v5 draft’s `domain_of_impact` enum disagrees with `ho-def.ttl`/spec. That has to be resolved before we treat it as the same field.
4. **Coverage gaps.** The 9 dimensions include Violated Good, Evaluative Lens, Baseline, Consent Posture, Modal/Temporal, Emergent Scope — none of which map to `ho:harmMechanism` or `ho:domainOfImpact`. So the two `ho:` fields are not “the 9 dimensions”; they’re at most partial overlaps.

## The decision this forces

For each of the 9 dimensions, we need to pick one:

- **Map to existing `ho:` field** (same meaning, same value shape) — reuse it.
- **Derive from existing `ho:` field** (e.g. a mechanism-type label derived from `ho:harmMechanism` pathway) — store separately, don’t overwrite the `ho:` field.
- **New proposal-only judgment field** (not in core schema) — keep in the judgment signature block; don’t mint as `ho:` unless/until schema decides.
- **New core-schema candidate** — only if it’s truly the same thing the ontology needs everywhere.

My initial take: `ho:harmMechanism` aligns most with #2 but should remain the source-stated pathway (core schema meaning). #2 Mechanism Type may need to be a separate judgment-signature value (or a controlled derivation). `ho:domainOfImpact` is its own schema field (sphere of life) and should not be repurposed to mean Object Class (#1) or Emergent Scope (#9). But we should map all 9 explicitly before deciding. Want to do that mapping table next?
<!-- copilot-message {"tools":["grep (search): 01_Harm_Ontology_Engine/v0.03.01/05_Schema_and_Technical/ho-def.ttl","read (read): 01_Harm_Ontology_Engine/v0.03.01/05_Schema_and_Technical/ho-def.ttl"]} -->
[Timestamp: 2026/12/15 15:32:27]

**user**: wondering if this helps.
i am thinking that the ho:harmMechanism is actually part  the much larger epistemic endeavor to discover, identify and assess harm.  in that regard it might be more properly and expressively named (in semantic alignment with its function) as ho:assessedHarmMechanism.  the mechanism we are speaking of here is an attribute of a HarmCategory which is quite different from an assessed harm (which might be identified with and characterized by a HarmCategory). So perhaps we need a distinct name more like hovoc:harmCategoryMechanism? to also keep it in the vocabulary namespace

is this overcomplexifying or is this a clarifying insight?
<!-- copilot-message {"notes":["copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests.md"]} -->
[Timestamp: 2026/12/15 15:43:34]

**ai**: It’s a clarifying insight — specifically because it forces the token/type (assessed-harm vs. HarmCategory) distinction into the property names. But I’d adjust the direction.

## Why the insight is real

The note’s §1 split applies here:
- **HarmCategory** = type-level concept in the vocabulary (`skos:Concept` in a `hovoc:` catalog). Its properties describe what *kind* of harm this is.
- **Assessed harm** = a particular identified/characterized harm (instance/claim in an assessment context). Its properties describe what happened / was assessed in that case.

Those are different subjects. A mechanism stated for a category (“this kind of harm is produced by…” ) is not the same thing as a mechanism observed in an assessed case (“this harm was produced by…”). Same relation shape, different level.

## But the current `ho:harmMechanism` is already category-level

Current `ho-def.ttl` definition:

> “The causal pathway by which the harm is produced, as the primary text states it. Separates sibling categories that share an effect but not a mechanism.”

That is category-level (separates sibling categories). The spec also places it on catalog category records. So renaming *this* property to `ho:assessedHarmMechanism` would move it in the wrong direction relative to its current definition/use.

## So the clarification is

There are (at least) two distinct things that need distinct names:

| Thing | Subject | What it means | Naming direction |
|---|---|---|---|
| Category mechanism (what we have now) | HarmCategory (`skos:Concept`) | The causal pathway characteristic of this *kind* of harm, as the source states it; distinguishes sibling categories. | Current `ho:harmMechanism` is already this in meaning. If renamed for clarity, something like `ho:harmCategoryMechanism` / keep name but tighten definition to “category-level”. |
| Assessed-harm mechanism (future/other layer) | An assessed harm instance/claim | The causal pathway by which *this particular assessed harm* was produced/characterized. | This would be the `ho:assessedHarmMechanism`-like name. Different subject, likely different layer. |

## Namespace note (small but important)

`ho:` (in this project) is the ontology/definition namespace (`https://w3id.org/ho/def#`) used for predicates/properties. `hovoc:` is used for vocabulary/catalog concept IRIs. So a property would normally be minted as `ho:...`, not `hovoc:...` — even if it applies to a HarmCategory. The “category vs assessed” distinction belongs in the property name/definition, not in swapping `ho:`/`hovoc:` prefix.

## My take

Not overcomplexifying — it’s a real semantic distinction. The adjustment I’d make:

- Don’t rename current `ho:harmMechanism` to “assessed…”; its definition is category-facing.
- Do make the category-level subject explicit in our v5 language (and consider whether the `ho:` definition should say “for this HarmCategory / harm type”).
- Reserve “assessed…” naming for instance/assessment-level properties if/when that layer is modeled.
- Apply the same check to `ho:domainOfImpact` (sphere of life of the harm type/category vs. domain impacted in a specific assessed case) and to the 9 signature dimensions.

This also resolves the earlier draft drift: the v5 proposal’s “injury this leaf names” was neither a category mechanism pathway nor an assessed mechanism — it was a third thing. 

Would you like to test this distinction across the other fields that feel ambiguous (`domainOfImpact`, `harmfuleffectlocus`, violated good, object class)? That’s probably the fastest way to see if the category-vs-assessed split is general.
[Timestamp: 2026/12/15 15:43:34]

**user**: ok.  we don't renamae ho:harmMechanism to "assessed..." we do rename it to ho:harmCategoryMechanism.  and please explain in more detail why we keep the schema namespace?  is it a general rule that all properties are "part of" the schema? regardless if they only apply to the vocabulary?
<!-- copilot-message {"notes":["copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests.md"]} -->
[Timestamp: 2026/12/15 15:49:59]

**ai**: 

## Why we keep the `ho:` (schema/definition) namespace

In this project the two namespaces have different jobs:

- **`ho:` = `https://w3id.org/ho/def#`** — the ontology *definition* namespace. It defines the terms of the model: classes, properties, their labels/definitions/domain-range intent. (`ho-def.ttl` is this.)
- **`hovoc:`** — the vocabulary/catalog *instance* namespace. It identifies HarmCategory concept individuals (the `skos:Concept`s in the catalog), e.g. a specific HarmCategory IRI emitted at export.

So a property belongs where the **term is defined**, not where its **subjects live**.

`ho:harmCategoryMechanism` would be a property *about* a HarmCategory concept (subject is a `hovoc:` concept), but the property itself is a term in the ontology definition. That’s why it stays in `ho:`.

## Is this a general rule?

Yes, as the default rule in this stack:

- **Properties / classes / defined terms** go in the schema/ontology namespace (`ho:`, like `skos:`, `dcterms:`, `prov:`).
- **Instances / concept individuals** go in the instance/vocabulary namespace (`hovoc:` concepts).

This is the same pattern you already have:
- `skos:prefLabel` is a SKOS property (schema namespace) used on a concept.
- `dcterms:source` is a DCTERMS property used on a concept.
- `ho:authorFigure`, `ho:nodeType`, `ho:saturationNote` are `ho:` properties used on `hovoc:` HarmCategory concepts.

A property can apply *only* to vocabulary concepts and still be a schema term. “Applies to vocabulary items” describes its domain/use; it doesn’t mean its IRI belongs in the vocabulary instance namespace.

## What would go in `hovoc:` instead

`hovoc:` would be used for the concept itself, e.g. (illustrative):

```turtle
hovoc:epistemic-coercion a skos:Concept ;
  skos:prefLabel "Epistemic coercion" ;
  ho:harmCategoryMechanism "..." .
```

Not:

```turtle
hovoc:epistemic-coercion hovoc:harmCategoryMechanism "..." .  # wrong namespace for the property term
```

## Practical implication of your rename decision

Renaming `ho:harmMechanism` → `ho:harmCategoryMechanism` is a **core schema change** (not just a skill note change), because it touches:
- `01_Harm_Ontology_Engine/v0.03.01/05_Schema_and_Technical/ho-def.ttl` (term definition)
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/schemas/concept-property-spec.json`
- module 04 / any modules referencing it
- any ledger/export/script/fixture expectations that use the old key

So the rule is clear; the rename is also a migration. (No changes made now.)
[Timestamp: 2026/12/15 15:49:59]

**user**: got it.  is that a change we can make right now so that we don't need to decide "officially" and implement later.  it seems like the right thing to do
<!-- copilot-message {"notes":["copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests.md"]} -->
[Timestamp: 2026/12/15 15:53:28]

**ai**: Made the rename now (no v4/history rewrites).

**Changed files (v5 + core schema only):**
- `01_Harm_Ontology_Engine/v0.03.01/05_Schema_and_Technical/ho-def.ttl` — `ho:harmMechanism` → `ho:harmCategoryMechanism`, label → "harm category mechanism" (definition kept; it was already category-level).
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/schemas/concept-property-spec.json` — property key + `ledger_field` (`harm_mechanism` → `harm_category_mechanism`).
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/schemas/ledger-schema.json`
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/schemas/sample-ledger.json`
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/modules/02-domain-enumerator.md`
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/modules/03-perspective-iterator.md`
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/modules/03a-critic.md`
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/modules/04-metadata-populator.md`
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/modules/05-exporter.md`
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/scripts/export-ttl.ps1`
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/scripts/check-critiques.ps1`
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/scripts/tests/fixtures/base-03a.ledger.json`
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/scripts/tests/fixtures/base-03b.ledger.json`
- `01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Design Note - Pipeline v5 - Top-Down Stage Table.md` (proposal-field name aligned)
- `01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Design Note - Pipeline v5 - Module Function Brief.md` (proposal-field name aligned)
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/CHANGELOG.md` (Edit 3 recorded)

**Not changed (intentional):** v4 skill, historical run ledgers/TTLs under `copilot/runs/`, and session/history notes — those are records of what existed at the time.

**One thing left for decision (not changed):** the v5 draft proposal description still says `harm_category_mechanism` is “the injury this leaf names” (stage table §1.2 / module brief). That conflicts with the core schema meaning (“causal pathway by which the harm is produced…”). We renamed the field consistently, but the semantic description should be corrected to match the schema (or deliberately split into a different field). Also `domain_of_impact` still has the draft enum conflict I flagged earlier (`physical/epistemic/institutional/ontological` in draft vs `bodily/psychic/relational/political/material/spiritual` in core schema). Want to resolve those next?
<!-- copilot-message {"tools":["grep (search)","grep (search): copilot/skills/hierarchical-harm-vocabulary-pipeline-v5","edit (edit): 01_Harm_Ontology_Engine/v0.03.01/05_Schema_and_Technical/ho-def.ttl","edit (edit): copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/schemas/concept-property-spec.json","edit (edit): copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/schemas/ledger-schema.json","edit (edit): copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/schemas/sample-ledger.json","edit (edit): copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/modules/04-metadata-populator.md","edit (edit): copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/modules/03-perspective-iterator.md","edit (edit): copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/modules/03a-critic.md","edit (edit): copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/modules/02-domain-enumerator.md","edit (edit): copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/modules/05-exporter.md","edit (edit): copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/scripts/export-ttl.ps1","edit (edit): copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/scripts/check-critiques.ps1","edit (edit): copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/scripts/tests/fixtures/base-03a.ledger.json","edit (edit): copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/scripts/tests/fixtures/base-03b.ledger.json","edit (edit): 01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Design Note - Pipeline v5 - Top-Down Stage Table.md","edit (edit): 01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Design Note - Pipeline v5 - Module Function Brief.md","read (read): copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/CHANGELOG.md","edit (edit): copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/CHANGELOG.md"]} -->
[Timestamp: 2026/12/15 15:53:28]

**user**: yes
harm_category_mechanism is “the injury this leaf names ... is simply wrong
description needs to match the core schema meaning

for domain of impact there really are several related properties we should address.
can you scan the vault for candidates?  i know of integralAltitude, moralSphere or altitude and social level or altitude
<!-- copilot-message {"notes":["copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests.md"]} -->
[Timestamp: 2026/12/15 16:42:40]

**ai**: Fixed the `harm_category_mechanism` description in the two v5 design notes (now schema-aligned: causal pathway as the source states it).

**Files changed in this step:**
- `01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Design Note - Pipeline v5 - Top-Down Stage Table.md`
- `01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Design Note - Pipeline v5 - Module Function Brief.md`

## Vault scan — candidates related to `domain of impact` / scope / altitude / locus

Main sources: `ho-def.ttl`, `concept-property-spec.json`, [[Vocabulary Crosswalk - Concept Hubs and Discipline Schemes]], [[Integral Altitude Scale]], [[HO-II.d.3 Hub and Spoke Pattern]], Classical/Ethics council reviews, PerspectiveStructure handoffs, editor-mini schema.

| Candidate (vault term) | Where | What it means (vault) | Same as `ho:domainOfImpact`? |
|---|---|---|---|
| `ho:domainOfImpact` (current core property) | `ho-def.ttl`, spec, v5 modules | “Sphere of life the harm falls on: bodily, psychic, relational, political, material, spiritual. Used to test whether two concepts share a unit of analysis.” HarmCategory-level. | **Baseline.** But its enum is currently drifting (v5 draft uses `physical/epistemic/institutional/ontological`; historical ledgers used ad hoc values like `ethical`, `somatic`, `civic`). |
| `ho:socialScope` / social level (individual, family, community, tribe, nation/species…) | editor-mini schema, PerspectiveStructure, Classical review (“Hierocles’ circles”) | **Size** of the social group a lens considers. Perspective/lens scope axis. | No. Group size ≠ sphere of life harmed. |
| `ho:developmentalAltitude` (user said “integralAltitude”) | editor-mini schema, crosswalk hub `hov:developmentalAltitude`, [[Integral Altitude Scale]] (`int:altitude`, colour altitudes, Gebser stages) | How widely/reflectively a lens extends concern; an assessed value with named scale + `assessedBy`. Perspective/lens scope axis. | No. Developmental/value inclusiveness ≠ harmed domain. |
| `moralCircle` (user said “moralSphere”) | Ethics review, crosswalk, PerspectiveStructure | **Which beings count at all** (self…humanity…sentient beings…future beings…AI systems…ecosystems). Third scope axis. | No. Who counts as patient ≠ sphere of life harmed. |
| `spatialScope` / `temporalScope` / `scaleValidity` | PerspectiveStructure / Physics review | Where/when/at what scale a lens gives reliable verdicts. | No. Lens validity/scope, not harm-category domain. |
| `ho:controlLocus` (proposed) | Classical review | What can be acted on vs endured (dichotomy of control). | No. Agency/control framing. |
| “Harmful effect locus” (your earlier sketch term) | not a vault schema term; appears only as discussion language | Ambiguous: could mean object class affected, body/site, sphere of life, or victim locus. | **Unresolved / ambiguous.** Needs mapping. |
| Note dim #1 Object Class | attached design note | Kind of entity affected (individual, ecosystem, institution). | No. Entity kind ≠ sphere of life. |
| Note dim #9 Emergent Scope | attached design note | Individual vs systemic/relational/group-level impairment. | Partial overlap with `socialScope`/`moralCircle` concerns, but still not `domainOfImpact`. |

## The real tangle

These sit on different subjects:

- **HarmCategory-level (type signature):** `ho:domainOfImpact` (sphere of life harmed), mechanism, object class, emergent scope, violated good etc. — describes *this kind of harm*.
- **Perspective/lens-level:** `socialScope`, `developmentalAltitude`, `moralCircle`, `spatialScope`, `scaleValidity` — describes *the lens/assessor*.
- **Assessed-harm/instance-level (future):** where a particular assessed harm fell, for whom, at what scale.

So `domainOfImpact` should not be replaced by altitude/moralCircle/socialScope; they answer different questions. The cleanup needed is: (1) fix the `domain_of_impact` enum drift against core schema (or deliberately revise the core schema enum), and (2) decide whether HarmCategory needs separate fields for *object class / effected entity kind* and *emergent scope* (note dims #1/#9) in addition to `ho:domainOfImpact` (sphere of life). 

Which of those two do you want to tackle first: reconciling `domainOfImpact`’s enum/meaning, or mapping the note’s #1/#9 (“object class / emergent scope”) against it?
<!-- copilot-message {"tools":["grep (search)","glob (search)","grep (search): 01_Harm_Ontology_Engine","edit (edit): 01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Design Note - Pipeline v5 - Top-Down Stage Table.md","edit (edit): 01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Design Note - Pipeline v5 - Module Function Brief.md"]} -->
[Timestamp: 2026/12/15 16:42:40]

**user**: first thing. can we tag all of these by some collective name and make resolution of the collisions and meanings a top priority logged issue
<!-- copilot-message {"notes":["copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests.md"]} -->
[Timestamp: 2026/12/15 16:59:02]

**ai**: Logged and tagged.

**Collective name:** **Harm Impact-Scope-Locus Cluster (HISL)** (tag: `HISL`)

**Top-priority logged issue:** `S47` in [[v0.03.01 — Feature Roadmap and Change Ledger]] (Open Issue, Open, 2026-12-15, H/top priority).

**Cluster members (as recorded):**
- `ho:domainOfImpact` — HarmCategory property (sphere of life harmed); core enum `bodily/psychic/relational/political/material/spiritual`; v5 draft drift `physical/relational/political/epistemic/institutional/ontological`; historical ad hoc values.
- `ho:socialScope` — perspective/lens axis (social group size/level).
- `ho:developmentalAltitude` / Integral altitude (`int:altitude`, Wilber) — perspective/lens axis (developmental/value inclusiveness).
- `moralCircle` — perspective/lens axis (which beings count).
- `spatialScope` / `temporalScope` / `scaleValidity` — perspective/lens scope-validity axes.
- `harmful effect locus` — ambiguous sketch term (unmapped).
- Note dim #1 **Object Class** (kind of entity affected).
- Note dim #9 **Emergent Scope** (individual vs systemic/group-level).

**Resolution required (per S47):** subject level (HarmCategory type vs lens/perspective vs assessed-harm instance), canonical definition per term, enum/vocabulary reconciliation, mapping/reuse/new-field decisions, and migration path for conflicting draft/schema values. Blocks v5 proposal-signature/domain field definition; relates to S42, V5, HD26.

**Files changed:**
- `01_Harm_Ontology_Engine/_Indexes_and_Ledgers/v0.03.01 — Feature Roadmap and Change Ledger.md` (added S47, updated date)
- `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests.md` (added `HISL` tag)
<!-- copilot-message {"tools":["read (read): 01_Harm_Ontology_Engine/_Indexes_and_Ledgers/v0.03.01 — Feature Roadmap and Change Ledger.md","grep (search): 01_Harm_Ontology_Engine/_Indexes_and_Ledgers/v0.03.01 — Feature Roadmap and Change Ledger.md","edit (edit): 01_Harm_Ontology_Engine/_Indexes_and_Ledgers/v0.03.01 — Feature Roadmap and Change Ledger.md","edit (edit): copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests.md"]} -->
[Timestamp: 2026/12/15 16:59:02]

**user**: design distillation of this conversation
<!-- copilot-message {"notes":["copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests.md"]} -->
[Timestamp: 2026/12/15 17:13:42]

**ai**: Recorded as [[Design Distillation - 2026-12-15 v5 Top-Down Framing and Capture Rules]]:

`01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Design Distillation - 2026-12-15 v5 Top-Down Framing and Capture Rules.md`

It captures: the `ho:harmCategoryMechanism` rename decision/namespace rationale, the 3-layer capture model (anchor / placement-judgment evidence / narrative-grounding material), the early-finalize vs derive-later rule, the placement-independence field table, the 4-bucket proposed HarmCategory record (A–D) with the 9-dimension JSON judgment-signature block, and the open items (HISL/S47, 9-dimension-to-schema mapping, `domain_of_impact` enum drift, proposal field timing, conversation dynamics, module 04 constrained-renderer contract).
<!-- copilot-message {"tools":["write (edit): 01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Design Distillation - 2026-12-15 v5 Top-Down Framing and Capture Rules.md"]} -->
[Timestamp: 2026/12/15 17:13:42]

**user**: create sesssion note.  update handoff document end conversation
<!-- copilot-message {"notes":["01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Design Distillation - 2026-12-15 v5 Top-Down Framing and Capture Rules.md"]} -->
[Timestamp: 2026/12/15 17:29:48]

**ai**: Done. Conversation ended.

**Created session note**
- [[Session - 2026-12-15 Pipeline v5 Top-Down Framing and Capture Rules]] (`00_Admin_and_Decisions/Admin/Sessions/Session - 2026-12-15 Pipeline v5 Top-Down Framing and Capture Rules.md`)

**Updated handoff**
- [[Handoff - Pipeline v5 Top-Down Proposal]] (`01_Harm_Ontology_Engine/_Indexes_and_Ledgers/Handoff - Pipeline v5 Top-Down Proposal.md`) — set latest session to 2026-12-15, updated status/date/tags, added 2026-12-15 clarifications (rename applied, capture model, HISL/S47), and added open next steps.

**Context already recorded this session (for continuity)**
- [[Design Distillation - 2026-12-15 v5 Top-Down Framing and Capture Rules]]
- S47 **Harm Impact-Scope-Locus Cluster (HISL)** logged in [[v0.03.01 — Feature Roadmap and Change Ledger]] (top priority)
<!-- copilot-message {"tools":["glob (search)","read (read): 01_Harm_Ontology_Engine/_Indexes_and_Ledgers/Handoff - Pipeline v5 Top-Down Proposal.md","read (read): 00_Admin_and_Decisions/Admin/Sessions/Session - 2026-12-13 Pipeline v5 Top-Down Settlement.md","write (edit): 00_Admin_and_Decisions/Admin/Sessions/Session - 2026-12-15 Pipeline v5 Top-Down Framing and Capture Rules.md","edit (edit): 01_Harm_Ontology_Engine/_Indexes_and_Ledgers/Handoff - Pipeline v5 Top-Down Proposal.md"]} -->
[Timestamp: 2026/12/15 17:29:48]