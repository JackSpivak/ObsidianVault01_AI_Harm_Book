# Module 02: Domain Enumerator

## Objective
Run initial (Pass 1) enumeration of candidate harm types across the calibrated council so every tradition and archetype contributes distinct harm mechanisms.

## Procedure
1. Read `ledger.roster` and the domain framing in `ledger`.
2. Have each roster member surface candidate harm leaves rooted in their `Tradition`, `Archetype`, and Dimension 2 mental models.
3. Assign each new harm leaf a deterministic ID (for example, `CP-01`, `LTJ-01`, or `[PREFIX]-[NN]`).
4. For each candidate leaf, record:
   - `id`
   - `prefLabel`
   - `provisional_domain`
   - `tradition` (from the authoring persona's header)
   - `archetype` (from the authoring persona's header)
   - `author_figure`
   - `debate_origin` (which deliberation or fault line surfaced the concept)
   - `harm_mechanism` (concise description of how the harm operates)
   - `status`: `"enumerated_unmerged"`

## Guardrails
- Focus on distinct harm mechanisms rather than synonyms or broad umbrella labels alone.
- Keep `tradition` and `archetype` separate on every leaf.

## Ledger Output
Append new leaves to `ledger.concepts`, record `02-domain-enumerator` in `ledger.completed_stages`, and set `ledger.active_stage` to `"03-perspective-iterator"`.
