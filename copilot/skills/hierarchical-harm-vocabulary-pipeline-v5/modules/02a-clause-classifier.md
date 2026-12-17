# Module 02a: Clause Classifier (v5.1, stage 02, between scan and organizing_capacity)

Runs after the scan (02) has recorded `raw_inventory[]` rows with `scan_schema_version: v5.1`, and before any `organizing_capacity` is accepted. Terms are defined in SKILL 2b and are referenced here by name only.

## Inputs
- v5.1 inventory rows from `raw_inventory[]` (or the scratch inventory file).
- The lexicon in SKILL 2b (setback terms, value terms, remedy terms). The lexicon is read from the script, not retyped.

## Step 1 - Lexical flags (mechanical, script)
Run `scripts/classify-lexical-flags.ps1` on the inventory. For each row it writes `setback_present`, `value_present`, `remedy_marker` (yes/no) from the SKILL 2b lexicon, matched against `excerpt_or_passage_pointer` (or `note` when the excerpt is empty). Flags are never typed by hand. Rows are not re-judged in this step.

## Step 2 - Clause function (mechanical, unless the trigger applies)
- If NOT (`setback_present=yes` AND `remedy_marker=yes`): set `clause_function` mechanically.
  - `setback_present=yes` and `remedy_marker=no` -> `clause_function: harm_occurring`.
  - `setback_present=no` -> `clause_function: no_harm_claim`.
- If the trigger applies (`setback_present=yes` AND `remedy_marker=yes`): clause_function is judged in Step 3.

## Step 3 - Clause function and framing judgement (fixed-prompt subagents)
Only rows meeting the trigger are sent. The subagent receives the row's `excerpt_or_passage_pointer` (or `note` if empty), the three flags, and the fixed question: "What is the net effect of this clause on the valued target, after resolving the operators? Answer `harm_occurring` (the clause describes harm to a valued target), `harm_prevention_aim` (the clause states an aim to reduce, prevent or avoid a harm), or `no_harm_claim`. Give the operator chain, e.g. `reduce o (disaster risk, losses in lives) -> prevention_goal`." It must return `clause_function` and `clause_chain` only. It must not change the excerpt, the flags, or any other field.

For framing and clause-function judgement, always include surrounding context from the same `source_file`: at least one sentence (or equivalent paragraph/list item) before and one after the target, when present. A target sentence is never judged alone. This is mandatory, not a fallback for unclear rows. If the target is at a source boundary, include the available side and mark the missing side `NONE` (not an error). If neither side exists and the target cannot be framed alone, return `unclear` with `framing_reason: insufficient_context`. Judge the target statement only; do not classify the context.

Agreement check: the same trigger rows are judged by two independent subagent runs. Rows where the two runs disagree are recorded as `clause_disagreement: true` with both answers and are NOT silently resolved; they are listed for review in the stage summary.

## Step 4 - Write back
Write `clause_function`, `clause_chain` (required whenever Step 3 ran), and `clause_disagreement` (when applicable) to each row. Do not modify `organizing_capacity` in this module; it is set afterwards under SKILL 2b, using the capacity precondition (`value_present=yes` AND `clause_function=harm_occurring`).

## Gate (G-P1b)
- Every v5.1 row has all three flags (`yes`/`no`) and a `clause_function` value.
- Every row with `setback_present=yes` AND `remedy_marker=yes` has a non-empty `clause_chain`.
- Every row's flags match `classify-lexical-flags.ps1` output (recompute and compare; a mismatch fails).
- No `organizing_capacity: yes` row fails the capacity precondition.
- Disagreements are counted and reported, not hidden.

## Outputs
Updated `raw_inventory[]` rows; a stage summary with counts (by flag, by clause_function, trigger count, disagreement count). Record `02a-clause_function-classifier` in `ledger.completed_stages` only when G-P1b passes.

## Axis judgement (fixed-prompt subagents)

For rows that need axis assignment/review (including `organizing_capacity=yes` rows missing axis), run `prompts/v51-axis-subagent.md` twice independently with the same mandatory context window. The subagent returns `axis`, `axis_reason`, and `harm_statement_check` only.

- `axis` uses SKILL 2b values exactly: `target|mechanism|bearer_scope|culpability|norm_source|process|other`.
- `harm_statement_check=borderline_driver` means the row reads mainly as a risk driver/mechanism/rationale rather than a harm occurrence, even if lexical/mechanical flags passed. Such rows must not be silently kept as `organizing_capacity=yes`; record the check and route for review/demotion by the packaged precondition.
- Agreement: same two-run rule as framing/clause. Disagreements recorded with both answers; no silent resolution.

## Batching and merge
Judgement steps run under `batch_contract` (SKILL): 25 rows per batch, each batch count-checked before the next. Merges follow the contract's merge rule: apply only new fields to the latest verified artefact, keyed by inventory_id, with a row-count check after every merge. The framing, clause, and axis merges must not regenerate from a base lacking earlier outputs.
