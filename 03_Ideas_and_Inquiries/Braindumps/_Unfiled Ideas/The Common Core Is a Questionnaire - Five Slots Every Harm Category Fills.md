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
  - ontology/determination
  - ontology/cross-perspective
aliases:
  - Five-slot common core
  - Harm questionnaire
created: 2026-12-06 3:06 PM
---

# The Common Core Is a Questionnaire - Five Slots Every Harm Category Fills

## Why this is distinct
- It reframes the cross-perspective claim. The convergence across traditions is not a list of universal **categories**; it is a five-slot **schema** that every tradition fills differently.
- It gives a test for any harm catalog: not "does it contain the right categories?" but "can it answer all five questions for a given case?"

## Anticipated direction
- Apply the five slots as a coverage test to each catalog in `hovoc:` — the seven council vocabularies, the Compendium's five meta-categories, AIAAIC's nine. A slot a catalog cannot fill is a gap in that catalog, not a defect in the tradition.
- Check whether the slots should be declared as a competency-question set rather than prose.

## Conceptual territory
- `ho:HarmDetermination` and its five properties; `hovoc:PerspectivalHarmCategory` catalogs; the 13-family cross-perspective table.

## Summary
- **Bearer** — who or what is affected? `ho:hasBearer` (range `dul:Entity`).
- **Judged state** — what is set back, and how? `ho:judgesState`.
- **Mechanism** — by what causal pathway? `ho:Factor` → `ho:CausalRole` → `ho:FactorAssembly`.
- **Standard + perspective** — counted as harm by whose warrant? `ho:assessedBy`, `ho:perspective`, `ho:standard`.
- **Horizon** — over what time scale? `ho:atHorizon`.
- The claim in the chat: "the ontology's real cross-perspective claim is not 'these are the universal harm categories' but 'these are the universal **questions** any harm category answers.'"
- The signature is already on `HarmDetermination` in [[Harm Ontology v0.03.01 Draft Model]] (lines 175 and 233). What is new is the interpretation, not the schema.

## Original wording
> "are there really good high level namings or categorizations of harm and their causes that are reasonably common across major perspectives or traditions. what would these be called"
- **Attribution:** Author
- **Source:** Copilot chat, 2026-12-03 22:21 — [[agent__show_how_the_current_v0.03.01_core_model_represents_causal_chain@20261203_174200]]
- **External references:** [[Harm Ontology v0.03.01 Draft Model]]; [[HO-006 Causal Chain - an Assessed Selection with a Horizon]]; [[Interdisciplinary_Harm_Ontology_Compendium v2]].

## Real-world examples
- AIAAIC's nine answer bearer and judged state for every entry, but carry no mechanism, warrant or horizon. That is exactly why the taxonomy can tag an incident and cannot explain it — a clean illustration of a catalog filling two of five slots.

## Why it matters to the book
> [!todo] needs author review

## Open questions
- Is five the right number? Candidate sixth slots: bearer scale (individual vs collective), and remedy.
- Does "warrant" collapse two things that should stay separate — the perspective that holds the standard, and the standard itself?
- Should the slots be tested as competency questions in the existing test suite rather than as a prose claim?

## Related
- [[Harm Grammar - Value Axis, Substrate Axis and Six Working Terms]]
- [[Harm Ontology v0.03.01 Draft Model]]
- [[HO-006 Causal Chain - an Assessed Selection with a Horizon]]

## Confirmation
- **Kind:** ontology (provisional; confirmed by the author only)
- **kind_status:** provisional
- **Source:** (none yet)
- **Author's words:** (none)
- **Date confirmed:** (none)
