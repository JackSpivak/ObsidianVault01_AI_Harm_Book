# Module 03a: Critic (V5)

## Objective
Produce a reasoned critique of every concept in the tree, so that each concept has been challenged by a member other than the one that built it. This stage owns Phase C of stage 03 (the P4 uptake sweeps). It does not build the tree and does not place concepts.

It runs after `03-perspective-iterator` and before `03b-hierarchy`. Reason: a critique can add, split or absorb a leaf. Running the critic before placement means 03b places the final leaf set once.

It is not a one-shot gate. Stage 03 invokes it in Phase C and returns to realise its consequences; the pair repeats until a pass produces nothing to realise (see `03-perspective-iterator`, Phase C). G-C9 and G-C10 police that loop from this side: nothing is left unrealised, and nothing is left critiqued against old wording.

The stage is owned by [[Design Note - Dialog and Enumeration Mechanics (decided)]] §3b (author-confirmed 2026-12-11).

## Core rules (must hold)

- **Independence.** The critic is a seated council member, never the synthesiser. A critic may not critique a concept whose tradition is its own (the critic's tradition must differ from the concept's `tradition`).
- **P4 uptake.** A critic may not dismiss or revise a concept by label alone. Every critique names the target concept, steelmans its mechanism and provenance, and then states one specific failure.
- **A null is a reasoned outcome, not a default.** A critique that changes nothing must say so with a stop-condition and a reason. Silence is never a null.
- **A null is not saturation.** A reasoned null means one concept survived one challenge. It is recorded per concept and does not by itself mark a pass as saturated. Saturation is measured separately (Phase E of stage 03).
- **No tree writes.** This stage writes critiques and their consequences. Adding a leaf or a split is a consequence recorded here, realised as a concept by the stage that owns it.
- **Locate the fault.** A critique must quote the concept wording it faults, in `faulted_quote`, and that wording must actually appear in the concept. A critique of wording the concept does not contain is not a critique, however well formed it reads. This rule exists because six critiques in the engagement test run faulted definitions their concepts did not have, and every structural gate passed them.
- **Type and consequence must fit.** The type names what kind of fault was found and the consequence names what follows. A `duplicate` finding needs a named concept it duplicates and leads to `absorb` or `split`; a `misclassification` finding names the category used and the category it belongs to. A type asserted without its evidence is a label, and labels are what P4 forbids.
- **A pass with no nulls is flagged for review.** Not failed: a pass can legitimately find a fault in every concept. But a critic that never lets a concept stand is not discriminating, and a batch written in one sitting is the likeliest place for that to go unnoticed. The checker prints the flag and the exit code is unchanged.

## Input
- `ledger.concepts` (complete for this pass; the critic reads them)
- `ledger.raw_inventory` (for `source_text` and `inventory_id`, the textual anchor a critique must respect)
- `ledger.roster` (the critics; each member's `tradition` and `archetype`)
- `ledger.admission_recommendations[]` and `ledger.dissents[]` (read-only context; disposed by 03)

## Critique record

Each critique is one entry in `ledger.critiques[]`:

| Field | Required | Content |
|---|---|---|
| `critique_id` | yes | Stable id, e.g. `CR-001`. |
| `target_concept_id` | yes | The concept criticised. |
| `critic_member_id` | yes | A roster member id. Must not be the concept's own tradition (independence). |
| `steelman` | yes | The strongest version of the concept's mechanism and provenance, grounded in its `source_text`. |
| `critique_type` | yes | One of `omission`, `misclassification`, `over_abstraction`, `scope_collapse`, `duplicate`. |
| `response` | yes | The specific omission, misclassification, abstraction, collapse or duplication. |
| `faulted_quote` | yes | The concept wording the critique faults, copied verbatim from the target's `harm_category_mechanism`, `source_text` or `neighbor_notes`. Enforced by G-C7. |
| `duplicate_of` | required if `critique_type` is `duplicate` | The existing concept id this concept duplicates. Enforced by G-C8. |
| `misclassified_as` | required if `critique_type` is `misclassification` | The category the concept currently uses. Enforced by G-C8. |
| `should_be` | required if `critique_type` is `misclassification` | The category the concept belongs under. Enforced by G-C8. |
| `collapsed_scopes` | required if `critique_type` is `scope_collapse` | Two or more scopes the concept is said to collapse into one. Enforced by G-C8. |
| `consequence` | yes | One of `new_concept`, `split`, `absorb`, `no_change`, `dissent`. |
| `stop_condition` | required if `consequence` is `no_change` | One of `ontological_distinction_fail`, `textual_provenance_fail`, `inter_council_saturation`. |
| `reason` | required if `consequence` is `no_change` | Why the critique changes nothing, recorded in the concept's `neighbor_notes` as well. |
| `pass_number` | yes | The critique pass this record belongs to. Stage 03 reads it for G-C10. |
| `split_form` | required if `consequence` is `split` | `two_concepts` (target held two mechanisms; narrow it and create siblings) or `restatement` (the parts are stages of one mechanism, or one part is an existing concept; rewrite the target only). |
| `realised_by` | written by stage 03 | Concept ids that realise the consequence. Required (and only permitted) for `new_concept`, `split` and `absorb`. G-C9 checks it. |

## Procedure

### Step 1 — Assign critics
For each concept, select a critic from the roster by seeded choice, `(run_seed, round, roster_index)` on the critique pass, excluding any member whose tradition matches the concept's `tradition`. Log the derivation on the critique record.

No member critiques more than three concepts in one pass; a fourth assignment is reassigned by the same seeded order to the next eligible member, exactly as an over-cap engagement turn is reassigned in 02b. The cap is procedural, not a gate: a finished ledger whose load exceeds three means the rule was not applied.

### Step 2 — Steelman before critiquing
Write the `steelman` first, from the concept's own `source_text` and `harm_category_mechanism`. If the steelman cannot be grounded in the source text, the concept has a `textual_provenance_fail` and is not critiqued on mechanism. Record that as the critique's `stop_condition`.

### Step 3 — Critique
Read the concept text and copy the exact wording the critique faults into `faulted_quote` before writing the response. If the fault cannot be anchored to wording the concept actually contains, the critique is aimed at the wrong thing: either the concept already excludes it, or the fault belongs to a concept the tree lacks. Both are recorded as their own outcome, not as a fault in this concept.
Then name one specific failure of the type the critic chooses, and supply that type's evidence field (`duplicate_of`, or `misclassified_as` + `should_be`, or `collapsed_scopes`). A critique that names no specific step, or that repeats the concept's own label back as the failure, is not a critique and must be redone.

### Step 4 — Consequence
- `new_concept`: the critique reveals a distinct mechanism the tree lacks. Record the proposed concept; stage 03 Phase C creates it only when backed by an admitted proposal/trace basis.
- `split`: the concept holds two mechanisms. Record the proposed division and the `split_form` (`two_concepts` or `restatement`); stage 03 Phase C realises it.
- `absorb`: the concept duplicates another. Record which concept absorbs it; stage 03 Phase C merges it.
- `no_change`: the concept survives. Requires `stop_condition` and `reason`.
- `dissent`: the critic holds that the concept is wrong and no consequence resolves it. Record a `dissents[]` entry.

This stage records consequences; it never writes them into the tree. Stage 03 Phase C owns `realised_by` and `last_changed_pass`, and the pair iterates until a pass produces nothing to realise. G-C9 and G-C10 fail a ledger where that loop did not close.

## Gates

**G-C1 — Coverage.** Every concept in `ledger.concepts` has at least one critique. A concept with none fails the gate. Silence is not a pass.

**G-C2 — Independence.** No critique's `critic_member_id` shares the concept's `tradition`.

**G-C3 — P4 uptake.** Every critique has a non-empty `steelman` and a non-empty `response`, and `critique_type` is one of the five permitted values.

**G-C4 — Reasoned null.** Every `no_change` consequence has a `stop_condition` from the permitted list and a non-empty `reason`. A null with no stop-condition, or with a stop-condition not in the list, fails.

**G-C5 — Consequence closed.** Every `consequence` is one of the five permitted values. No other outcome exists.

**G-C6 — Null is not saturation.** The gate result must not describe a pass in which every critique is a null as saturated. A pass made only of reasoned nulls is recorded with `saturation_reached: false` and a note that it does not establish completeness.

**G-C7 — Located fault.** Every critique has a non-empty `faulted_quote`, and that quote appears in the target concept's `harm_category_mechanism`, `source_text` or `neighbor_notes` (case-insensitive, whitespace normalised). A quote of wording the concept does not contain fails: the critique is then faulting a definition of its own making.

**G-C8 — Type-specific evidence.** `duplicate` names a `duplicate_of` concept that exists and is not the target; `misclassification` names both `misclassified_as` and `should_be`; `scope_collapse` names at least two `collapsed_scopes`. In addition the consequence must be permitted for the type: `omission` -> `new_concept` or `split`; `misclassification` -> `split`; `over_abstraction` -> `split`; `scope_collapse` -> `split` or `new_concept`; `duplicate` → `absorb` or `split`. `no_change` and `dissent` are permitted with every type, since a critique may be answered or held without a change.

**Review flag (not a gate).** Where a pass contains no `no_change` critique, the checker prints `REVIEW: no concept survived a critique this pass`. The exit code is unaffected. The flag records the pattern, not a rule violation.

**G-C9 — Consequences realised.** Every critique with consequence `new_concept`, `split` or `absorb` has a non-empty `realised_by`, and every id it names exists in `ledger.concepts`. `new_concept` and `absorb` name exactly one concept and it is not the target; a `split` with `split_form: two_concepts` names the target plus at least one other; a `split` with `split_form: restatement` names the target alone. Critiques with `no_change` or `dissent` carry no `realised_by`, since nothing was realised. This is the gate that stops a critic from recording a revision and leaving the tree untouched.

**G-C10 — No stale critique.** For every concept, `last_changed_pass` must not exceed the highest `pass_number` among the critiques that target it. A concept that was created, split, absorbed or rewritten after its critique must be critiqued again before the tree is placed. Without this, a critic pass can survive a rewrite of the very concepts it examined.

## Gate enforcement
Run `scripts/check-critiques.ps1 <run_id>.ledger.json`. Advance `ledger.active_stage` to `03b-hierarchy` only on exit 0, with no unresolved review flag recorded against the pass.

## Ledger output
Write `ledger.critiques[]` and any `dissents[]` entries. Record `03a-critic` in `ledger.completed_stages`. Set `ledger.active_stage` to `"03b-hierarchy"` only when G-C1 to G-C10 pass. Do not write `ledger.concepts` except to record a `neighbor_notes` rationale for a null; realisation of consequences is written by stage 03 (Phase C), which also owns `realised_by` and `last_changed_pass`.

## What this stage does not do
- It does not realise new concepts itself. A `new_concept` consequence is recorded for stage 03 to act on, and stage 03 reports whether it was realised.
- It does not place concepts in the hierarchy. That is 03b.
- It does not judge whether a critique is correct in the abstract. It checks the structure of the record and the null rule.
