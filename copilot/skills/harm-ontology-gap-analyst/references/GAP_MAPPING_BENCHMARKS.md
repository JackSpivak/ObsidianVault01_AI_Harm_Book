# Gap Mapping Benchmarks & Schema Extensions

This reference documents the four institutional gap groups identified by benchmarking the Harm Ontology against real-world evaluative frameworks (CBA, HRIA, EIA, PRA, Capability Approach, Antitrust Economics, Constitutional Review, LCA, Clinical Bioethics, Algorithmic Impact Assessments).

## 1. Institutional Mandate & Enforcement Authority
*Bridges abstract perspective traditions with real institutional power and legal standing.*
- **Classes:** `InstitutionalMandate`, `EnforcementAuthority`, `LegalStanding`
- **Attributes:** 
  - `statutoryBasis` (`xsd:string` / URI reference)
  - `enforcementPower` (`{ advisory · binding · veto · civilPenalties · criminalSanctions }`)
  - `hasEnforcementAuthority` (object property → `EnforcementAuthority`)
  - `jurisdictionalScope` (domain / region reach)

## 2. Methodological Metric Specification (Valuation & Currency)
*Defines how frameworks measure and aggregate trade-offs (e.g., monetization vs. rights thresholds).*
- **Classes:** `ValuationMethodology` (e.g., CostBenefitMonetization, CapabilityIndex, DeontologicalThreshold), `TradeoffRule`
- **Attributes:**
  - `valuationCurrency` (`{ monetary · qaly · ordinalScore · narrative · binaryThreshold }`)
  - `permitsIncommensurableTradeoffs` (`xsd:boolean`)
  - `aggregationFormula` (`xsd:string`)

## 3. Procedural Lifecycle & Trigger Rules
*Captures temporal and operational gating rules mandating when an assessment occurs.*
- **Classes:** `AssessmentTrigger`, `ProceduralMilestone` (`{ PreDeployment · PostIncident · AnnualReview · MergerFiling }`)
- **Attributes:**
  - `mandatoryTrigger` (object property → `AssessmentTrigger`)
  - `triggerThreshold` (`xsd:string` / numeric value)
  - `assessmentTiming` (`{ exAnte · exPost · continuous }`)
  - `deadlineDuration` (`xsd:duration`)

## 4. Remedial Closure & Prescriptive Output
*Connects assessment verdicts (`Harmful / Beneficial`) to mandated organizational or legal corrections.*
- **Classes:** `RemedialObligation`, `PrescriptiveOutput` (`Injunction`, `MandatedMitigation`, `Divestiture`, `ProtocolModification`, `WarningLabel`)
- **Attributes:**
  - `generatesRemedy` (object property → `RemedialObligation`)
  - `remedyEnforceability` (`{ selfRegulating · courtOrdered · statutorilyEnforced }`)
  - `mitigationRequirement` (`xsd:string`)
  - `closureStatus` (`{ Open · UnderReview · Remedied · Closed }`)

## Provenance of these gap groups

Added 2026-11-28 at the author's request. Both entries below are recorded as they were given in chat, with the prompt that produced each one.

### Origin of the gap analysis

**Prompt (author, 2026-11-28):** "what conversation and location in that conversation initiated this gap analysis"

**Response (Obsidian Copilot, 2026-11-28):**

> The gap analysis was initiated in the chat saved as `copilot/copilot-conversations/agent__2_plus_2@20261121_211527.md` (topic: "HarmOntology Gap Identification Skill Design", 2026-11-21).
>
> The initiating prompt is at about line 395. You asked the assistant to compare and map the brief research it had just performed, "internal to LLM", against the Harm Ontology, and to identify gaps that would stop the ontology representing particular instances of PerspectiveType, which you described as an EvaluativeFramework or Lens.
>
> The four gaps appear at about line 400, which is where the assistant's answer begins. Those are the groups we now call mandate and enforcement, metric and valuation, procedural lifecycle, and remedial closure. The frameworks that prompted them were cost-benefit analysis, human rights and environmental impact assessments, algorithmic audits and clinical bioethics.
>
> The later structuring into a schema happened in the same chat, around line 506, when you asked for the four categories to be condensed into a schema of missing elements. The session record is [[2026-11-21 Harm Ontology Searchlight and Gap Session]], which lists these steps in order.

Transcript: [[copilot/copilot-conversations/agent__2_plus_2@20261121_211527]]

### Which perspective contributed each attribute

**Prompt (author, 2026-11-28):** "do we know which of the attributes were contributed as gaps identified by what perspective"

**Response (Obsidian Copilot, 2026-11-28):**

> The vault records which frameworks the gap groups were benchmarked against, but not which perspective contributed each attribute.
>
> The source is the file above, `GAP_MAPPING_BENCHMARKS.md`. It states that the four groups were identified by benchmarking against frameworks such as CBA, EIA, PRA, the capability approach, antitrust economics, constitutional review, LCA, clinical bioethics and algorithmic impact assessments. Each group is described as a bridge from abstract traditions to institutional practice.
>
> So the contribution is at the level of the group, not the attribute, and the mapping is to institutional frameworks rather than to the lenses in our `PerspectiveType` set. For example, `valuationCurrency` cites cost-benefit and capability frameworks, but the file does not say which of those is the source of each value.
>
> If you want per-attribute provenance for the S27 decisions, the next step is to trace each attribute to a named framework and a source, and mark any that have no source.

Transcript: [[copilot/copilot-conversations/agent__2_plus_2@20261121_211527]]

### Still open

Per-attribute provenance (which framework or perspective each attribute came from) has not been traced. This is a pre-condition for S27 placement, as noted in the ledger.

## Method: how the gaps were identified

Recorded 2026-11-28 at the author's request. This describes the method as it was performed on 2026-11-21 in the transcript above. It is a record of what was done, not a validated procedure. Each step is marked as done or not done.

### Steps

1. **Frame the frameworks.** Build a table of real-world evaluative frameworks, with the basis, purpose, typical domains, users, bodies and scale of use. *Done (lines 380–390 of the transcript). Source: the model's own knowledge, not verified.*
2. **Frame the target.** Ask what the model must represent to hold each framework as a `PerspectiveType`, treating it as an EvaluativeFramework or Lens. *Done (line 395 of the transcript).*
3. **Ask three questions per framework.** (a) What does the framework need in order to operate in practice? (b) Does the current model already have a place for that need? (c) If not, what is the smallest addition that would hold it? *Done in the transcript, not as a written checklist.*
4. **Record each gap in four parts.** Real-world need; what the model lacks; proposed remedy; and the node the remedy is attached to. *Done for four gaps. The node was not tested in the transcript (see Weaknesses).*
5. **Group the gaps.** Cluster the recorded gaps into a small number of categories. *Done: four categories (mandate and enforcement, metric and valuation, procedural lifecycle, remedial closure).*
6. **Verify each claim about the model against its source file.** *Not done. Claims about existing v3 elements were made from memory of the draft.*
7. **Verify each framework against a source.** *Not done. The framework table is unverified.*
8. **Test coverage: does every framework land in at least one gap, and does every gap trace to a framework?** *Not done in the transcript.*

### Three worked examples

**Cost-Benefit Analysis (CBA).**
- Need: a common unit that makes costs and benefits comparable, such as money, QALYs, or an ordinal score.
- Model lacks: a structured slot for the valuation method or currency. The transcript states that v3 has `commensurability` under epistemic properties. *Not checked against the file.*
- Remedy proposed: a `valuationCurrency`-type property on `PerspectiveType`.
- Node tested: no. Later decided as an enumeration on `AssessmentProcedure`, in Group 2.

**Environmental Impact Assessment (EIA).**
- Need: a statutory mandate, a binding veto, and an enforcing body.
- Model lacks: any statutory standing on `PerspectiveType`. The transcript notes that `lineage`, `foundationalCommitments` and `disciplines` do not cover this.
- Remedy proposed: `statutoryMandate` or `enforcementAuthority` on `PerspectiveType`.
- Second gap raised: when an assessment must happen (trigger). Became procedural lifecycle, Group 3.
- Node tested: no. Later decided as Group 1 on `AssessmentProcedure`, with issuing and enforcing organizations.

**Clinical Bioethics (principlism).**
- Need: an output that binds, such as a halt, a protocol change, or a mandated modification.
- Model lacks: a class for the remedy an institution must issue. The transcript notes that v3 records verdicts (Harmful, Beneficial, and so on) and stops there.
- Remedy proposed: a `Remedy` or `PrescriptiveOutput` class linked from the assessment.
- Node tested: no. Later decided as `AssessmentOutput` → `RemedialObligation`, with `closureStatus` on the obligation.

### Weaknesses to correct before reuse

- **Remedies were placed on the wrong node first.** Every first remedy was attached to `PerspectiveType`. The placement decisions of 2026-11-28 corrected that. The method has no step that forces this check, so step 4 should be extended to require a placement test (see [[Decisions_Log]] 2026-11-28, S28).
- **Claims about the model were not checked.** Step 6 is the most important missing step.
- **Coverage was not tested.** Step 8 would show whether the four groups are complete, or whether some frameworks fit none of them.
- **Only three of the ten frameworks were worked through.** The rest were not recorded as covered or not covered.

### Status

Step 5 produced the four gap groups that S27 now places. Steps 6, 7 and 8 must be done before the groups are treated as validated. Step 4 needs the placement test added before the method is reused on new frameworks.
