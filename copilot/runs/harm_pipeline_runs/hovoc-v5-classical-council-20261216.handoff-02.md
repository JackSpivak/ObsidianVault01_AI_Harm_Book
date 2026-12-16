# Handoff - stage 02 close-out / 02b prep (v5 classical council)

**Run:** `hovoc-v5-classical-council-20261216`  |  **Mode:** `deep`  |  **Seed:** `7c4e`
**Ledger:** `copilot/runs/harm_pipeline_runs/hovoc-v5-classical-council-20261216-stage01.ledger.json`
**Close-out:** `copilot/runs/harm_pipeline_runs/hovoc-v5-classical-council-20261216-stage02-closeout.md`
**Session note:** `copilot/runs/harm_pipeline_runs/hovoc-v5-classical-council-20261216-session-2026-12-16.md`

## State at handoff
- Stages complete in ledger: `01-council-instantiator`, `02-domain-enumerator` (proposals produced; stage-02 close-out recorded separately).
- Stage 02 proposal gate: **PASS** (`scripts/check-proposals.ps1` -> G-P1=pass, G-P2=pass; 37 proposals, 5 batches, 1 in-place rejection `PROP-M04-G03` Socrates `no_leaf_instance`).
- Stage 02 not complete for council (close-out open decisions unresolved). `02b`/`03`/`03a`/`03b`/`04`/`05` not started.
- No concept/edge/turn writes from stage 02.

## What changed after close-out (skill rules, 2026-12-16)
The v5 skill was updated (Edit 21) to fix two observed failure modes: top organizing categories missed by non-executable/partial scans, and categories recorded as bare target/distinction labels.

- G-P0 added (procedural): full-corpus coverage loop with `coverage_map[]` + `scan_cursor`, checkpoint/resume, four scan passes (division/principle, target-side, harm-side/setback, structure patterns), hit dispositions, no-silent-drop inventory.
- Category formation tightened: proposals must be articulated harm categories (setback + valued target + bearer/scope), not bare labels; `harm_reading` bridge + `axis` required.
- Boundary selection tightened: relevance-first, with `relevance_reason`; commentary maps loci, foundational text anchors quotes.
- Compatibility: existing ledger still passes current `check-proposals.ps1` (G-P1/G-P2). New G-P0/harm_reading/articulation checks are not yet mechanical.

## Decisions needed before 02b / next stage-02 repair
1. **Padmasambhava (M08) source/rights:** confirm public-domain primary locator for Gter ma gSang sngags lung gi bang mdzod / `sbas don gter gyi bang mdzod` (and whether `gter chos` attribution is admissible for this run). If not confirmable, mark `verified: false` and exclude from stage 02 citation/proposal evidence.
2. **Marpa (M07) transmission boundary:** include Tilopa in Marpa's `tradition_boundary` (transmitted) or treat Tilopa as outside and cite only Marpa's record/attribution. (Non-blocking but record: Socrates direct-vs-via-Plato scope.)
3. **Close stage 02 as-is or verify first:** either close stage 02 with known unverified boundary/proposal entries (`M03`, `M05`, `M06`, `M07`, `M08`) or run a verification pass before 02b.

## Recommended next move (under new rules)
1. Resolve decisions 1-3.
2. Run a stage-02 repair pass starting with Aristotle (M01) as pilot: apply relevance-first boundary update (add Rhetoric I loci; verify/justify Politics), build coverage map over verified foundational texts, scan with 4 passes, record hits/inventory, re-form proposals as articulated harm categories with `harm_reading`/`axis`.
3. Extend same G-P0+articulation treatment to other members as needed; then re-run `check-proposals.ps1`.
4. Only then advance to `02b-deliberator`.

## Must not do
- Do not advance to 02b while G-P0 coverage is incomplete for texts counted as scan-complete.
- Do not treat bare target/distinction labels as harm-category `prefLabel`s.
- Do not cite unverified Padmasambhava primary as verified evidence.
- Do not write `concepts`/edges/turns in stage 02 repair.

## Design notes
- [[Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests]]
- [[Harm Category Pipeline Skill v5 Design Notes - Part 2 - Scope, Harm Definition, Boundary and Text-Checking Rules]]
- [[Harm Category Pipeline Skill v5 Design Notes - Part 3 - Full-Corpus Coverage, Harm-Category Articulation, and Organizing Axes]]
