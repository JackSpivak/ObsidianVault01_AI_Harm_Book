---
type: design-note
status: decided-in-design
version: v0.03.01
created: 2026-12-11
tags: [harm-ontology, design-note, pipeline-v4, enumeration, deliberation, hierarchy, engagement, decided]
related:
  - "[[Design Note - Enumeration and Dialog Rules - Sequence, Rationale, Effects and Side Effects (review)]]"
  - "[[Design Note - Generative Council Instrument - Persona Instantiation Conversational Dynamics and Modularization]]"
  - "[[Decisions_Log]]"
  - "[[Handoff - Deliberation Stage]]"
  - "[[Handoff - Mapping Edges and Catalog Conformance]]"
  - "copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/02b-deliberator.md"
  - "copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/03b-hierarchy.md"
---

# Design Note: Dialog and Enumeration Mechanics (decided)

## Status and scope

This note records the **settled design** for how the council enumerates, deliberates and assigns hierarchy. It is the decided counterpart of [[Design Note - Enumeration and Dialog Rules - Sequence, Rationale, Effects and Side Effects (review)]], which reviews the rules as they were written and decides nothing. Where that review's section 8 asked the author to decide, the answers are recorded here.

Each decision carries its rationale, its amendments in order, and an explicit implementation status. "Decided" means the author agreed it. It does not mean the code enforces it. The status line under each decision says which is which.

The settled rows live in [[Decisions_Log]] (2026-12-11). This note holds the reasons.

## 1. Admission of suggested upper classes (Decision 1B)

**Decision.** A catalog may hold an upper class that no tradition in the council names, provided the traditions are consistent with it. Such a class is flagged `ho:nodeType` = `editorialUpperClass`.

**Why.** The 2026-12-10 run produced 21 concepts and zero `skos:broader` edges. Under attested-only admission, nothing above the concepts could ever be created, so the flat result was guaranteed by the rule, not discovered in the traditions. Admitting suggested classes is the only way to give the catalog a hierarchy without inventing content silently.

**Guards (all required).**
1. *Flag.* The class carries `editorialUpperClass`. A suggested class without the flag fails the exporter's `invalid_node_type` check and is never emitted as attested.
2. *Justification.* `ho:topConceptJustification` states why the grouping is defensible. If that cannot be written honestly, the node is not created.
3. *Falsifier.* The justification names what would show the grouping wrong: a tradition drawing the line elsewhere.
4. *Exemptions.* An editorial class is exempt from `ho:authorFigure` and `ho:verbOfInjury` (`editorial_upper_class_exemptions` in the spec), because no author named it.
5. *Label.* Its `skos:prefLabel` is a grouping name the pipeline coined, not a term a tradition used.

**Worked example.** The Peripatetic concepts AC-01 (habituated character deformation), AC-02 (pleonexia) and AC-03 (akrasia) share no named genus. A suggested node "Harm to the agent's own moral condition" would govern them, with its justification resting on the locus of injury (the agent's disposition), not on a shared mechanism.

**Open within this decision.** Whether the 150–250 word budget applies to editorial nodes. And the locus axis: P7's containment test must name its axis (mechanism, locus or remedy) before it can accept a locus genus such as "harm to the polity". Without that, a suggested node cannot yet be created.

**Status.** Settled (design). Not implemented: no stage creates a suggested node.

## 2. Abstraction as a second duty (Decision 2B)

**Decision.** A catalog must be concrete and must also carry the grouping its traditions draw. A flat list of concrete harms is an incomplete catalog, not a neutral result.

**Why.** The Anti-Reductionist rule, read as forbidding abstraction, made a flat catalog the correct output. The author's objection: a flat list hides the grouping the traditions themselves draw (harms to character, to relations, to the polity). The rule is read as forbidding *unjustified* abstraction. An upper class with a stated basis is admissible, and Decision 1's guards supply that basis.

**Consequence.** The 2026-12-10 result of zero `broader` edges is recorded as an incomplete catalog to repair, not as a correct flat result.

**Status.** Settled (design). Module wording is not yet changed to say this.

## 3. Hierarchy after all leaves exist (Decision 3B)

**Decision.** A dedicated stage, **03b-hierarchy**, runs after `03-perspective-iterator` and before `04-metadata-populator`. It is the only stage that assigns `broader_ids`. Stage 03 stays synthesis-only.

**Why.** Placement is judged against the full set of leaves. A parent chosen while leaves are still forming is chosen before the evidence for it exists, which is the order P7 warns against. A parent proposed early also tends to be written to fit whichever children appeared first, and that makes the 1B justification hard to write honestly. Keeping placement out of 03 avoids overloading the stage that already owns dispositions and the `concepts` array.

**Cost.** One more stage and one more ledger write, and a stage-numbering suffix.

**Hint signal.** Requirements, not options:
1. *Capture (stage 02).* A member's own words that identify a higher-level group any harm falls under are recorded as `candidate_parent_hints`. The gate is loose: any phrasing, a single grouping counts, and a contrast between two groupings is not required. `basis` quotes the member's words. An enumerator's own inference from shared mechanisms is not a hint. Empty is normal.
2. *Record.* The field is optional in the schema; absence means no hints were recorded.
3. *Use (03b).* Every hint is adopted (its `hint_id` appears in some concept's `origin_hint_ids`) or rejected (a `hint_rejections` record with a reason). None may be silently ignored.

**Why the gates are asymmetric.** The hint gate is loose and the placement gate is strict. A missed hint is lost signal. A wrong hint is filtered at placement, where it must meet the 1B guards. So strictness belongs where a claim is made, not where a lead is noticed.

**Amendment: origin trace.** A concept whose parent was adopted from a hint records the adopted `hint_id`s in `origin_hint_ids`. `broader_ids` keeps its shape, so the exporter and existing consumers are unaffected. This is what makes the no-silent-ignore rule checkable.

**Status.** Settled (design). Implemented: hint field, origin trace and rejection record in the schema and exporter; gates G-H2, G-H3 and G-H6 as scripts with eight passing regression cases; one runner. Prose only: G-H1 (order), G-H4 (editorial guards), G-H5 (attested citation). Not implemented: the verbatim check that `basis` quotes a member's words. No run has yet reached 03b.

## 4. Participation and the initial round (Decision 4)

**Decision.** Every seated member speaks once in the initial round. Silence cannot count toward the quorum.

**Why the question was not a quorum threshold.** The first framing was a participation floor, for example half the roster. The author's objection was that a floor treats the symptom. The 2026-12-10 run passed its quorum with 6 turns while 5 of 11 members never spoke. The cause is upstream: the next-speaker rule (P15) selects by connection only, so a member with no rival and no open objection is never reached. A council that cannot hear all its members is not delivering the reason for convening it.

**Mechanism.**
1. *Initial round.* Every seated member takes one turn, in seeded order. The first speaker opens with `turn_kind` = `opening`; the rest with `spontaneous`.
2. *A rival is a live target only after it has spoken.* Attacking an unspoken member is not a response, so an unspoken member's rival is not yet a target.
3. *Spontaneous openings are constrained.* A member with no live target opens through a secondary principle, diagnostic or textual case, not the tradition's most recognisable trope (P2).
4. *Rival graph governs responses, not access.* After round 1, P15 selects speakers over a roster that has all spoken.

**Amendment 1: re-offer.** A claim that no member engaged in its own round is offered in the next round to a seeded responder drawn from every member except its author. The seed is the run seed with the round number in its derivation, so no new seed is introduced and the run stays replayable from one value.

**Amendment 2: substantive engagement, and the limit.**
- *Engagement is not vetting.* The mechanism produces engagement. Vetting would be a judgement about the claim, which the mechanism does not make. The log and modules use "engaged" and "substantive engagement", never "vetted".
- *Substantive means naming the step.* A response counts only if it names a specific premise, scope, mechanism or step of the claim. A bare "agreed" does not count; an acknowledgement that names the step does. The guard exists because a quota on responses would reward manufactured agreement. The author's point was that the risk is a run tuned to produce hits to pass the gates, not a run that tests claims.
- *Response kinds.* Confirmation, qualification, acknowledgement, challenge, expansion, extension and reframing. The list is open.
- *Re-offer limit: two rounds.* A claim still unengaged after two re-offers is no longer offered. The record shows it went unengaged. The two-round figure is an invented floor, labelled as such, like the turn floors in G-D5.

**Amendment 3: engagement can seed follow-up.** This is an *expansion* of engagement's functions, not a change in what it is for. Engagement still tests, qualifies and sharpens claims. A substantive engagement may also prompt a later contribution from another member, and that contribution may introduce a new HarmCategory. The follow-up's content is non-deterministic: the rule fixes that it is offered, to whom (seeded), and in which round, not what it says.
- A follow-up is a new claim-chain and is not counted against the two-round re-offer limit.
- Its origin is recorded (`prompted_by_turn_id`), so a category that arrives this way can be traced to the engagement that prompted it.

**Why engagement has value beyond new categories.** A run that engages a claim and finds nothing new has still done its work: the claim was tested, sharpened, qualified or withdrawn. A metric that counts new categories alone would reward the wrong behaviour, and must not be the sole measure of a deliberation's value.

**Status.** Settled (design). Not implemented: 02b Phase 1 and speaker selection now describe the rule, and the turn schema carries `turn_kind`, `prompted_by_turn_id`, `engages_claim_turn_id`, `substantive` and `seeded_choice`. Gates G-D9 (initial round complete), G-D10 (re-offer bound) and G-D11 (substantive engagement) are written as prose in the module and have no checker. Not yet tested on a real run.

## 5. Stage relationships

| Stage | Owns | Does not |
|---|---|---|
| 02 enumerator | raw inventory, `candidate_parent_hints` | place concepts, build `concepts`, infer groupings |
| 02b deliberator | turns, engagement, deltas, dissents | write `concepts` or `broader_ids` |
| 03 iterator | concepts (synthesis), delta dispositions | place hierarchy |
| 03b hierarchy | `broader_ids`, `origin_hint_ids`, suggested parents, `hint_rejections` | add leaves |
| 04 metadata | prose properties | assign structure |
| 05 exporter | TTL, report | adjudicate content |

## 6. Open items

- **Locus axis (P7).** Needed before a suggested node can be created. Blocks 1B in practice.
- **Word budget for editorial nodes.** Not decided.
- **Verbatim `basis` check.** Not implemented. Nothing verifies a quoted hint matches a member's words.
- **Real-run evidence.** No run has tested 02b under the new rules or reached 03b. Whether the hint field is populated in practice is unknown.
- **Metric.** No report should present category count as the headline result of a run.
