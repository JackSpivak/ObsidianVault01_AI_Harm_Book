# Module 02a: Polarity Classifier (v5.1, stage 02, between scan and organizing_capacity)

Runs after the scan (02) has recorded `raw_inventory[]` rows with `scan_schema_version: v5.1`, and before any `organizing_capacity` is accepted. Terms are defined in SKILL 2b and are referenced here by name only.

## Inputs
- v5.1 inventory rows from `raw_inventory[]` (or the scratch inventory file).
- The lexicon in SKILL 2b (setback terms, value terms, remedy terms). The lexicon is read from the script, not retyped.

## Step 1 - Lexical flags (mechanical, script)
Run `scripts/classify-lexical-flags.ps1` on the inventory. For each row it writes `setback_present`, `value_present`, `remedy_marker` (yes/no) from the SKILL 2b lexicon, matched against `excerpt_or_passage_pointer` (or `note` when the excerpt is empty). Flags are never typed by hand. Rows are not re-judged in this step.

## Step 2 - Polarity (mechanical, unless the trigger applies)
- If NOT (`setback_present=yes` AND `remedy_marker=yes`): set `polarity` mechanically.
  - `setback_present=yes` and `remedy_marker=no` -> `polarity: setback`.
  - `setback_present=no` -> `polarity: neutral`.
- If the trigger applies (`setback_present=yes` AND `remedy_marker=yes`): polarity is judged in Step 3.

## Step 3 - Polarity judgement (trigger rows only; fixed-prompt subagent)
Only rows meeting the trigger are sent. The subagent receives the row's `excerpt_or_passage_pointer` (or `note` if empty), the three flags, and the fixed question: "What is the net effect of this clause on the valued target, after resolving the operators? Answer `setback` (the clause describes harm to a valued target), `prevention_goal` (the clause states an aim to reduce, prevent or avoid a harm), or `neutral`. Give the operator chain, e.g. `reduce o (disaster risk, losses in lives) -> prevention_goal`." It must return `polarity` and `polarity_chain` only. It must not change the excerpt, the flags, or any other field.

Agreement check: the same trigger rows are judged by two independent subagent runs. Rows where the two runs disagree are recorded as `polarity_disagreement: true` with both answers and are NOT silently resolved; they are listed for review in the stage summary.

## Step 4 - Write back
Write `polarity`, `polarity_chain` (required whenever Step 3 ran), and `polarity_disagreement` (when applicable) to each row. Do not modify `organizing_capacity` in this module; it is set afterwards under SKILL 2b, using the capacity precondition (`value_present=yes` AND `polarity=setback`).

## Gate (G-P1b)
- Every v5.1 row has all three flags (`yes`/`no`) and a `polarity` value.
- Every row with `setback_present=yes` AND `remedy_marker=yes` has a non-empty `polarity_chain`.
- Every row's flags match `classify-lexical-flags.ps1` output (recompute and compare; a mismatch fails).
- No `organizing_capacity: yes` row fails the capacity precondition.
- Disagreements are counted and reported, not hidden.

## Outputs
Updated `raw_inventory[]` rows; a stage summary with counts (by flag, by polarity, trigger count, disagreement count). Record `02a-polarity-classifier` in `ledger.completed_stages` only when G-P1b passes.
