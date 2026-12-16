---
type: design-note
status: draft-in-design
version: v0.03.01
created: 2026-12-13
tags: [harm-ontology, design-note, pipeline-v5, top-down, stage-table, admission, gates]
related:
  - "[[Handoff - Pipeline v5 Top-Down Proposal]]"
  - "[[Session - 2026-12-13 Pipeline v5 Top-Down Settlement]]"
  - "[[Session - 2026-12-12 Pipeline v5 Proposal (Top-Down Tradition-Attested Classes)]]"
  - "[[Design Note - Pipeline v5 - Design Process and Test Results]]"
  - "[[Design Note - Dialog and Enumeration Mechanics (decided)]]"
  - "copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/CHANGELOG.md"
---

# Design Note: Pipeline v5 — Top-Down Stage Table

## Scope and status

This note settles the three items the handoff left between the proposal and the stage table, then builds the table. It is written at the author's instruction of 2026-12-13: settle the untraced-proposal and proposal-grade-field verdicts, then the disposition locus, then the stage table.

Two kinds of statement appear below and are labelled:

- **Settled in this pass** — decided at the author's instruction, with the reasoning recorded so a later session does not re-open it silently. §1.
- **Proposed** — the table in §5 and §6, and the 1B recommendation in §4. These are the new conversation's proposal; the author decides.

Nothing here is implemented. The v5 skill's `CHANGELOG.md` is the record of what changes in the copy, and §9 lists the order in which these decisions would be recorded there.

Two conventions hold throughout. A HarmCategory is never called a class, at any generality: write broader, narrower or top HarmCategory, and call a tradition's documented grouping a **grouping**. And a **rejection** is not an **admission decision**; §1.1 turns on that distinction.

## 1. Settled in this pass

### 1.1 Untraced proposals are rejected in place — confirmed, with one distinction added

**Verdict.** A proposal whose own trace fails is written to `concept_proposals[]` with `status: "rejected_in_place"`, `rejection_reason: "textual_provenance_fail"`, and the `trace_attests` value the member claimed (`grouping` or `instance`). It never enters `concepts`, never enters a deliberation batch, and is neither promoted nor deleted. The claimed value is kept so the record shows which kind of attestation was missing.

**The distinction.** Two failures were being run together, and only one of them rejects a proposal.

1. **The proposal's own trace fails.** There is no concept. The proposal is rejected in place.
2. **The proposal's tag fails, while its own trace holds.** The concept is admitted; the **edge** is rejected with `textual_provenance_fail`. A leaf proposed with two tags, one attested and one not, is admitted under the attested one.

Rejecting a concept for a weak tag would delete a sourced injury. Rejecting a weak edge only removes an unsupported containment. The record must say which object failed: the proposal's own `status` and `rejection_reason` for (1), `admission[].edge_decisions[]` for (2).

**Why this does not break settled rule 3.** Rule 3 says admission is a recorded deliberation outcome, not a stage-02 side effect. A validity rejection is not an admission decision. It tests whether the record is well formed — a resolvable quote, a permitted `trace_attests` value, a source inside the member's `tradition_boundary` — not whether the council accepts the claim. The line is:

> Stage 02 may reject a malformed proposal. Only admission may reject a well-formed one.

**Recording.** `ledger.rejection_summary` counts in-place rejections by reason and by `trace_attests`, and the stage report prints it. That is what makes traceability a gate that reports rather than prose that hopes (design note gap 3.3).

### 1.2 Proposal-grade fields at stage 02, full obligations only at 04 â€” confirmed (reconciled 2026-12-15)

**Verdict.** A stage-02 proposal carries (A) what is needed to judge it, (B) the judgment-signature material needed for distinctness/subsumption/placement, and (C) early-finalized *source-visible, placement-independent* narrative/provenance material that 04 will render/validate from. It does **not** carry final spec-shaped 04 prose or placement/process-derived fields (D). Stage 04 remains the only stage judged against `concept-property-spec.json`.

A proposal, in full:

```json
{
  "proposal_id": "PROP-R03-02",
  "proposal_round": "grouping",
  "prefLabel": "harm to the body",
  "gloss": "One sentence, the member's own wording where possible.",
  "harm_category_mechanism": "One line: the causal pathway by which the harm is produced, as the source states it. Required for a leaf.",
  "harm_category_target_of_impact": "Specific dul:Entity subclass (IRI or controlled term); not dul:Entity itself. Required for a leaf.",
  "harm_category_dimension_of_impact": "Controlled term/enum (canonical enum reconciliation pending). Required for a leaf.",
  "judgment_signature": {
    "target_of_impact": {"value": "...", "status": "constrained", "source": "PROP-R03-02"},
    "dimension_of_impact": {"value": "...", "status": "constrained", "source": "PROP-R03-02"}
  },
  "proposed_broader_ids": [],
  "untagged_reason": null,
  "trace_attests": "grouping",
  "source_member_id": "R-03",
  "source_text": "Work, book, section",
  "quote_record": {
    "member_id": "R-03",
    "words": "the verbatim grouping statement",
    "source": "roster R-03 mental_models"
  },
  "source_material": {
    "explanation_material": "Source-grounded material for later skos:note rendering; placement-independent; not final spec prose.",
    "tradition_history_material": "Source-grounded material for later ho:traditionHistoryNote; placement-independent.",
    "usage_or_example_material": ["Source-visible instance/example material."],
    "citations": ["Source locators/citations available at proposal time."]
  },
  "boundary_statement": "What this grouping does not cover.",
  "containment_axis": "locus",
  "status": "proposed",
  "rejection_reason": null
}
```

- `proposal_round` is `grouping` or `leaf`. It records which pass produced the proposal, not a node type: generality is still read from `proposed_broader_ids` (settled 2).
- `harm_category_mechanism`, `harm_category_target_of_impact`, and `harm_category_dimension_of_impact` are required for a leaf and optional for a grouping. They are the claim the critic argues against; without them the judgement would move to 04, where the record is written and cannot be tested. `harm_category_dimension_of_impact` uses a provisional enum pending reconciliation (HISL/S47 slice settled the property split; enum reconciliation remains open).
- `judgment_signature` carries the canonical HarmCategory judgment-signature dimensions (see [[Design Distillation - 2026-12-15 v5 Top-Down Framing and Capture Rules]] Â§5) as a structured block with per-dimension `value` / `status` / `source` (and similar fields as needed). It is the comparison surface for distinctness/subsumption/placement. Minimal at proposal time; required dimensions/timing are set by open item 6.
- `trace_attests` says what the cited passage attests: a grouping, or an instance of harm. It is the field G-A2 reads and the field that conditions 04's obligations (Â§4).
- `quote_record` reuses the v4 hint shape, so the verbatim comparison carries over unchanged; the script does not, because G-P2 replaces G-H2 (Â§6).
- `source_material` (bucket C) is **early-finalized source-visible, placement-independent material** carried forward for 04. 04 renders/validates final spec-shaped fields from frozen A/B/C material plus admitted placement/edge decisions; it must not reconstruct missing source-visible material from outside the record. Source material may be minimal on a rejected malformed proposal, but must be sufficient for 04 rendering before/at admission as settled by open item 6.
- `boundary_statement` is required for a grouping and recommended for a leaf. After admission it becomes the concept's `skos:scopeNote`.
- `containment_axis` is `mechanism`, `locus` or `remedy`, or `axis_unstated`. A grouping recorded `axis_unstated` may be admitted as a label but may not admit children until an axis is recorded (P7; Â§8).
- `gloss` seeds `skos:definition` at 04; it is rewritten to the word budget there, never copied as final prose.

**Carried forward:** the admitted concept points back via `admitted_from_proposal_id` (Â§1.3). The proposal record retains A/B/C material; 04 reads that material plus placement/edge decisions. This is not pointer-only (material is not left outside the record) and not final-spec-prose-at-02 (04 remains the composer/validator).

**Excluded from stage 02 (final/spec-shaped or placement/process-derived):** final `skos:definition`/`skos:scopeNote`/`skos:note` prose, finalized `skos:altLabel` lists, finalized examples/usage notes as spec records, `dcterms:bibliographicCitation` in final form, `prov:wasDerivedFrom` IRIs, neighbor note, ontology history, debate origin, final created/contributor/provenance IRIs, top-concept justification, and edge/status fields derived from placement. Those are 04's or placement/process outputs. 04's gate is the only place their cardinality and word budget are enforced. A rejected malformed proposal stays cheap to keep because it stores a claim and source anchors, not a half-populated final concept.

### 1.3 Disposition locus — admission is 03 Phase 0, not a separate stage

**Verdict.** Stage 03 gains a **Phase 0 — admission**. No stage is inserted between 02b and 03.

Three reasons, in order of weight, then the cost.

1. **One creator for the admitted set.** In v4 the set is built by two stages: 03 creates the leaves and 03b creates the parents it infers from hints and evidence. The top-down order removes that split, because a grouping and a leaf now come from the same proposal batch and must be created together under one verdict record. Putting admission in 03 keeps 03b a verifier and avoids a third creator.
2. **Admission must be followed immediately by critique coverage.** A standalone stage ends before 03a has seen anything it admitted, so its output carries no gate coverage until 03 runs. Phase 0 inherits 03's exit condition — no critique with an unrealised consequence — for everything it admits.
3. **The alternative's only advantage is kept by ordering.** A clean gate boundary is available inside the stage: Phase 0 must pass G-A1 to G-A3 and write the `admission` block before any realisation begins. Realisation may not touch a concept whose admission record does not exist.
4. **Cost is bounded and stated.** 03 now does two jobs. The boundary is one-way: admission never edits an admitted concept's content, and realisation never creates a concept without an `admitted_from_proposal_id`. The stage's identity, an iterator over critique consequences, is unchanged.

What would reverse this: if admission needed its own dialog (it does not — the dialog is 02b) or its own model budget (it does not — it writes verdicts). Neither holds.

The record it writes:

```json
{
  "proposal_id": "PROP-R03-02",
  "decision": "admitted",
  "concept_id": "HC-07",
  "edge_decisions": [
    {"child": "HC-11", "grouping": "PROP-R03-02", "decision": "attested", "reading_id": "TR-04"},
    {"child": "HC-12", "grouping": "PROP-R03-02", "decision": "rejected", "reason": "textual_provenance_fail"}
  ],
  "round_id": "R2",
  "decider_member_ids": ["R-01", "R-04"],
  "rationale": "Why this verdict, in the deciders' terms.",
  "merged_from_proposal_ids": [],
  "dissent_ids": []
}
```

`decision` is `admitted`, `merged` or `rejected`. A top HarmCategory is an admitted concept with no edge and a `top_concept_justification`, not a separate decision value. There is no `deferred`; that value is forbidden in v4's P14 and stays forbidden here. A rejected proposal keeps its record and its reason; admission never deletes.

## 2. Capacity: the unit of deliberation is the grouping

The handoff's capacity finding is correct and the arithmetic is decisive. Five members at up to five groupings and three to five leaves produce something like 50 proposals (the handoff counts up to ~55). At three engagement turns per member per round, 02b has at most 15 turns. One turn per proposal is impossible; one turn per grouping is comfortable: after overlap, roughly 8 to 12 distinct groupings, with room to re-open a contested one.

So the **anchor is the grouping and the candidates tagged under it**, not the individual proposal. A turn names the grouping in `target_proposal_ids` (the settled field), argues containment for the leaves under it, and records its verdicts on them in `batch_outcome`.

This is not a weakening. The 2026-12-12 proposal's step 4 is deliberation on *inclusion in a grouping*, so the grouping is the natural object of a turn. A leaf is deliberated as a candidate for a place, which is exactly what the top-down order asks.

**How batch anchoring is recorded.** Once per round, not once per turn:

- `ledger.proposal_batches[]` — `{ batch_id, round, proposal_ids[], presented_to_member_ids[], purpose }`. This is the presented batch: the ids the members were shown.
- `turns[].batch_id` — the batch the turn opened against.
- `turns[].target_proposal_ids[]` — what the turn actually argues about.
- `turns[].batch_outcome` — `{ contained_proposal_ids[], excluded_proposal_ids[], retagged_proposal_ids[], merged_proposal_ids[] }`. A batch verdict may disposition several leaves in one turn, and it must list their ids.

Under-coverage then appears as a proposal with no disposition, which G-A1 fails. It does not hide as a proposal that was never reached.

**Unread groupings.** A grouping that no member other than its proposer has read fails G-A1. The remedy is another deliberation round, not a quieter record. Dropping a grouping for lack of attention would make the gate measure the turn cap rather than the evidence.

## 3. What friction becomes

v4's friction was over mechanism distinctness: is this leaf a different injury from that one? v5's friction is over **containment and identity**: does this grouping hold over these candidates, and is it the same grouping as that one? The five moves are preserved and re-read, not replaced.

| Move | v4 use | v5 re-read |
|---|---|---|
| `epistemic_flaw` | the claim misstates its source | the grouping statement does not say what the member claims it says |
| `historical_textual_case` | another passage attests the mechanism | the tradition divides the same material differently elsewhere |
| `domain_analogy` | a neighbouring domain's mechanism | a neighbouring domain's grouping shows this one is two groupings or one |
| `edge_case_stress_test` | a case the mechanism cannot cover | a candidate that fits the label but not the grouping |
| `taxonomic_split` | the leaf is two mechanisms | the grouping is two groupings, or one grouping is a member of the other |

Two gates need re-reading rather than rewriting. **G-D3** latches a premise of the containment argument, not a paraphrase of the grouping label — the label is the shared surface, so restating it is the easiest non-move. **G-D4's** banned opening is the cross-tradition overlap: "as R-02 also said, harm to the body" is the obvious opening on a grouping several members named, so the entry used must be a disagreement about containment or attestation.

A dissent now names the proposal it disputes (`proposal_ids`, settled 4). Its main use is the trace dispute: one member says the passage states the grouping, another says it only lists the members.

## 4. Dependency left open: Decision 1B, and the contradiction it carries

1B is not settled by the author, so the table is written on the primary branch and the fallback is stated. The branch changes three rows and no others.

**Recommendation: drop 1B from the pipeline; leave the vocabulary able to carry a non-attested node for a future run that needs one.**

1. **Top-down removes the need.** 1B existed because leaves were enumerated before any parent, so a parent had to be invented to hold them. In v5 a broader HarmCategory is proposed before the leaves it holds.
2. **Overlap is the new parent problem, and it is solved by merging two attested groupings, not by inventing a third.**
3. **It failed in the only run that used it:** two suggested nodes, both thin, no attested ones ([[Decisions_Log]], 2026-12-12).
4. **It carries the recorded contradiction.** `editorial_broader_harm_category_exemptions` exempts an editorial node from `authorFigure` and `verbOfInjury`. If every broader HarmCategory is now proposed by a member, the exemption has no node to apply to, and "every admitted concept carries `authorFigure` and `verbOfInjury`" can be made true without a carve-out.

**The contradiction has a second half, and it outlives 1B.** A grouping names no injury. `ho:verbOfInjury` is therefore not an *exemption* for an editorial node; it is a *definitional* point about any grouping. The spec should condition the obligation on the trace, not on `node_type`:

- `ho:verbOfInjury` is required where `trace_attests: instance`, and not required where `trace_attests: grouping`.
- `ho:authorFigure` is required of every attested concept, grouping or leaf. It is not required only of an editorial node, if 1B survives.

That is mechanical from a field stage 02 already writes, and it removes the moot exemption either way. `editorial_broader_harm_category_exemptions` would be replaced by `grouping_exemptions: ["ho:verbOfInjury"]`, plus `editorial_exemptions: ["ho:authorFigure"]` only on the fallback branch.

**If 1B is kept:** G-H4 survives and is dormant; an editorial grouping may be created only at admission, never at 02; it must carry a containment axis, a falsifier and a justification; and the exporter keeps `ho:nodeType`.

**If 1B is dropped:** `node_type` and `editorialBroaderHarmCategory` leave the schema, G-H4 and its checks are removed, and `check-hierarchy.ps1` loses that branch. The one ledger that carries the field (`ancient-council__2026-12-12-engagement-test-s1`) has it `null` on both records, so no run has ever created an editorial node and nothing in the vocabulary breaks.

## 5. Stage table

Reading: **Preserved** — the v4 rule survives, changed only where the row says so. **Replaced** — the rule's function survives under a new name or at a new locus. **Dropped** — the rule has no object in v5.

| v4 element | Status | v5 form | Why |
|---|---|---|---|
| `01-council-instantiator` | Preserved, one addition | Roster and budget gate unchanged. Each member gains `tradition_boundary`: what the persona may cite as its own. | Persona drift (R-10) is a stage-02 fault against a roster fact. Recorded at 01, it becomes mechanical at 02 (G-P1). |
| `02` Phase 1 — flat mechanism inventory | Preserved, moved to Pass B | `raw_inventory[]` keeps its v4 shape, without `candidate_parent_hints`. | The ≥2-mechanism rule and the anti-reductionist scope rule need a flat extraction before any grouping. Deleting it would let a grouping summarise, the failure the pipeline exists to prevent. |
| `02` — grouping inventory | New, Pass A | ≤5 grouping proposals per member; `trace_attests: grouping`; grouping statement; boundary; containment axis; `proposal_shortfall` when fewer. | The top-down product. Its trace is a passage that states a grouping, not one that names an injury. |
| `02` Phase 2 — projections | Dropped | Replaced by each member's opening turn in 02b. | Projections were discovery context for a deliberation that now opens on the proposal batch. Keeping both duplicates the opening. |
| `02` — hint capture | Replaced | `candidate_parent_hints` and `hint_rejections[]` removed. A member-named grouping becomes a grouping proposal; a leaf's tag becomes `proposed_broader_ids`. `check-hint-accounting.ps1` retired. | The hint channel's function is now the primary route. Promoted from a lead to a proposal, it cannot pass vacuously as G-H2 did on zero hints. |
| `02` — proposal round | New, Pass B | 3–5 leaf proposals per member, each tagged to a resolving grouping proposal id or explicitly `untagged` with a reason; `trace_attests: instance`; `harm_category_mechanism`; cites `inventory_id`s. | The 2026-12-12 "round proposal". It runs after Pass A so members can see the inventory: the one deliberate loss of independence. |
| `02` — Opening Share Rule (optional variant) | Replaced | Its two halves are now the stage's fixed structure: Pass A is the "one higher grouping", Pass B the three to five traced near-neighbours. There is nothing left to toggle. | The 2026-12-12 test failed the rule as an optional opening. As fixed structure the halves are separated and each is gated. This supersedes the design note's "kept as an optional, flagged variant". |
| `02b-deliberator` | Preserved, target changed | Same seed and rounds; G-D1 to G-D5, G-D7 and G-D8 keep their form. Unit of deliberation is a grouping and the candidates under it. `candidate_deltas[]` becomes `admission_recommendations[]` (proposed rename). | Settled items 3 and 4, plus the capacity finding: roughly 50 proposals cannot each get a turn; ~10 groupings can. |
| `03` Phase 0 — admission | New | Converts proposals into `concepts`; writes node verdicts and edge verdicts; writes `broader_ids` from attested tags. | The one `concepts` creator stays one creator (§1.3). |
| `03` — synthesis sweep | Dropped | No initial synthesis; the concept set is the admitted set. | The proposal round and admission are the synthesis. A sweep would re-enumerate what was just admitted. |
| `03` Phase C — realisation | Preserved | `new_concept`, `split` with a distinctness check, `absorb`; `realised_by`, `last_changed_pass`. `new_leaf` → `new_concept`. | Critique consequences still need a stage that owns `concepts` writes. The distinctness check closes gap 3.4. |
| `03` — 10% marginal discovery stop | Dropped | Enumeration stops at the proposal cap and 02b saturation. | It measured a sweep that no longer exists. |
| `03a-critic` | Preserved, coverage extended | Every admitted concept, groupings included. The five existing `critique_type` values suffice; only `misclassification.should_be`'s permitted values widen. Stop values enforced. | A grouping is a claim: it can be false, too broad, duplicated or a restatement. No new type is needed, which is a real simplification. |
| `03b-hierarchy` | Replaced in function, preserved as verifier | No parent proposal or justification. Verifies admitted edges, normalises redundant edges, writes `node_type` only if 1B survives. | Parents are decided at admission. Cycles are now a live risk, because members propose edges independently; v4's placement could not produce one. |
| `04-metadata-populator` | Preserved, obligations conditional | Full property set; `prov:wasDerivedFrom` to the proposal and its trace; boundary statement becomes the scope note; `verbOfInjury` required only where `trace_attests: instance`. | Admission is not metadata completion. 04 remains the only stage judged against the spec. |
| `05-exporter` | Preserved, one condition | Emits `skos:broader` only where the edge records `trace_attests: grouping` and an attested reading; reports groupings by attestation status. | The vocabulary must not assert an edge the record does not support. |

**What a member does with fewer than five groupings.** It records the shortfall and stops; the stage does not fail and the member is not re-offered.

```json
"proposal_shortfall": {
  "target": 5,
  "offered": 2,
  "reason": "The tradition transmits one division and treats the rest as commentary.",
  "stop_condition": "textual_provenance_fail"
}
```

`stop_condition` uses the three permitted values: `ontological_distinction_fail` when the tradition treats harm as unitary, `textual_provenance_fail` when the classification literature is not transmitted, `inter_council_saturation` when the member's groupings are already offered by another. Anti-Symmetry rule 2's re-offer bound stays in force, which is what stops the shortfall becoming pressure to pad. A member with zero groupings may still propose leaves in Pass B; they are `untagged` and become top HarmCategories with a justification, or are retagged to another member's grouping in deliberation.

**How a proposal is tagged, and what an untagged candidate is.** Tagging is by proposal id: `proposed_broader_ids: ["PROP-R01-01"]`, inside Pass A's batch or, in Pass B, to any member's grouping in the presented inventory. Multiple tags are allowed, and each edge is admitted separately (§1.1). An untagged candidate requires `untagged_reason` and is not dropped: it is admitted as a top HarmCategory with `top_concept_justification`, or retagged during deliberation. Pass A also allows intra-member nesting (a member's grouping under its own broader grouping); cross-member nesting happens in Pass B and deliberation, because Pass A is independent.

**Overlap.** Several members naming the same grouping is the expected case and is not restricted at stage 02 (the 2026-12-12 proposal, point 5). Admission resolves it three ways, all recorded:

- **merge** — one concept, `merged_from_proposal_ids[]`, both traces kept, and the merge states the axis on which they are the same;
- **sibling** — two concepts with a `related_ids` edge and a note saying why they are near but not identical;
- **distinct** — two concepts, with the note saying why they do not merge.

A merge that cannot name its axis is not a merge; it is a `duplicate` critique for 03a to resolve. This is where P7's locus axis stops being optional.

## 6. Gate table

| Gate | Status | What changes and why |
|---|---|---|
| 01 rejection gate | Preserved | Unchanged. `tradition_boundary` is a roster field, not a new rejection test. |
| 02: ≥2 mechanisms | Preserved (Pass B) | Same rule over leaf proposals; fewer requires the Textual Provenance reason, as in v4. |
| 02: no cross-examination, no tree | Preserved | Pass A is independent; Pass B is inventory-relative but writes no edges. |
| 02: no pre-prescribed counts | Preserved + shortfall record | Five is a cap, not a quota (settled 5). `proposal_shortfall` records fewer; no re-offer to fill it. |
| **G-P1** proposal validity | New | Minimum fields, a resolving `quote_record`, a permitted `trace_attests`, a source inside `tradition_boundary`. Failure is an in-place rejection, not a stage stop. |
| **G-P2** tag accounting | Replaces G-H2 | Every leaf proposal has a resolving tag or an explicit `untagged_reason`; every grouping proposal is used by an admitted concept or carries a rejection reason, at 02 or at admission. |
| G-D1 uptake | Preserved | A non-opening turn names `target_turn_id` and a steelman, now of a containment claim. |
| G-D2 no-repeat | Preserved | Unchanged. |
| G-D3 peripheral latching | Preserved, re-read | Latch a premise of the containment argument, not a paraphrase of the grouping label. |
| G-D4 anti-centroid | Preserved, re-read | The banned opening is the cross-tradition overlap; the entry used must be a containment or attestation disagreement. |
| G-D5 quorum | Preserved | Deep and single-round semantics unchanged, including the invented floors and their labels. |
| G-D7 dissent | Preserved, `proposal_ids` added | A dissent can name the proposal it disputes; the trace dispute is its main use. |
| G-D8 replay | Preserved | `trajectory_hash` present; field order updated to the new turn shape (settled 4). |
| G-D6 / P14 delta consumption | Replaced by G-A1 | Every admission recommendation has a disposition; "deferred" is still not a value. |
| P4 critique uptake (03) | Preserved | Unchanged. |
| G-C1 coverage | Preserved, extended | Every admitted concept including groupings; silence is not a pass. |
| G-C2 independence | Preserved | The critic's tradition differs from the concept's, which already excludes a grouping's proposer. |
| G-C3 uptake | Preserved | Steelman and response present. |
| G-C4 reasoned null | Preserved, values enforced | `textual_provenance_fail` is the natural null for a grouping the passage does not state. |
| G-C5 consequence closed | Preserved | Unchanged. |
| G-C6 null is not saturation | Preserved | Unchanged. |
| G-C7 located fault | Preserved, extended | The `faulted_quote` must appear in the concept's label, `source_text` or `neighbor_notes`; a grouping's statement is its `source_text`. |
| G-C8 type-specific evidence | Preserved, one addition | `misclassification.should_be` may name a grouping or top; `duplicate.duplicate_of` carries an overlap merge. |
| G-C9 consequences realised | Preserved | `new_leaf` → `new_concept` (settled 4). |
| G-C10 no stale critique | Preserved, more load | Every admitted concept is critiqued in the pass it is admitted; a pre-admission critique cannot exist. |
| G-H1 order | Preserved, re-read | Order is admission complete before verification, not leaves before placement. |
| G-H2 hint accounting | Dropped with the hint fields | Replaced by G-P2. |
| G-H3 placement | Replaced, moved to admission | Each concept has a resolving parent edge or a top HarmCategory justification written at admission; 03b re-checks. |
| G-H4 1B guards | Dropped if 1B is dropped; dormant if kept | §4. |
| G-H5 attested citation | Preserved, retargeted | The mechanical half of G-A2; runs at 03b on admitted edges. |
| G-H6 acyclic and resolving | Preserved, now load-bearing | Independent proposals can produce a cycle or a self-tag; v4's placement could not. |
| **G-A1** admission coverage | New | Every valid proposal in a presented batch has exactly one disposition; a batch verdict lists the ids it dispositions. An unread grouping fails the gate and forces another round. |
| **G-A2** grouping statement gate | New — the gate the proposal turns on | A non-editorial `skos:broader` edge requires `trace_attests: grouping`, a grouping statement, and a recorded reading by a member other than the proposer. |
| **G-A3** admitted concept provenance | New | `admitted_from_proposal_id`, source member and text, a grouping statement on a grouping, an instance trace on a leaf. |

## 7. The gate the proposal turns on: G-A2, the Grouping Statement Gate

**G-A2 replaces the leaf-level source check for a broader HarmCategory.** Where v4 asked "does this leaf carry a source", v5 asks "does this edge carry a statement that the grouping holds". A grouping without a grouping statement may not carry a `skos:broader` edge as if attested.

The check, in order:

1. The child concept names the grouping concept in `broader_ids`, and the edge has an `edge_decision`.
2. The grouping carries `trace_attests: "grouping"`, a `source_text` and the `quote_record` carried from its proposal.
3. At least one `trace_reading` for the **grouping proposal** has `verdict: "attested"` and a `reading_member_id` different from the grouping's `source_member_id`.
4. The admission record cites that reading id.
5. Mechanical, scriptable: `source_member_id` resolves in the roster; the quote resolves verbatim in its recorded source, using the same whitespace-normalised comparison the v4 hint checker used; the reading member differs from the proposer; the reading predates the admission record.

The reading itself is recorded, not judged mechanically:

```json
{
  "reading_id": "TR-04",
  "proposal_id": "PROP-R03-02",
  "reading_member_id": "R-01",
  "verdict": "attested",
  "note": "The passage states the division; it does not merely list the members.",
  "turn_id": "T-12"
}
```

**What the gate does and does not do.** It checks that a reading exists, is by someone other than the proposer, and is recorded before the edge. It does not decide whether the reading is right; that stays manual, exactly as G-H5's reading stayed manual. What it fixes is the v4 hole: a citation could resolve while attesting nothing, and the gate passed.

**Failure.** On the primary branch the grouping is not admitted, and its children find another grouping or go top. On the 1B branch the edge may be written only with `node_type: editorialBroaderHarmCategory`, a falsifier and a justification. That is the whole fork, in one gate.

**No new export predicates.** `proposal_*`, `trace_attests`, `trace_readings` and `admission` are ledger-only, like turns and deltas. The export surface changes in one condition on `skos:broader`, not in its vocabulary.

## 8. What this table does not settle

- **Decision 1B.** Recommended dropped (§4); the author has not said so.
- **P7's containment axis.** Now required per grouping and used to resolve overlap, but the axis vocabulary (`mechanism`, `locus`, `remedy`) is still the proposal it was in [[Design Note - Dialog and Enumeration Mechanics (decided)]], not a settled decision.
- **Rule 4's placement.** Recommended: move it out of "Core V5 Rules (apply to all stages)" into its own section, and drop "apply to all stages" from its heading, because the heading asserts the universality the rule denies. One-line edit; it does not touch the table. Awaiting the author.
- **The test corpus** (design note §5.2) and **the matched rerun** (§5.3). Unchanged.
- **Source-grounded terms** (§5.4). Unchanged; the grouping layer makes it sharper, because a grouping label is exactly where an imported term would hide.
- **Naming.** `02-domain-enumerator` now enumerates groupings and proposals; a rename is cosmetic and deliberately not proposed. `concepts.status` still reads `enumerated_unmerged`, a v4 name; `admitted_metadata_pending` would be honest, at the cost of touching fixtures.

## 9. Implementation order, if the table is accepted

Each step is one `CHANGELOG.md` edit in the v5 copy, in this order, because later steps read earlier fields.

1. **Schema.** Add `concept_proposals[]`, `proposal_batches[]`, `trace_readings[]`, `admission[]` (each record carrying `edge_decisions[]`), `rejection_summary`; add `turns[].batch_id`, `target_proposal_ids[]`, `grounded_in_proposal_ids[]`, `batch_outcome`, `proposal_ids` on dissents; remove `candidate_parent_hints`, `hint_rejections[]`, `origin_hint_ids`; `new_leaf` → `new_concept`.
2. **Module 02.** Pass A and Pass B, the shortfall record, the `tradition_boundary` check.
3. **Module 02b.** Grouping-level anchoring, the re-read gates, `admission_recommendations[]`.
4. **Module 03.** Phase 0 admission, the one-way boundary to realisation, the distinctness check on a split.
5. **Module 03b.** Verification only; remove the parent-proposal step; add redundant-edge normalisation; remove G-H4 and the `node_type` field if 1B goes.
6. **Modules 04 and 05, and the spec.** `verbOfInjury` conditioned on `trace_attests`; boundary statement to scope note; the exporter's one condition.
7. **Scripts and fixtures.** `check-proposals.ps1` (G-P1, G-P2) and `check-admission.ps1` (G-A1, G-A3); extend `check-hierarchy.ps1`; retire `check-hint-accounting.ps1`; new fixtures for a cycle, an untraced grouping, an untagged leaf, a merge and an unread grouping.

Nothing above is done. The next session starts at step 1 only if the author accepts §5 and §6.

## 10. What was not done

No skill file, schema or script was edited in this pass. The table is design. The three verdicts in §1 are recorded in the handoff as settled; the table is a proposal until the author accepts it.
