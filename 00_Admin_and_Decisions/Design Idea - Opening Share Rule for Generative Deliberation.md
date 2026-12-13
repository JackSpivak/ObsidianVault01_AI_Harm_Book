---
fileClass: DesignIdea
type: design-idea
status: tested (failed comparison; not adopted)
decision_ref:
bookmark: draft
canonical_id:
territory: new
revisits:
tags: [deliberation, experiment]
aliases: [Opening Share Rule]
opening_share_rule: off
created: 2026-12-12
decision_ref: "[[Decisions_Log|2026-12-12 Opening Share Rule test failed; not adopted]]"
---

# Design Idea - Opening Share Rule for Generative Deliberation

## Why this is distinct
- Changes only the opening move of deliberation. It adds friction and competition between traditions without altering the rest of the protocol.

## Anticipated direction
- Toggleable rule block (`opening_share_rule: on/off`), tested by running the same case with and without it.

## The choice
Does requiring each member to open with 3-5 near-neighbor harm categories and a proposed higher category make deliberation more generative?

## The rule (experimental, v1)
> **Opening Share Rule**
> Each member opens with **at least 3 and at most 5** harm categories from their tradition that are close neighbors of one another. For each:
> 1. the tradition's own term and a one-line plain-language gloss;
> 2. the observable feature in the case or narrative that triggers it;
> 3. a **source trace**: the actual text, author, or body of literature in the tradition where the term is found (work, section or passage where possible).
>
> Then name **one higher category**, in your tradition's terms with a plain gloss, that you propose contains them, with a source trace for it too, and state what would make you withdraw it.
>
> Source traces must be real and checkable. If you cannot name a source, mark the category `untraced` rather than inventing a citation. Untraced categories are kept but flagged and do not count toward the 3-5.
>
> Submit blind: do not read other members' shares before submitting. Shares are revealed together afterward.

Notes:
- Fewer than 3 means the member has not made fine distinctions; more than 5 is padding. Do not pad to reach 3: if a tradition has fewer, the member says so and why.
- Do not change other rules in the same run.

## Test protocol
1. Run the same case and the same members twice: rule off, then rule on.
2. Set `opening_share_rule` in each session's properties.
3. Compare using the checklist below.
4. Log the outcome in [[Decisions_Log]]. To revert, set the flag to off.

## Comparison checklist
| Measure | Off | On |
|---|---|---|
| Distinct categories produced | | |
| Categories traceable to an observable feature | | |
| Cross-tradition conflicts over a parent category | | |
| Categories with a source trace that checks out on spot-verification | | |
| Categories marked `untraced` | | |
| Categories that are generic or flattened (e.g. "physical harm") | | |
| New ontology gaps found by later gap analysis | | |
| Categories that appear to copy another member | | |

## Risks
- Premature or generic parents flatten tradition meaning (mitigation: tradition's own terms plus gloss).
- Performative inflation (mitigation: observable-feature requirement and the cap).
- Fabricated or vague citations: a model can produce plausible but false sources (mitigation: `untraced` escape valve, and a human spot-check of a sample of traces each run).
- Convergence bias (mitigation: blind first pass).

## Open questions
- Should the higher category be optional when a member honestly has none?
- Is a third arm worth running (rule on, without the blind pass)?

## Development notes
### 2026-12-12 — Tested, failed comparison
- Run: `ancient-council__2026-12-12-opening-share-fresh` (Haiku 5.5, seed a3f1) against the baseline `ancient-council__2026-12-12-engagement-test-s1` (big-pickle).
- Result: the rule-on tree is almost entirely editorial. No grouping is attested by a roster member. The hint channel never ran.
- Confounds: model mismatch; inventory shape mismatch; untested hint channel; persona drift (R-10); untraced output (R-11).
- Outcome logged in Decisions_Log. The rule is not adopted and no conclusion about generativity is drawn. A matched rerun and a hint-capturing stage 02 would be needed to re-ask the question.

### 2026-12-12 — Seeded
Idea from the author; floor of 3 and cap of 5 set at creation.

## Related
- [[Decisions_Log]]
