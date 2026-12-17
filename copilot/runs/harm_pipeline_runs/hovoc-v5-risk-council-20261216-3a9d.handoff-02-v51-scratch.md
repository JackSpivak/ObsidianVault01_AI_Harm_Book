# Handoff — stage 02 / v5.1 scratch hardening (ros-03 comparison)

**Run:** `hovoc-v5-risk-council-20261216-3a9d` | **Seed:** `3a9d` | **Mode:** deep | **Model:** `opencode/big-pickle`
**Scheme:** `https://w3id.org/hovoc/risk-council/` ("Modern Risk Management Council Harm Vocabulary")

## State at handoff
- Stages complete: 01 council-instantiator (ros-01 Andrew Maskrey, ros-02 Virginia Murray, ros-03 Amina Aitsi-Selmi). Stage 02 domain-enumerator run for ros-01/02/03; ros-03 mining rounds 2-4 complete (no re-scan).
- **Main baseline ledger (do not contaminate):** `copilot/runs/harm_pipeline_runs/hovoc-v5-risk-council-20261216-3a9d.ledger.json` — 39 proposals, 10 batches, G-P1/G-P2 pass; no v5.1 rows.
- **v5.1 scratch comparison (temp only, NOT merged):** ros-03 only. Latest working files: `%TEMP%\v51-inventory\inventory.cleaned7.json`, `%TEMP%\v51-inventory\gate12.ledger.json`. Gate: 17 failures (8 yes-missing-axis + 9 framing-unclear review). Mechanical precondition pass: 11 yes / 176 no / 13 unclear (200 rows).

## v5.1 rules packaged in skill (apply to reruns)
- Verbatim excerpt gate: `excerpt_or_passage_pointer` contiguous span from `source_file` or empty + `needs_bridge`; `check-proposals.ps1 -SourceDir` enforces.
- `clause_function` (`harm_occurring|harm_prevention_aim|no_harm_claim`) + `clause_chain`; LLM judgement only on trigger `setback_present=yes AND remedy_marker=yes`; two independent runs; disagreements recorded.
- `framing` (`harm_statement|remedy_goal|method|definition|unclear`); `organizing_capacity=yes` requires `value_present=yes` + `clause_function=harm_occurring` + `framing=harm_statement`.
- Context window mandatory for framing/clause/axis: >=1 sentence before and after target from same `source_file` when present; boundary side may be `NONE`; never judge target alone.
- `batch_contract`: 25-row judgement batches; 20k-char source-read chunks; count-check each batch; merge only new fields into latest verified artefact keyed by `inventory_id`; never regenerate from base missing earlier outputs.
- Axis judgement: `prompts/v51-axis-subagent.md`, SKILL 2b enum (`target|mechanism|bearer_scope|culpability|norm_source|process|other`), two-run agreement, `harm_statement_check` (`pass|borderline_driver|unclear`); `borderline_driver` cannot be silently kept as `organizing_capacity=yes`.

## User rulings applied (scratch only)
- `INV-V51-SND-001`: `clause_function=harm_prevention_aim`, chain `reduce(disaster_risk) AND prevent(future_losses) -> harm_prevention_aim`.
- `INV-V51-REP-001`: `clause_function=harm_prevention_aim`, chain `discuss(opportunities to reduce(disaster_risk_and_loss)) -> harm_prevention_aim`.
- `INV-V51-REP-005`: `framing=remedy_goal` (list-item/topic label ruled as harm-prevention/remedy goal).

## Carry-forward blockers
- **G-P0 blocked (main):** ros-01 Maskrey 2011 unobtainable; ros-02 UNDRR/ISC Hazard Definition and Classification Review 2020, Hazard Information Profiles 2021, Stanke Appendix 1 deferred. No partial-coverage waiver.
- **Scratch gate not clean:** 8 yes rows missing axis (`SND-003/006/013/019/058`, `A15-024/026`, `SCI-002`); 9 framing-unclear review rows (6 empty-excerpt needs_bridge: `SND-005/050/070`, `SCI-012/020/045`; 3 text rows: `A15-009`, `HLT-001`, `A15-055`).
- **Borderline-driver decisions pending:** `SND-058`, `SCI-002` (axis/mechanism but `harm_statement_check=borderline_driver` in diagnostic).
- **Needs full rerun under context rule:** existing 166-row framing pass and ad-hoc axis diagnostic are under-specified; rerun with mandatory context window in `batch_contract` batches.
- **Enum drift:** `containment_axis` legacy (`target|bearer|consequence|mechanism|other`) vs `axis` (`target|mechanism|bearer_scope|culpability|norm_source|process|other`).

## Must NOT do
- Do not merge `%TEMP%` v5.1 scratch rows into `hovoc-v5-risk-council-20261216-3a9d.ledger.json`.
- Do not treat the ad-hoc 8-row axis diagnostic as packaged (it used a non-SKILL enum).
- Do not resolve framing/clause disagreements silently; record both answers and ruling.
- Do not judge rows without the mandatory context window (except explicit boundary `NONE`).
- Do not regenerate merged artefacts from a base lacking earlier outputs; count-check every merge.
- Do not advance past stage 02 without G-P0 waiver or sources.

## Next operator actions
1. Rule 3 text-unclear framing rows and assign/confirm axes for 8 yes rows (decide SND-058/SCI-002 borderline_driver).
2. Re-run v5.1 clause/framing/axis judgements for all affected rows with mandatory context window, 25-row batches, two runs, count-checked merges.
3. Re-run `check-proposals.ps1 -SourceDir C:\Users\conta\AppData\Local\Temp\risk02\ros-03`; clear gate.
4. Compare cleaned v5.1 ros-03 result against baseline ros-03 candidates; decide port/rerun.
5. Record G-P0 partial-coverage waiver or obtain missing sources; then proceed to stage 03.