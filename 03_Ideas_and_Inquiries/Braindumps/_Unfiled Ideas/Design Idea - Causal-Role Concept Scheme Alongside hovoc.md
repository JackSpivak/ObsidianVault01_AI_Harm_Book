---
fileClass: DesignIdea
type: design-idea
status: seed
decision_ref:
bookmark: draft
kind: ontology
kind_status: provisional
canonical_id:
territory: new
revisits:
tags:
  - ontology/causal-role
  - ontology/vocabulary
aliases:
  - Causal role concept scheme
  - usesCausalRole
created: 2026-12-06 3:07 PM
---

# Design Idea - Causal-Role Concept Scheme Alongside hovoc

## Why this is distinct
- The harm side of v0.03.01 is first-class and perspectival: `hovoc:PerspectivalHarmCategory` individuals sit in `skos:ConceptScheme` catalogs, linked from perspectives by `usesHarmCategory`. The cause side is not. Causal roles exist as *Source, Trigger, Predisposition* in the class tree (draft model, line 52) and as a longer open prose list in [[HO-I.a Factor and CausalRole]].
- That asymmetry decides which perspectives can speak: a Legal analyst can say "proximate cause" only as commentary, while the harm category can be declared as a claim.

## Anticipated direction
- Draft `hovoc:CausalRoleScheme` (or a parallel namespace) with roles as concept individuals typed `dul:Role`, and a `usesCausalRole` property on `PerspectiveSpecification` mirroring `usesHarmCategory`.
- Seed it from the traditions already in the council reviews: legal (but-for, proximate, material contribution), safety engineering (trigger, enabler, amplifier, barrier), STS and actor-network theory (gatekeeper, conduit, vector, beneficiary), and moral philosophy (contributory, omission).
- Add the missing role words named in the chat: **vector**, **carrier**, **gatekeeper**, **enforcer**, **beneficiary**. Today `Conduit` is the nearest thing to vector and `ImpactedRole` the nearest thing to carrier.

## Conceptual territory
- `ho:CausalRole`, `ho:FactorAssembly`, `ho:CausalAssessment`; the `hovoc:` vocabulary layer; `dul:Role`; the open list in [[HO-I.a Factor and CausalRole]].

## The choice
Should causal roles become a perspectival SKOS vocabulary with `usesCausalRole`, parallel to `usesHarmCategory` — or stay a flat class list, or be folded into `CausalAssessment` as [[HO-002.a Assessment-Everywhere Test Strategy]] proposes?

## Options considered
1. **Status quo** — a flat class list in the tree (*Source, Trigger, Predisposition*) plus an open prose list. Cheapest; roles remain unowned by any perspective.
2. **Concept scheme plus `usesCausalRole`** — roles as `dul:Role` individuals in a `skos:ConceptScheme`, linked to perspectives. Makes causal naming as portable and contestable as harm naming.
3. **Fold `CausalRole` into `CausalAssessment`** — roles become predicates of a claim rather than entities. Avoids a second vocabulary but loses the ability to compare role words across perspectives.

## Summary
- The chat's finding: "There is **no `skos:ConceptScheme` for causal roles**, and no `usesCausalRole` counterpart to `usesHarmCategory`."
- The consequence: a Legal perspective saying "proximate cause" and a Physics perspective saying "amplifier" cannot both be recorded as first-class claims about the same factor, so one of them reads as the default.
- `ho:Omission` has no DUL home, which matters here because omission is a role that several traditions treat as the central case (failures of duty, non-disclosure, failure to treat).

## Original wording
> "please redo this again
> 1. use bulleted lists rather than semicolon seperated fields
> 2. have a column identifying the (examples like agent, bearer, carrier, vector, individual or collective ) or other specific dul:entity subclasses of cause or causes
> 3. have a column identifying the (examples like agent, bearer, carrier, vector, individual or collective ) dul:entity subclassesof harm or harms"
- **Attribution:** Author
- **Source:** Copilot chat, 2026-12-03 22:56 — [[agent__show_how_the_current_v0.03.01_core_model_represents_causal_chain@20261203_174200]]
- **External references:** [[Harm Ontology v0.03.01 Draft Model]]; [[HO-I.a Factor and CausalRole]]; [[HO-002.a Assessment-Everywhere Test Strategy]]; STPA/STAMP for the trigger–enabler–amplifier family.

## Real-world examples
- A hiring filter: the vendor is a *contributory* cause in the vendor's own assessment, a *proximate* cause in the applicant's legal claim, and an *amplifier* in a systems-safety review. All three are defensible descriptions of the same factor, and only a perspectival role scheme can hold them together.

## Why it matters to the book
> [!todo] needs author review

## Open questions
- Does a role scheme reify roles that are themselves assessed? Roles might need to be claims (`CausalAssessment`-scoped) rather than free-standing individuals.
- Where do `vector`, `carrier`, `gatekeeper`, `enforcer` and `beneficiary` belong — causal role, situation role, or actor typology? [[Actor Typology - Who Can Be Harmed and Who Can Harm]] already separates harmful-actor and situation roles.
- If `CausalRole` is folded into `CausalAssessment` (option 3), can cross-perspective comparison still work?

## Implementation
<!-- build state and what is pending; leave empty until decided -->
-

## Development notes
### 2026-12-06 — harvested
- Proposed from the 2026-12-03 chat; nothing designed or decided.

## Follow-on notes
-

## Related
- [[HO-I.a Factor and CausalRole]]
- [[HO-002.a Assessment-Everywhere Test Strategy]]
- [[Harm Grammar - Value Axis, Substrate Axis and Six Working Terms]]
- [[Actor Typology - Who Can Be Harmed and Who Can Harm]]

## Confirmation
- **Kind:** ontology (provisional; confirmed by the author only)
- **kind_status:** provisional
- **Source:** (none yet)
- **Author's words:** (none)
- **Date confirmed:** (none)
