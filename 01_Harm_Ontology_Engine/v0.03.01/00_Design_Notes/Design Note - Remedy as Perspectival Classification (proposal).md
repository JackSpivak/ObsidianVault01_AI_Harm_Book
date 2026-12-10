---
type: design-note
status: draft
version: v0.03.01
created: 2026-12-10
tags: [harm-ontology, design-note, remedy, perspective, skos, proposal]
related:
  - "[[Harm Ontology v0.03.01 Draft Model]]"
  - "[[Decisions_Log]]"
  - "[[v0.03.01 — Feature Roadmap and Change Ledger]]"
  - "[[Design Note - Generative Council Instrument - Persona Instantiation Conversational Dynamics and Modularization]]"
  - "[[The Common Core Is a Questionnaire - Five Slots Every Harm Category Fills]]"
  - "[[council-of-experts first comprehensive run]]"
---

# Design Note: Remedy as Perspectival Classification (proposal)

Status: **Draft proposal.** Nothing here is settled. The only settled remedy facts are the 2026-11-28 row (rules on the procedure, cases on the determination/obligation, `closureStatus` per obligation) and the dual-typing rule for enumerations. This note records a proposal and the open decisions it creates; it does not edit the draft model, `ho-def.ttl`, or the ledger status of any existing item.

Why this note exists: the proposal that **remedy should receive the same treatment as harm** — perspectival categories, a framing edge to a `PerspectiveType`, and an agentive assessment subclass — was made on 2026-12-10. It is coherent, but only if three layers and one collision are handled explicitly.

## 1. The claim

Remedy is judged, not intrinsic — the same commitment [[HO-000 Harm as Perspective-Relative Assessment]] makes for harm. What counts as "made whole" differs by perspective before any case is heard:

- **Legal:** expectation, reliance, restitution, or equitable relief are different measures of the same loss.
- **Ethics:** retribution, deterrence, restoration and repair answer different questions.
- **Classical:** habituation, law, ritual and *wu wei* are different remedies for the same diagnosis ([[HO-012 Classical Philosophy Harm Taxonomy]] asks exactly this and notes no harm is linked to the intervention its school would prescribe).

The Legal council review already records the slot: `remedy` (what the lens can award or order) → `RemedyType` ([[v-0.01 LegalCouncil Review of - PerspectiveStructure 0.01]]).

## 2. The layer-by-layer parallel

The parallel holds only across three layers. Collapsing them repeats the error the harm side already corrected when it stopped treating harm classes as types.

| Layer | Harm | Remedy (proposed) |
|---|---|---|
| Vocabulary | `hovoc:PerspectivalHarmCategory` in `<Perspective>HarmCatalog` | `hovoc:PerspectivalRemedyCategory` in `<Perspective>RemedyCatalog` |
| Framing edge | `framesHarmCategory` / `framedByPerspective` | `framesRemedyCategory` / `framedByPerspective` |
| Act | `HarmAssessment` | `RemedialAssessment` (subclass of `Assessment`) |
| Output | `HarmDetermination` (positive / neutral / failed) | `RemedialDetermination` (remedy category / no remedy warranted / failed) |
| Case-level fact | bearer, judged state, effect, horizon | `RemedialObligation`: duty-bearer, deadline, `closureStatus` |
| Rule-level fact | — | `AssessmentProcedure` with `identifiesObligatoryRemedy` / `identifiesOptionalRemedy`, `remedyEnforceability`, `issuedBy`, `hasEnforcementAuthority` |

The output row is the clause not stated in the original proposal, but required for symmetry: `HarmDetermination` records a three-way outcome (2026-12-02), and without the same on the remedy side "no remedy warranted" and "inconclusive" become indistinguishable.

The case/rule split is already settled (2026-11-28) and this proposal does not disturb it. It adds a vocabulary layer above it, not a second remedy mechanism.

## 2a. What kind of thing a `RemedialObligation` is

Clarified 2026-12-10, correcting an error in the first draft of this note: **a `RemedialObligation` is not an act or an action.** It is an obligation — a requirement or constraint on an actor (individual or collective), who may or may not act in accordance with it. That places it with `Norm`, not with `Action`: the draft model already defines `Norm` as "a social object that prescribes or permits conduct" ([[Harm Ontology v0.03.01 Draft Model]]).

Four things must stay separate:

| Thing | Kind | Example |
|---|---|---|
| The obligation | `dul:Norm` (requirement/constraint) | "the operator must publish the audit" |
| The carrier | `dul:InformationObject` / `Description`, linked by `dul:expresses` | the court order, audit finding or code text that states it |
| Performance or breach | `Action` / `Omission` by the obligated actor | it publishes, delays, or refuses |
| Closure | administrative state on the obligation | Open, UnderReview, Remedied, Closed |

The carrier is an output of the `RemedialAssessment` (`hasOutput` → `RemedialDetermination`), and the determination *expresses* the obligation rather than being it. Three reasons: one obligation can be carried by several documents (a moral duty in a treatise, a sermon and a code is one duty, not three); the vault's own property name says `identifiesObligatoryRemedy`, not creates; and a moral obligation may have no written carrier at all, so defining the obligation as an output makes it unrepresentable. The exact DUL class for the artifact (`InformationObject` vs `Description`) should be checked against the DUL OWL file, as S41 requires elsewhere.

The "may" also covers two different relations, which should not be collapsed:

| Relation | What the carrier does | Example |
|---|---|---|
| **Declarative** | restates a norm that already binds | a treatise on moral duty |
| **Performative** | the norm comes into existence through issuance | a court order; a regulator's direction |

Two further consequences:

- **Bindingness is perspective-relative.** A moral obligation binds without an enforcement authority; a legal one has one. So `hasEnforcementAuthority` cannot be required on every obligation — absence is meaningful (morally binding but not enforceable), and the 2026-11-28 "required" wording needs re-scoping or the moral case is unrepresentable.
- **Compliance is not closure.** `closureStatus` (Open / UnderReview / Remedied / Closed) records the administrative fate of the obligation, not whether the actor complied. "Closed" could mean abandoned, waived, or expired. A separate compliance state (obligated / performed / breached / waived / expired) may be needed.

The obligation also carries three distinct parties that must not collapse: the **obligated actor** (who must act), the **beneficiary** (for whom the remedy is owed), and the **harmed bearer** (`hasBearer` on the harm side). Only the first belongs on the obligation.

## 2b. The intervention rung: recipes, not actions, not effects

Added 2026-12-10. A `RemedialObligation` may name a set of potential **`RemedialIntervention`**s — "recipes" for an end effect on some `dul:Entity`. Four rungs must stay apart:

| Rung | Kind | DUL candidate | Example |
|---|---|---|---|
| What counts as repair | `PerspectivalRemedyCategory` (`skos:Concept`) | — | "compensation", "restoration" |
| The recipe | `RemedialIntervention` | `dul:Plan` (a `Description` of an action/process) | "a cash transfer of X to the affected party" |
| The doing | `RemedialAction` | `dul:Action`, a neutral `Factor` in the chain (§2c) | the transfer is executed |
| The end effect | `dul:Quality` or `Situation` of the affected entity | — | the party is made whole, wholly or partly |

The recipe is neither the action nor the effect: it describes an action whose intended end state is a change in a `dul:Entity`. `dul:Plan` is the DUL class for exactly this, and is preferable to `dul:Method` (used as a range in the S42 property table) pending a check against the DUL OWL file.

Two consequences:

- **Prospective recipes produce imagined harm.** A recipe describes what *would* result, so assessing it ex ante is the `AssessedImaginedHarm` case (S38). The remedy-harm recursion (S47) therefore has two distinct objects: the recipe before issue, the performance after.
- **Recipes compose.** A remediation programme is a plan of steps, so a part-of relation is likely needed; `ho:FactorAssembly` is the precedent on the causal side.

**Structural fork, not yet decided:** interventions may be the most cross-perspective-shareable object in the model. A public apology or a code rollback exists across traditions even where the category differs. Categories were given one home per perspective because they are not shareable; interventions may be the opposite — the natural members of the `hov:` hub layer, shared by `skos:closeMatch` with perspective framing kept on the category. Whether interventions get per-perspective catalogs or a shared hub vocabulary is recorded as S51.

`RemedyType` sits on the **category** rung (damages, injunction, restitution are kinds of remedy, not recipes), which clarifies S46 and confirms that the intervention layer must not be conflated with the enumeration.

Recorded as **S50** (rungs, composition, ex-ante assessment, DUL check) and **S51** (the catalogs-versus-hub fork). S50 is blocked by S43; S51 by S50.

## 2c. The doing is a neutral factor, not an effect

Third clarification, same session, from the author: **a `RemedialAction` is not an effect.** The earlier phrasing ("end effects might be `RemedialAction`s") was loose and is withdrawn. A remedial action sits on the **factor** side of a causal chain in exactly the same way as the actions that produce an assessed harm; the end state it brings about sits on the **effect** side ([[HO-I.a Factor and CausalRole]], [[HO-I.b Effect and Cascades]]).

| Question | Answer |
|---|---|
| Is a remedial action a different kind of thing from any other action? | No. Same chain machinery: a neutral `Factor` bearing a `CausalRole` (Trigger, Enabler, Amplifier, Conduit …) and contributing to an `Effect`. Cause and effect are positions, not kinds — "an effect is simply a factor seen from the receiving end" ([[HO-I.b Effect and Cascades]]). |
| What distinguishes it from any other action? | Intent, where agents and agency are involved: it was intended to repair something. Nothing structural. |
| How is intent represented? | Not as a property of the action's kind. `intentWeighting` is a lens property ([[v-0.01 CognitiveCouncil Review of - PerspectiveStructure 0.01]]), and the intent spectrum (accident → negligence → recklessness → foreseeable misuse → malice) is a factor-level record ([[design-note-harm-ontology-v0.03.01-structured-inquiry-synthesis]] §2.04). "Remedial" is therefore an attributed intent and/or a role in a plan, not a class distinction. |

### Valence stays in the assessment — including for remedies

Factor, CausalRole and Effect carry no harmful/beneficial flag; `HarmfulEffect` is optional and **inferred only from assessments** ([[HO-premise No Intrinsic Harmfulness]], [[HO-I.b Effect and Cascades]]). Verdicts are Harmful / Beneficial / Mixed / Neutral / Contested, always indexed to standard, bearer and horizon ([[HO-II.a Assessment and Evaluative Standard]]).

Applied to a remedial action, that gives three distinct things the model must be able to say:

| Claim | How it is expressed | Example |
|---|---|---|
| The doing has an assessed harmful effect | one `Effect`, one Harmful verdict | a punitive damages award bankrupts the defendant |
| The doing has both kinds of effect | one `Effect` with a `Mixed` verdict, or two `Effect`s with different verdicts | a takedown removes defamatory content and destroys the public record |
| The doing benefits one bearer and harms another | two assessments, different `forAffectedEntity` | compensation helps the claimant, costs the shareholders; a lockdown protects residents, traps victims of domestic abuse |

The third row is not the same as `Mixed` and should not be flattened into it: `Mixed` is one bearer's net verdict, whereas benefit-for-A/harm-for-B is two claims about two bearers. Net assessment must stay scoped by effect, bearer and horizon — the Sai Weng trap ([[HO-II.b Assessment Horizon - the Sai Weng Trap]]) applies to remedies exactly as it does to harms.

### Consequences

1. **`RemedialAction` may not need to be a class at all.** If the doing is an ordinary `Action` and the difference is attributed intent plus position in a plan, then "remedial action" is a `CausalRole` or a property of the action, not a subclass. Deferred (open question 10).
2. **The remedy-harm recursion (S47) may need no new relation.** Under the general chain machinery a remedial action already enters a later `HarmAssessment` as an ordinary neutral `Factor` whose effects are assessed. What is special is the *query* — "which harm assessments took this remedy's performances as factors?" — not the schema.
3. **Symmetry gap found:** the model has an inferred `HarmfulEffect` but **no `BeneficialEffect`**. A beneficial assessment currently produces an `Effect` with a Beneficial verdict, not a class. Where a remedy's benefit must be classified instead of merely assessed, that gap matters.

Recorded as **S52**; refines S50 and S47.

## 3. The framing edge must not be overloaded

The proposal asked for an inverse named `framedByPerspective` on remedy categories. Reusing that name with a different domain breaks the singular-range and one-relation-per-name rules reaffirmed in the S42 review.

Proposed fix — one generic pair, two directional sub-properties:

```
ho:framesConcept          (PerspectiveType → skos:Concept)      generic
ho:framesHarmCategory     ⊑ framesConcept
ho:framesRemedyCategory   ⊑ framesConcept
ho:framedByPerspective    (skos:Concept → PerspectiveType)      inverse of framesConcept
```

Only the two sub-properties are stored; `framedByPerspective` is read by query or generated. This keeps the name valid for both object kinds without making it polymorphic in the problematic sense, and it composes with the 2026-12-10 harm decision rather than competing with it.

## 4. The collision: `RemedyType` vs `PerspectivalRemedyCategory`

`RemedyType` is settled (2026-11-28) as an enumeration of named SKOS individuals used by `AssessmentProcedure` and `RemedialObligation`. Clause 1 of the proposal ("a classifiable collection of concepts like RemedyCategories") therefore cannot be implemented without choosing:

- **Option M (migrate):** `RemedyType` individuals become `PerspectivalRemedyCategory` concepts; procedure property names are unchanged and only their ranges re-point. One concept class, one vocabulary layer; highest migration cost.
- **Option S (stratify):** `RemedyType` stays the administrative enumeration (damages, injunction, restitution, sanction); `PerspectivalRemedyCategory` is the perspective's own remedy vocabulary; the two are joined by `skos:closeMatch`. Lower churn; some duplication and a second mapping surface to maintain.

This is the first blocking decision. Every other clause is writable once it is taken.

## 5. The necessary later inquiry: remedies cause harm

A `RemedialObligation` is a norm, so it does not itself cause anything; what causes harm is the **performance or breach** it constrains. The act that complies, over-complies, or refuses can therefore appear as a `Factor` in a later `HarmAssessment`, with the obligation itself acting as a `Condition` or `Structure` in the causal chain rather than as the neutral act ([[HO-I.a Factor and CausalRole]]). An over-broad remedy produces harms the ontology already catalogues, and the council run already states the conditions:

- **Sextus Empiricus:** the more indirect the alleged harm, the higher the evidentiary standard and the more reversible the remedy must be ([[council-of-experts first comprehensive run]], Round 3).
- **Darrow:** proportionality and evidentiary checks against wrongful or excessive punishment.
- **Zhuangzi's cage:** restricting behavior to prevent harm inflicts iatrogenic/autonomy harm.

Proposed testable claim: **every remedy category should be able to name the harm categories its own application foreseeably produces.** A remedy vocabulary that cannot is incomplete, and the harm catalogue is the instrument that measures it.

This also supplies the cross-link the ontology currently lacks: `RemedialObligation` assessed as a factor in a subsequent harm assessment. Whether that is modelled as a plain `Factor` instance, a subclass, or a `CausalRole`, is open.

## 6. The five-slot questionnaire applied to remedy

[[The Common Core Is a Questionnaire - Five Slots Every Harm Category Fills]] lists "remedy" as a candidate sixth harm slot. This proposal reverses that: remedy is its own questionnaire, not a sixth answer to the harm one.

| Slot | Harm question | Remedy question (proposed) |
|---|---|---|
| Bearer | who or what is affected? | who must perform, and who benefits? |
| Judged state | what is set back? | what counts as made whole? |
| Mechanism | by what causal pathway? | how does the remedy repair? |
| Standard + perspective | counted as harm by whose warrant? | counted as repaired by whose warrant? |
| Horizon | over what time scale? | when is it closed (`closureStatus`), and how reversible? |

## 7. Open questions

1. **Option M or S** for `RemedyType` (blocking).
2. **Stored direction** of the framing edge: `framesRemedyCategory` stored and `framedByPerspective` derived, matching the harm decision?
3. **Remedy vocabulary invariants:** does one-home-per-catalog hold here too (no scheme contains two perspectives, no **asserted** `skos:broader` crosses a catalog, `skos:exactMatch` never inside one), with in-scheme `skos:closeMatch` treated as on the harm side (permitted; symmetric, non-transitive, no home)?
4. **`RemedialAssessment` vs `RemedyDetermination`:** the test note already names `RemedyDetermination` for CQ17 ([[Model Structure Test Note - Competency Questions and Coverage]]). Are these the act and its output, or two names for one thing?
5. **Naming:** `RemedialAssessment` parallels `HarmAssessment`; `RemedialDetermination` parallels `HarmDetermination`. Confirm the pair before minting.
6. **Where the duty-bearer attaches:** `RemedialObligation` (case) or `RemedyCategory` (type-level "who is normally liable")? The harm side keeps bearer on the determination, not the category; consistency suggests the same.
7. **Recursion:** can a `RemedialDetermination` be the object of a later `HarmAssessment` directly, or only the performance/breach of its generated `RemedialObligation`? The obligation is a norm and cannot be the neutral act itself (§2a).
8. **Naming tension carried forward:** `remedialJurisdiction` is flagged in S42 as two relations in one name (standard jurisdiction vs enforcement authority). It belongs to the lens or the obligation, not the remedy category.
9. **Where interventions attach:** does the obligation name its candidate `RemedialIntervention`s (case-level, "do this for this party"), or does the remedy category name its typical interventions (type-level)? Recommendation: names assigned at the category rung, selection recorded on the obligation — the same type/case split as the bearer question above. Recorded as S50.
10. **Is `RemedialAction` a class at all?** The doing is already `dul:Action`; if the only difference is attributed intent plus position in a plan, it is a `CausalRole` or a property, not a subclass (§2c). Deferred.
11. **`BeneficialEffect` symmetry:** the model infers `HarmfulEffect` from a Harmful assessment but has no corresponding class for a Beneficial one. Mint the symmetric class, or keep benefit as a verdict on a neutral `Effect`? Currently "assessed beneficial effect" is not expressible as a class (§2c).

## 8. Evidence / sources

- [[Harm Ontology v0.03.01 Draft Model]] — Assessment, HarmAssessment, the claim pattern
- [[Decisions_Log]] 2026-11-28 — remedies: rules on procedure, cases on output, closure per obligation; enumerations as named individuals
- [[Design Note - Generative Council Instrument - Persona Instantiation Conversational Dynamics and Modularization]] — P9, agency, and why a perspective cannot "use" or "respond"
- [[council-of-experts first comprehensive run]] — Sextus, Darrow, Cardozo conditions; remedy and fault-posture requirements
- [[The Common Core Is a Questionnaire - Five Slots Every Harm Category Fills]] — five slots, candidate sixth
- [[v-0.01 LegalCouncil Review of - PerspectiveStructure 0.01]] — `remedy` → `RemedyType`
- [[Model Structure Test Note - Competency Questions and Coverage]] — CQ17, `RemedyDetermination`
- [[HO-I.a Factor and CausalRole]] — Factor/CausalRole, role types, neutrality
- [[HO-I.b Effect and Cascades]] — Effect as neutral, `HarmfulEffect` inferred, cause/effect as positions
- [[HO-premise No Intrinsic Harmfulness]] — valence only in an assessment
- [[HO-II.a Assessment and Evaluative Standard]] — verdict vocabulary: Harmful / Beneficial / Mixed / Neutral / Contested
- [[HO-II.b Assessment Horizon - the Sai Weng Trap]] — horizon must stay in the claim key
- [[v-0.01 CognitiveCouncil Review of - PerspectiveStructure 0.01]] — `intentWeighting` as a lens property
