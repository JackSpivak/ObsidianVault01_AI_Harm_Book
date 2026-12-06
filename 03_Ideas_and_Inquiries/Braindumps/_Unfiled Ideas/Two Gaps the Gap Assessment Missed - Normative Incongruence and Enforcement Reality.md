---
fileClass: Idea
type: idea
status: seed
bookmark: draft
kind: ontology
kind_status: provisional
canonical_id:
territory: new
tags:
  - ontology/gaps
  - ontology/enforcement
aliases:
  - Normative incongruence
  - Enforcement reality gap
created: 2026-12-06 3:10 PM
---

# Two Gaps the Gap Assessment Missed - Normative Incongruence and Enforcement Reality

## Why this is distinct
- [[Design Note - Harm Ontology v0.03.01 Gap Assessment (Section 1.00)]] lists five gaps but was written with vault access cut off (`grounding_mode: LLM Parametric Baseline`, "the v0.03.01 schema was not read"). This chat answered the same question against the actual schema.
- Two of the five there are confirmed; two are reframed; and **two are new**: the gap between a system's stated norm and its practice, and the gap between law in books and enforcement in action.

## Anticipated direction
- Add the two new gaps to the design note's set after the author validates them, so the note's five become seven.
- For normative incongruence, test whether `ho:PerspectiveSpecification` can hold both a declared standard and an operative one for the same system, and whether `ho:judgesState` can judge the *practice* rather than the *claim*.
- For enforcement reality, test whether the model can record selective enforcement, non-enforcement, and enforcement capacity as distinct from the rule itself.

## Conceptual territory
- Gap assessment of v0.03.01; `ho:PerspectiveSpecification`, `ho:Omission`, `ho:CausalAssessment`; the remedy and procedure branch.

## Summary
- **Confirmed against the schema:** latency and cumulative exposure (the note's "temporal and processual structure"); distributed causation and multi-actor attribution (the note's item 2).
- **Reframed:** epistemic gaps become *strategic* missingness — opacity as a shield rather than a neutral data gap; context and vulnerability become the name-versus-practice question below.
- **New — normative incongruence (name vs practice):** the gap between what a system or perspective *claims* to do ("fairness", "safety", "content moderation") and what it *actually* does. This is not hypocrisy in general; it is a representational need, because the declared standard and the operative standard are two different objects that both get called "the policy".
- **New — enforcement reality:** the gap between de jure rules and de facto enforcement — who is actually targeted, selective enforcement, resource limits. A rule that is never enforced is not the same causal factor as one that is, and v0.03.01 currently has no place to say which.

## Original wording
> "are there any obvious gaps"
- **Attribution:** Author
- **Source:** Copilot chat, 2026-12-03 22:15 — [[agent__show_how_the_current_v0.03.01_core_model_represents_causal_chain@20261203_174200]]
- **External references:** [[Design Note - Harm Ontology v0.03.01 Gap Assessment (Section 1.00)]]; [[Model Structure Test Note - Competency Questions and Coverage]].

## Real-world examples
- A content-moderation system whose published policy prohibits a category while its classifier enforces it only for some languages: the declared norm and the operative norm diverge, and the harm falls on the under-enforced language community.
- A data-protection rule with a statutory fine that is never levied: the rule exists, the deterrent does not, and the causal chain to harm runs through the absence of enforcement.

## Why it matters to the book
> [!todo] needs author review

## Open questions
- Is normative incongruence a property of a `PerspectiveSpecification`, of an `Agent`, or a relation between two specifications?
- Should enforcement be modelled as a `CausalRole` (an enabler whose absence is an omission), or as a separate `EnforcementSituation`?
- Does the pair belong in the existing gap note as items 6 and 7, or stay a separate note that the gap note cites?

## Related
- [[Design Note - Harm Ontology v0.03.01 Gap Assessment (Section 1.00)]]
- [[HO-005 Assessed Membership and Systematic Omission]]
- [[HO-006 Causal Chain - an Assessed Selection with a Horizon]]

## Confirmation
- **Kind:** ontology (provisional; confirmed by the author only)
- **kind_status:** provisional
- **Source:** (none yet)
- **Author's words:** (none)
- **Date confirmed:** (none)
