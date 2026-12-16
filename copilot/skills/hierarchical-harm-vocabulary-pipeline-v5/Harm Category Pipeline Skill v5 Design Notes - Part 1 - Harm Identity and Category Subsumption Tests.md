---
fileClass: Idea
type: note
status: developing
bookmark: draft
canonical_id: hcp-v5-design-notes-harm-identity-subsumption
tags: [ontology/harm, design-notes, harm-identity, harm-classification, taxonomy, harm-category-pipeline, HISL]
aliases: [Harm Identity and Category Subsumption Tests, HCP v5 Design Notes Part 1]
created: 2026-12-15
updated: 2026-12-15
---

# Harm Category Pipeline Skill v5 Design Notes - Part 1 - Harm Identity and Category Subsumption Tests

*Record of realizations/insights/distinctions/structural resolutions distilled from a pasted conversation snippet provided in this session (not a saved transcript file). Each entry gives source wording quoted from that pasted snippet, with cuts marked `…`. Four framings follow each entry: what it **extended**, what it **accomplished**, what it **enabled the model to represent**, and what was **distinctive**. A **Discussion** follows each entry. Nothing here is logged in [[Decisions_Log]] yet. Source: pasted conversation snippet (user/assistant) provided 2026-12-15; "arms"/"horn" in the source appear to be voice-to-text transcriptions of "harms"/"harm". Related: [[01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Harm Ontology v0.03.01 Design Notes - Part 1 - Assessment Architecture and Core Realizations|Harm Ontology v0.03.01 Design Notes - Part 1]], [[01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Harm Ontology v0.03.01 Design Notes - Part 2 - Harmfulness, Imagined Harm and Causal Chains|Harm Ontology v0.03.01 Design Notes - Part 2]], [[01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Harm Ontology v0.03.01 Design Notes - Part 3 - Disciplinary Causal Chain Framings and Crosswalk|Harm Ontology v0.03.01 Design Notes - Part 3]].*

## 1. From object/method/cause triad to token-vs-type harm identity

**Source wording (user):** "If one tries to determine if two arms are actually identical you might consider whether they have , first the same object of harm, second the same method or mechanism of harm, third the same cause or perpetrator of harm.  …  What other tests might be necessary or sufficient to determine whether two arms were identical to one another or not"

**Source wording (assistant):** "Determining whether two harms are numerically identical (the exact same token event/instance) versus qualitatively identical (the same type/class of harm) requires examining additional structural, normative, and spatiotemporal dimensions beyond object, mechanism, and cause. … In short: Object, Mechanism, Cause, and Spatiotemporal Coordinates establish whether two harms refer to the same physical/historical event, while Violated Interest (Normative Lens), Counterfactual Magnitude, and Intentional Structure establish whether they constitute the same harm rather than two distinct harms co-occurring within a single event."

- **Extended:** Extends the user's seed triad (object of harm, method/mechanism of harm, cause/perpetrator of harm) into a fuller identity test.
- **Accomplished:** Splits "identical harm" into two different questions: numerical/token identity (same event/instance) and qualitative/type identity (same class of harm). Shows the triad is necessary but not sufficient for either.
- **Enabled the model to represent:** Same-event identity and same-kind identity as distinct determinations with different required dimensions; and the case where one event contains two distinct harms.
- **Distinctive:** The triad locates a harm candidate, but spatiotemporal coordinates are needed for token identity, while normative/evaluative and counterfactual/intentional structure are needed to tell whether one event constitutes one harm or multiple co-occurring harms.

**Discussion.** The source examples make the split concrete. For token identity, same victim/mechanism/perpetrator is not enough: punching the same person the same way on Monday vs. Tuesday are distinct instances (temporal bounds), and bruising the left vs. right arm in one altercation differs by spatial locus. For "same harm" within an event, the source shows that one physical act can produce distinct harms under different violated interests: wrongfully seizing a craftsman's tools is both a property harm (loss of asset) and a capability/livelihood harm (inability to work). The same act can also be classified differently by disciplinary/normative frame (legal tortious interference; Stoic moral corruption/kakia; epidemiological acute physical trauma). The source also separates baseline/magnitude (stealing $100 from a billionaire vs. from someone whose rent is due: same object/mechanism/perpetrator, different welfare delta) and intentional structure (deliberate vs. accidental toxin dose: same pathology, distinct moral/legal harms). The source's summary matrix:

| Test Dimension | Necessary for Token Identity? | Necessary for Type Identity? | Combined Sufficiency |
| --- | --- | --- | --- |
| 1. Object / Victim | Yes (must be the exact same entity) | No (must only be the same class of entity) | Necessary, not sufficient |
| 2. Mechanism / Method | Yes | Yes | Necessary, not sufficient |
| 3. Cause / Perpetrator | Yes | Conditional (often abstracted away in pure outcome taxonomies) | Necessary, not sufficient |
| 4. Spatiotemporal Coordinates | Yes (must overlap completely) | No | Required for token identity |
| 5. Violated Interest / Normative Lens | Yes (prevents conflating distinct harms from one act) | Yes | Jointly sufficient when paired with 1–4 and 6 |
| 6. Counterfactual Delta & Intent | Yes | Yes (for moral/legal equivalence) | Completes the identity test |

## 2. Nine qualitative dimensions for harm-type identity

**Source wording (user):** "Yes. Let's narrow the same question to the qualitative tests regarding the type or classification of harm itself"

**Source wording (assistant):** "When narrowing strictly to qualitative (type-level) identity… spatiotemporal coordinates and specific named individuals drop out. You are testing whether the structural and normative essence of Harm Type $A$ is indistinguishable from Harm Type $B$. … Sufficiency Rule for Type Identity: Two harm types are qualitatively identical if and only if they share the same Object Class, Mechanism Type, Cause Type, Violated Good, Evaluative Lens, Modal/Temporal Profile, Agential/Consent Posture, Baseline Type, and Emergent Scope. If any single dimension differs, one type is either a subtype of the other (hyponymy), an orthogonal cross-classification (intersection), or a distinct taxon altogether."

- **Extended:** Extends the token/type split by giving the type-level test its own full dimension set, with the object/mechanism/cause triad retained only as class-level dimensions.
- **Accomplished:** Replaces event-level individuation (named individuals, spatiotemporal coordinates) with qualitative dimensions that define a harm type's structural and normative essence.
- **Enabled the model to represent:** Harm-type identity as a 9-dimension sufficiency test, and dimension divergence as a principled signal for subtype, orthogonal cross-classification, or distinct taxon.
- **Distinctive:** "Same kind of harm" is not settled by same object class/mechanism/cause; it also depends on what good is violated, under which evaluative lens, with what modal/temporal profile, agential/consent posture, baseline standard, and emergent scope.

**Discussion.** The source keeps the original triad but re-types it (Object Class, Mechanism Type, Cause Type) and adds six qualitative dimensions. The examples show why each added dimension is load-bearing:

| Dimension | Core Diagnostic Question | Example of Divergence (Holding 1–3 Constant) |
| --- | --- | --- |
| 1. Object Class (Given) | What kind of entity is affected? | Individual vs. Ecosystem vs. Institution |
| 2. Mechanism Type (Given) | By what process does the disruption operate? | Coercion vs. Deception vs. Physical Force |
| 3. Cause Type (Given) | What category of agent/factor initiates it? | Autonomous System vs. Human vs. Natural Event |
| 4. Violated Good | Which specific capability, right, or value is impaired? | Bodily Integrity vs. Autonomy vs. Property |
| 5. Evaluative Lens | Which normative framework grounds the harm judgment? | Legal Tort vs. Capability Approach vs. Virtue Ethics |
| 6. Modal/Temporal Profile | What is its duration, reversibility, and certainty? | Acute/Reversible vs. Chronic/Permanent vs. Pure Risk |
| 7. Agential/Consent Posture | What intentionality or consent relation defines it? | Purposeful Exploitation vs. Negligence vs. Consensual |
| 8. Baseline Type | Against what standard is the deficit measured? | Counterfactual Worsening vs. Objective Threshold |
| 9. Emergent Scope | Is the impairment individual or systemic/relational? | Private Loss vs. Institutional/Civic Degradation |

Concrete pressure-tests from the source: spyware surveillance by a state agency can split into political-autonomy harm vs. dignitary/privacy harm (different violated good). Deceptive financial advertising can be fraud (legal/economic) vs. epistemic corruption (virtue-theoretic/Stoic) under different evaluative lenses. The same chemical inhalation can be acute reversible irritation, latent irreversible carcinogenesis, or pure probabilistic risk (modal/temporal profile). Withholding life-sustaining treatment can be battery/homicide or no moral/legal harm at all depending on consent/posture. Withholding food from a malnourished child (threshold/deprivation) differs from poisoning a healthy child (historical/counterfactual affirmative impairment). Algorithmic price discrimination can be individual financial extraction or systemic/group-level discriminatory stratification (emergent scope).

## 3. Category membership as subsumption, not equivalence

**Source wording (user):** "This is great. Now a slightly different question: if I were not comparing two different types of harm but rather if I was trying to characterize a particular type of horn and determine whether it belonged in an existing category of harm are these same tests the ones that I would use"

**Source wording (assistant):** "Yes—the exact same nine qualitative dimensions apply, though the logical operation shifts from equivalence testing ($Harm_A \equiv Harm_B$) to subsumption testing ($Harm_{candidate} \sqsubseteq Category_{existing}$). … you are testing whether the candidate's values on every dimension fall within the defined boundaries (or as narrower specializations) of the target category. … For each of the nine dimensions, compare the candidate harm against the parent category's specification: Valid Subsumption (Is-A) … Invalid Subsumption (Exclusion) … Open Dimension (Inherited Generality)."

- **Extended:** Extends the 9-dimension type-identity test from peer comparison to category placement.
- **Accomplished:** Reframes classification as constraint satisfaction/subsumption: a candidate belongs when it satisfies every constrained dimension of the target category and contradicts none.
- **Enabled the model to represent:** Category membership decisions as dimension-by-dimension checks with three outcomes (specialize/pass, conflict/fail, open/inherit), rather than as holistic similarity judgments.
- **Distinctive:** The same dimensions do different logical work: exact match across all dimensions supports equivalence; constrained-match/narrower-value supports membership; a conflicting constrained value blocks membership.

**Discussion.** This move matters because "same tests?" could otherwise be read as "same decision rule." The source keeps the feature signature stable but changes the operator. The category defines necessary constraints on some dimensions and leaves others open; a candidate can be more specific than the category on a constrained dimension and still belong. The source's examples: if a parent category specifies `Mechanism = Deception`, then `Deepfake Impersonation` passes as a subtype (valid subsumption). If a parent specifies `Agential Posture = Intentional/Malicious`, then `Accidental/Negligent` fails (invalid subsumption) even when object, mechanism, and violated good match. If the parent leaves `Cause Type = Any`, any valid cause value passes (open dimension). This makes classification auditable: a placement can be explained by naming which dimensions were constrained, which were specialized, and which were open.

## 4. Placement tests for taxonomy insertion

**Source wording (assistant):** "Three Additional Placement Tests Specific to Categorization … 1. The Genus–Differentia Test … Place the candidate under the most specific category (lowest common ancestor) whose constraints it fully satisfies… 2. Polyhierarchy vs. Single-Parent Placement … designate one of the nine dimensions… as the primary taxonomic spine, and record the remaining dimensions as non-hierarchical properties/attributes. 3. Boundary vs. Category-Creation Test (Lumping vs. Splitting) … Widen… only if… accidental over-restriction. Create a Sibling Category… If the diverging dimension changes the normative, causal, or remedial logic of the harm… Practical Characterization Workflow … Profile… Filter… Check… Resolve Granularity."

- **Extended:** Extends the subsumption check with the structural decisions needed when inserting a candidate into an actual taxonomy.
- **Accomplished:** Separates "does it fit?" from "where does it go, under what parent, and does it force a taxonomy revision?"
- **Enabled the model to represent:** Taxonomy placement as a controlled workflow: most-specific parent selection, spine-vs-attribute choice for cross-cutting harms, and explicit lump/split decisions when a constraint conflicts.
- **Distinctive:** A candidate can satisfy subsumption for several nested categories; placement still requires choosing the lowest satisfying parent and deciding whether a divergent dimension is an accidental boundary or a real taxonomic split.

**Discussion.** The source adds three placement tests that go beyond the 9-dimension signature:

1. **Genus–Differentia (most specific parent).** A candidate may pass constraints for nested categories at once (Harm → Psychological Harm → Epistemic Manipulation). Place it under the lowest common ancestor it fully satisfies; the added specificity on one or more dimensions becomes its differentia.
2. **Polyhierarchy vs. single-parent placement.** Cross-cutting harms can satisfy two branches (algorithmic redlining: Economic/Material Harm by violated good; Systemic/Group Discrimination by emergent scope). If the taxonomy is a strict single-parent tree, one dimension (typically Violated Good or Evaluative Lens) must be chosen as the primary taxonomic spine, with other dimensions recorded as non-hierarchical properties/attributes.
3. **Boundary vs. category creation (lump vs. split).** If a candidate satisfies 8 of 9 constraints but diverges on one, widen the existing category only when the diverging dimension was an accidental over-restriction. Split/create a sibling when the divergence changes normative, causal, or remedial logic (e.g., merging pure risk exposure into realized bodily injury breaks downstream legal/medical reasoning).

The source also gives a practical workflow:

1. **Profile the candidate:** assign values across all 9 dimensions.
2. **Filter by Evaluative Lens & Violated Good:** match top-level branches sharing normative framework and target good.
3. **Check constraint satisfaction:** verify the remaining 7 dimensions do not violate hard branch restrictions.
4. **Resolve granularity:**
   - all 9 match an existing leaf node → map as equivalent/synonym (no new class needed)
   - all parent constraints pass, but candidate adds specificity on $\ge 1$ dimension → insert as child subclass
   - a core constraint conflicts → place in sibling branch or mint a new category

## Open items arising from these notes

- Which of the 9 qualitative dimensions are mandatory fields vs. optional annotations in the Harm Category Pipeline Skill v5 schema/ledger (and which may be left "open" by default at higher taxonomy levels)?
- Which dimension should be the primary taxonomic spine for the pipeline's harm-category hierarchy (Violated Good, Evaluative Lens, or another), and which dimensions should be cross-cutting properties when polyhierarchy is not used?
- How should token identity be represented in pipeline artifacts (if at all), given the pipeline primarily handles harm types/categories rather than event instances?
- How should "co-occurring distinct harms within one event" be represented so a single act (e.g., tool seizure) can map to both property and capability/livelihood harm without being collapsed?
- What counts as a "core constraint" for lump-vs-split decisions in this pipeline (the source gives the rule, but the project needs explicit criteria per dimension)?
- Should Evaluative Lens be an intrinsic part of a harm type's identity in this ontology, or a separate assessment/perspective layer attached to a harm claim (this affects where cross-framework cases like fraud vs. epistemic corruption live)?
- How should probabilistic/risk harms (modal profile = pure risk/exposure, no manifested pathology) be handled relative to realized-harm categories in the v5 pipeline?
- The source triad names "cause/perpetrator"; the type-level version names "Cause Type". The pipeline needs a clear rule for when agent/perpetrator is required vs. abstracted away (the source notes it is conditional for type identity).
