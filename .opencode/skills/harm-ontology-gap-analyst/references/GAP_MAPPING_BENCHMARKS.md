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
