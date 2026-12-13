---
type: session
status: settled
created: 2026-12-13
session_date: "2026-12-13"
participants: [Author, "Copilot: opencode/big-pickle"]
workstream: Harm Ontology / pipeline v5 (top-down, settlement and stage table)
tags: [session, pipeline-v5, top-down, settlement, stage-table, admission]
related:
  - "[[Design Note - Pipeline v5 - Top-Down Stage Table]]"
  - "[[Design Note - Pipeline v5 - Module Function Brief]]"
  - "[[Handoff - Pipeline v5 Top-Down Proposal]]"
  - "[[Session - 2026-12-12 Pipeline v5 Proposal (Top-Down Tradition-Attested Classes)]]"
  - "[[Design Note - Pipeline v5 - Design Process and Test Results]]"
  - "[[Design Note - Dialog and Enumeration Mechanics (decided)]]"
---

# Session: Pipeline v5 top-down settlement and stage table

## Instruction

> Read the handoff. Continue from the Settlement so far: settle the untraced-proposal and proposal-grade-field verdicts if not already confirmed, then the disposition locus, then build the stage-by-stage table.

## Summary

The handoff's two "agreed in principle" items were confirmed as verdicts, the disposition locus was settled, and the v4 stage and gate set was mapped to the top-down order. The full reasoning, the table and the record shapes are in [[Design Note - Pipeline v5 - Top-Down Stage Table]]. This note is the short record.

## Settled

1. **Untraced proposals are rejected in place** — confirmed, with one distinction: a proposal whose own trace fails is rejected; a proposal whose own trace holds but whose tag fails is admitted and the **edge** is rejected. Stage 02 may reject a malformed proposal; only admission may reject a well-formed one. This is why the rule does not breach settled rule 3.
2. **Proposal-grade fields at stage 02, full obligations at 04** — confirmed. A proposal carries label, gloss, proposed broader ids, trace, quote record, boundary statement and containment axis. The property spec's cardinality and word budgets are 04's alone.
3. **Disposition locus: 03 Phase 0, not a separate stage.** One creator for the admitted set (v4 split it: 03 made leaves, 03b made inferred parents), admission followed immediately by critique coverage, a gate boundary kept by ordering, and a one-way rule between admission and realisation.

## Proposed, awaiting the author

- The **stage table** and **gate table** (§5 and §6 of the design note). Fifteen stage rows, thirty gate rows, and three new gate IDs: G-P1 proposal validity, G-P2 tag accounting, G-A1 admission coverage, G-A2 the Grouping Statement Gate, G-A3 admitted concept provenance.
- **G-A2** is the named replacement for the leaf-level source check on a broader HarmCategory.
- **Decision 1B dropped** from the pipeline, with the fallback and its three affected rows stated. If kept, G-H4 survives and is dormant.
- **The `verbOfInjury` contradiction resolved by condition on `trace_attests`**, not by an exemption on node type.
- **Rule 4 moved** out of "Core V5 Rules (apply to all stages)" into its own section.
- **The module function brief** ([[Design Note - Pipeline v5 - Module Function Brief]]): eight modules, purpose / rationale / mechanics, 02's four-step deliberative sequence, and the gates whose function v5 changes. No new decision; it restates the table in module order and is what the rewrites will be written from. Added with it: `harm_mechanism` and `domain_of_impact` on the proposal record, and an Opening Share row in the stage table (its two halves are Pass A and Pass B, fixed structure rather than a switch).

## Not settled

- Decision 1B (recommendation only).
- P7's containment axis vocabulary, now required per grouping.
- The test corpus and the matched rerun.
- Source-grounded terms.
- Stage 02's name and the `concepts.status` enum.

## Next

The author accepts or amends §5 and §6 of the stage table and the module brief, which take one verdict. If accepted, implementation starts at schema (design note §9, step 1), one changelog edit at a time. No skill file, schema or script was touched in this session.
