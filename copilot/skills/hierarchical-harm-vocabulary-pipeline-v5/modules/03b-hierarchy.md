# Module 03b: Hierarchy (V5)

## Objective
Assign the hierarchy after every leaf exists. This stage reads the completed concept set, proposes genus nodes, writes `broader_ids`, and runs the placement gate. It is the only stage that asserts `skos:broader`. Placement is judged against the full set of leaves, so no parent is chosen before the evidence for it exists.

The stage is owned by [[Decisions_Log]] 2026-12-11 Decision 3B (and its amendment). Stage 03 stays synthesis-only; placement does not belong there.

## Core rules (must hold)

- **Order is required.** This stage runs only after `03-perspective-iterator` has completed and every leaf is in `ledger.concepts`. It never adds a leaf. If a leaf is missing, stop and return to 03.
- **Hints are consumed, never ignored.** Every hint recorded in `raw_inventory[].candidate_parent_hints` must end in exactly one of two states: adopted (its `hint_id` appears in some concept's `origin_hint_ids`), or rejected (a rejection record names it with a reason). A hint in neither state fails the gate. This is requirement 5 of Decision 3B, and it is checked mechanically in G-H2.
- **Hints are leads, not conclusions.** A hint proposes a grouping. It does not establish one. Adopting a hint requires the same justification as any suggested parent.
- **Suggested parents follow Decision 1B.** A parent that no tradition names is `ho:nodeType` = `editorialBroaderHarmCategory`, must carry `ho:topConceptJustification` (basis for the grouping), and must state a falsifier (what would show the grouping wrong). It is exempt from `ho:authorFigure` and `ho:verbOfInjury`, and its `skos:prefLabel` is a coined grouping name.
- **Attested parents need a traceable source.** A parent that a tradition names must cite the member and the text that names it.
- **Strict placement, loose hints.** The placement gate is strict. The hint gate, at stage 02, is loose. Do not tighten the hint gate here; a missed hint is lost signal, and the remedy for a weak hint is rejection at this stage, not silent omission.
- **Rejection is a reason, not a deletion.** A rejected hint remains in the ledger with its reason.
- **No prose generation.** This stage writes structural assertions and justifications only. Word budgets for `ho:topConceptJustification` and `skos:note` follow `concept-property-spec.json`.

## Input
- `ledger.concepts` (complete; read-only except for `broader_ids`, `narrower_ids`, `origin_hint_ids`, `node_type`, `top_concept_justification`, and any new suggested parent records)
- `ledger.raw_inventory` (read for `candidate_parent_hints`, `source_text`, `tradition`, `archetype`)
- `ledger.roster` (read for member ids, used to validate `source_member_id` and attested-parent citations)
- `ledger.turns` and `ledger.dissents` (read for any grouping a member named in deliberation; a grouping named there is a further lead to be considered, not discarded)

## Procedure

### Step 1 — Load every hint as an unverified lead
Collect every `candidate_parent_hints` entry from `raw_inventory`. Assign each its `hint_id` (already set at stage 02). Build the hint register: `hint_id`, `hint_text`, `source_member_id`, `basis`, and the inventory ids it was recorded on. Do not reorder or merge hints at this step.

### Step 2 — Test each hint for placement
For each hint, decide one of:
- **Adopt:** a parent node will carry this grouping. Proceed to Step 3.
- **Reject:** the grouping does not hold over the concept set, or is already covered by an existing parent. Record the reason (see Rejection record below).

A hint may be adopted into an existing parent that a different hint produced. Record every `hint_id` that contributed to a parent.

### Step 3 — Propose and justify a parent
For each adopted grouping:
1. Determine the children: the concepts the grouping would govern. The grouping must hold over those children; a child that does not fit is not a child.
2. Decide attested or suggested. Attested: a tradition names this grouping, and the citation is recorded in `source_member_id` (a `ledger.roster[].id`) and `source_text` (the passage that names it). Suggested: no tradition names it; apply the Decision 1B guards.
3. Write `ho:topConceptJustification` (for a top-level parent) and `skos:note` (for the parent's rationale) within budget.
4. Create or update the parent concept. Set `broader_ids` on each child to the parent id, and `narrower_ids` on the parent. Set `origin_hint_ids` on each child that was placed under it because of a hint, listing the contributing `hint_id` values.

Shape and ids follow the existing concept conventions in `ledger-schema.json`. Do not write `skos:broader` or `skos:narrower` directly; the exporter derives them from `broader_ids` and `narrower_ids`.

### Step 4 — Placement gate for every concept
Every concept must end in one of two states:
- **Placed:** `broader_ids` is non-empty and each parent exists in `concepts`.
- **Top-level with a recorded reason:** `broader_ids` is empty and a `top_concept_justification` states why no parent was adopted, which candidate parents were tested, and why each failed containment.

An unplaced concept with no justification fails G-H3.

### Step 5 — Write rejection records
For each rejected hint, write a rejection record to the ledger. Shape: `{ hint_id, reason }`. The reason states which test the grouping failed: no children fit, a child contradicts it, or an existing parent already covers it. A bare "not needed" is not a reason.

## Gates

**G-H1 — Order.** Every leaf the stage would place exists in `ledger.concepts` and the 03 stage is recorded as completed. Fail if any concept is missing or 03 is incomplete.

**Entry point (the only call).** Run `scripts/run-03b-gates.ps1 <run_id>.ledger.json`. It runs G-H2, G-H3, G-H5 and G-H6 and prints a per-gate table. Advance only on exit 0. Do not call the individual check scripts from the orchestrator; they are the implementations the runner calls. A passing run is not full 03b clearance: G-H1 and G-H4 remain manual.

**G-H2 — Hint accounting (mechanical, implemented).** Checked by `scripts/check-hint-accounting.ps1`, invoked through the runner. The script checks that every `hint_id` in `raw_inventory[].candidate_parent_hints` appears in a concept's `origin_hint_ids` or in `hint_rejections` with a non-empty reason; that no `origin_hint_ids` entry dangles; and that no `hint_id` is registered twice. It exits 1 and names each problem on failure, and 2 if the ledger cannot be read. The script judges accounting only, not the quality of a hint. Hand-checking G-H2 is not a substitute for running it.

**G-H3 — Placement (mechanical, implemented with G-H6).** Every concept is either placed (non-empty, resolving `broader_ids`) or top-level with a non-empty `top_concept_justification`. Fail on any concept with neither. Run `scripts/check-hierarchy.ps1 <run_id>.ledger.json` and do not advance unless it exits 0. The script checks placement and resolution only; the quality of a justification is for G-H4 and review.

**G-H4 — Suggested-node guards (Decision 1B).** Every concept with `node_type` = `editorialBroaderHarmCategory` has a non-empty `top_concept_justification` and a stated falsifier, and no `ho:authorFigure` or `ho:verbOfInjury` is required of it. Fail on a suggested node missing any of these. A suggested node without the `editorialBroaderHarmCategory` flag is a failure, not an attested node.

**G-H5 — Citation of attested parents (mechanical, implemented with G-H3/G-H6).** Every parent not flagged `editorialBroaderHarmCategory` cites a `source_member_id` present in `ledger.roster[].id` and a non-empty `source_text`. A parent is any concept that another concept names in `broader_ids`. Checked by the same `scripts/check-hierarchy.ps1` run that checks G-H3 and G-H6. The gate checks that a citation exists and resolves, not that the cited passage names the grouping; that reading stays manual.

**G-H6 — Acyclic and resolving (mechanical, implemented with G-H3).** `broader_ids` resolves to existing concept ids, and the parent relation has no cycle; a self-loop counts as a cycle. Checked by the same `scripts/check-hierarchy.ps1` run as G-H3.

## Ledger output
Write to `ledger.concepts`: `broader_ids`, `narrower_ids`, `origin_hint_ids`, `source_member_id`, `node_type`, `top_concept_justification`, and any new suggested parent concepts. Write `ledger.hint_rejections[]` with the rejection records. Record `03b-hierarchy` in `ledger.completed_stages`; set `ledger.active_stage` to `"04-metadata-populator"` only when G-H1 to G-H6 all pass.

If any gate fails, do not advance. Report the failing gate and the specific ids.

## What this stage does not do
- It does not populate prose properties (`skos:definition`, `skos:note`, and the rest). That is stage 04.
- It does not export. That is stage 05.
- It does not decide whether a suggested grouping is correct in the abstract. It decides whether this concept set supports it, under the 1B guards.
