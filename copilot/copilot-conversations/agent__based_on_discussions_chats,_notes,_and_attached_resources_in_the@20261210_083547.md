---
epoch: 1796916947936
mode: agent
backendId: opencode
sessionId: "ses_d9f6a868affe46eilWKzW2lOCj"
model: '{"baseModelId":"opencode/big-pickle","effort":null}'
tags:
  - copilot-conversation
topic: "HarmCategory–Perspective ontology properties"
usage: '{"usedTokens":76227,"contextWindow":200000,"updatedAt":1796917066322}'
---

**user**: based on discussions chats, notes, and attached resources in the vault, what ontology properties could be expected to describe how a HarmCategory might relate to a Perspective.  For example, a HarmCategory might classifies a harm, responds to it, or both. The properties , for example might include remedialPosture, framedByPerspective, usageNote, usageExample and explanation. What might be others?
[Timestamp: 2026/12/10 08:35:47]

**ai**: I'll dig into your vault for the harm ontology notes, the HarmCategory and Perspective schemas, and any discussions about how they relate.Good leads. Let me read the primary schema sources and the discussion that named these properties.Let me pull the specific design threads that already sketch the classify-vs-respond axis and the category metadata set.## What the vault already fixes, before adding anything

Three settled constraints shape the answer:

1. **The stored edge runs perspective → category.** `PerspectiveType usesHarmCategory PerspectivalHarmCategory` is the only stored membership; `skos:inScheme` is generated from it and never hand-edited. Logged 2026-11-28, with directional naming as a standing commitment ([[Decisions_Log]]).
2. **One home per category** since 2026-12-07: home catalog via `PerspectiveType hasVocabulary skos:ConceptScheme`; sharing only by `skos:closeMatch`/`exactMatch`; `skos:broader` never crosses a catalog ([[2026-12-07 Hub and Spoke Vocabulary Layer Session]]).
3. **P9 is still open**: does a category *classify* a harm, *respond* to it, or *both*? `remedialPosture` and `framedByPerspective` are explicitly held because their semantics depend on that answer ([[Design Note - Generative Council Instrument - Persona Instantiation Conversational Dynamics and Modularization]] §P9; the term list is also held out of [[ho-def.ttl]] lines 26–28).

So the real question behind your list is: **which candidate properties survive the "wrong holder" test?** The vault's placement test asks whether a property describes the tradition/lens, the act of assessment, the thing assessed, or the output ([[Handoff - Harm Ontology]] line 140). Only the first belongs on a category as a *concept*.

---

## 1. The classify/respond axis should probably be one property, not two

Rather than minting `classifiesHarm` and `respondsToHarm` as separate booleans, the shape the vault's own rules point to is a single **enumerated** property:

| Property | Domain → range | Values |
|---|---|---|
| `ho:categoryFunction` (or `handleMode`) | category → `CategoryFunction` individual | `classify` · `respond` · `both` |

This matches the 2026-11-28 dual-typing decision (enumerations are SKOS concepts that are also named individuals, so each value carries a definition and scope note) and it answers P9 with data rather than with prose. It also lets `remedialPosture` be *conditionally required* — only where the function is `respond` or `both` — instead of forced onto every category.

---

## 2. Candidate properties, grouped by what they actually attach to

### A. Membership and home (structural)

| Property | Direction | Status |
|---|---|---|
| `usesHarmCategory` | PerspectiveType → category | **Settled** 2026-11-28 |
| inverse of the above | category → PerspectiveType | **Undecided**; candidate names must carry direction (e.g. `isUsedByPerspective`) |
| `hasVocabulary` | PerspectiveType → `skos:ConceptScheme` | Recommended 2026-12-07, **not logged** |
| `skos:inScheme` | category → scheme | Generated, never stored |
| `skos:topConceptOf` / `skos:hasTopConcept` | per catalog | Replaces the abandoned universal root |
| `skos:broader` / `narrower`, `skos:related` | inside a catalog | Within-catalog only |
| `skos:closeMatch` / `exactMatch` / `broadMatch` / `narrowMatch` | across catalogs | Never inside one |

The inverse deserves a warning: with one home per category, it is derivable from a single triple, and the vault has twice treated hand-maintained duplicates of derivable facts as a defect (the `skos:inScheme` case, and the `01.01` coordinate in the 2026-12-09 session). An inverse property is fine for query ergonomics; a second *stored* assertion is not.

### B. Framing and attribution

| Property | Note |
|---|---|
| `framedByPerspective` (+ inverse `perspectivallyFramesHarmConcept`) | In [[Council of Experts Setup.md]]; **it is specified inconsistently** — as a 1–4 word literal *and* as an object property to a Perspective. It also duplicates `skos:inScheme` now that every category has one home. If kept, it should be the object-property version, and its job should be "which lens renders this visible," not "which catalog owns it." |
| `ho:tradition` | Already in `ho-def.ttl`: the granular school, deliberately distinct from the perspective ("one perspective may host several traditions") |
| `ho:archetype` | Already defined |
| `ho:authorFigure` | Already defined |
| `dcterms:source`, `dcterms:bibliographicCitation` | Grounding; `bibliographicCitation` is one of the five P9 properties |
| `prov:wasDerivedFrom` | Migration provenance (V1 catalog re-homing) |
| `ho:debateOrigin`, `ho:producedConcept`, `ho:councilMember` | Which member/council argued it into existence |
| `ho:ontologyHistoryNote`, `ho:traditionHistoryNote`, `skos:historyNote`, `skos:editorialNote` | Two history notes are deliberately separate so editorial history does not overwrite doctrinal history |

### C. Response-side properties (only if "respond" is in scope)

| Candidate | Caution |
|---|---|
| `remedialPosture` | P9-blocked. This is the one you named; it is the natural home for "what this category prescribes" *as a posture*, not as a specific remedy |
| `governancePosture` | The containment test already requires parent and child to share "mechanism, unit of analysis, and remedial/governance posture" — a property would make that test computable instead of judgemental |
| `faultPosture` / `causalPosture` (intentional, negligent, strict, systemic) | Required by the legal council's own conditions (Llewellyn, Darrow, Cardozo in [[council-of-experts first comprehensive run]]) |
| `doctrinalRecognitionStatus` (settled rule vs emerging/contested) | Cardozo's condition; arguably a property of the category's standing |
| `standardOfProof` / burden allocation | Sextus's condition; but see S42 — likely a **lens** property, law-only, not a category property |
| `reversibilityThreshold` / burden-of-proof threshold | Sextus's condition again; the S42 review says `reversibilityTolerance` belongs to the *Effect*, not the lens or the category |
| `remedialJurisdiction` | S42 flags it as two relations in one name (standard jurisdiction vs enforcement authority) — split before minting |
| `identifiesObligatoryRemedy` / `identifiesOptionalRemedy`, `remedyEnforceability`, `closureStatus` | **Wrong holder.** Settled 2026-11-28: remedies are rules on `AssessmentProcedure`, cases on `RemedialObligation`; `closureStatus` sits on each obligation. Do not move them onto the category |

That last row is the sharpest test of your question. If a category is a *classification concept*, remedy properties have their homes already. If a category is also an *institutional response type*, you are either (a) stretching the category class, or (b) needing a distinct subclass alongside `PerspectivalHarmCategory` — which would be a real decision, not a property addition.

### D. Epistemic/diagnostic posture

`epistemicStandard`, `detectionThreshold`/`salienceThreshold`, `evidenceAnchor`, `confidenceLevel`, `epistemicStatus` — the audit rule in Setup.md already asks whether a concept's "epistemic standard" clashes with a candidate parent, so an epistemic property is coherent. But the S42 review found most of these are **Assessment** properties (`confidenceLevel`, `epistemicStatus` are settled as object properties to individuals on `HarmAssessment`). On a category, only a *threshold of detection* survives the holder test.

### E. Content and narrative (the 15-property set)

`prefLabel`, `altLabel`, `definition`, `scopeNote`, `explanation`, `usageNote`, `usageExample`/`example`, `editorialNote`, `bibliographicCitation`, `tradition`, `archetype`, plus the mechanism trio that already exists: `ho:harmMechanism`, `ho:verbOfInjury`, `ho:domainOfImpact`.

One warning from the 2026-12-09 review: `explanation` was quietly folded into `skos:note`, and `usageExample` into `skos:example`, without being named as a decision. Defining `explanation` next to `skos:definition` without stating what it adds will reproduce that ambiguity. `ho:harmMechanism` and `ho:domainOfImpact` are already doing part of the work `explanation` would do.

### F. Category-as-questionnaire (the most interesting addition)

[[The Common Core Is a Questionnaire - Five Slots Every Harm Category Fills]] argues the cross-perspective claim is not universal categories but five questions every category answers. That suggests properties that record **what a category looks for**, distinct from what an assessment found:

- `admissibleBearerDomain` — who/what can be affected (S42 notes this currently duplicates `moralStandingCriteria`)
- `characteristicJudgedState` — what kind of setback this category recognises
- `requisiteStandard` — whose warrant makes it count
- `defaultHorizon` — the time scale the category normally judges over

These are the category-level counterparts of `hasBearer`, `judgesState`, `assessedBy`, `standard`, `atHorizon` on `HarmDetermination`. They pass the holder test cleanly: they describe the concept, not the act or the output.

---

## 3. Properties already in `ho-def.ttl` you may have missed

`ho:neighborNote` (how this category differs from the one it is most confusable with), `ho:saturationNote`, `ho:status`, `ho:nodeType`, `ho:topConceptJustification`, `ho:dissent`/`ho:concernsConcept`/`ho:opposingTradition`, `ho:clashesWith` (member↔member). These are pipeline/structural rather than semantic, but `neighborNote` is effectively a *perspective-relative* boundary statement and belongs in any answer about category↔perspective description.

---

## 4. The tests to run before minting any of them

From the S42 naming review and the placement test:

1. **Direction in the name** (subject-verb-object), for every object property.
2. **One relation per name** — split `remedialJurisdiction`, `salienceThreshold`, `causalAttributionModel`.
3. **Singular OWL range** — reify qualified individuals rather than plural-valued names.
4. **Repeatable and time-indexed unless proven otherwise**, matching `heldBy`/`usedBy`.
5. **Reuse an existing vault name** before inventing a synonym (`standardOfProof`, `moralCircle`, `falsifiers`).
6. **No evaluative name on the lens** — an evaluative claim is an Assessment with `assessedBy`.
7. **No duplicate of a derivable fact** — this is what kills or demotes `framedByPerspective` and the hand-stored inverse.

---

## Recommended minimal set

If P9 resolves to "both," the smallest coherent addition is:

`ho:categoryFunction` (enumerated: classify/respond/both) → `ho:remedialPosture` (required only for respond/both) → `ho:governancePosture` (makes the containment test computable) → `ho:framedByPerspective` (object property, only if it says something `skos:inScheme` does not) → the five narrative P9 properties → `ho:hasVocabulary` logged at last.

Everything remedy-specific (`RemedyType`, `remedyEnforceability`, `closureStatus`, `RemedialObligation`) should stay where 2026-11-28 put it.
<!-- copilot-message {"tools":["obsidian-copilot_miyo_search (other)","grep (search)","glob (search)","read (read): copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/schemas/15-property-spec.json","read (read): 01_Harm_Ontology_Engine/v0.03.01/Harm Ontology v0.03.01 Draft Model.md","read (read): 01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Design Note - Generative Council Instrument - Persona Instantiation Conversational Dynamics and Modularization.md","read (read): 01_Harm_Ontology_Engine/v0.03.01/05_Schema_and_Technical/ho-def.ttl","read (read): 03_Ideas_and_Inquiries/Braindumps/_Unfiled Ideas/The Common Core Is a Questionnaire - Five Slots Every Harm Category Fills.md","grep (search): copilot/copilot-conversations/harm upper property families.md"]} -->
[Timestamp: 2026/12/10 08:35:47]