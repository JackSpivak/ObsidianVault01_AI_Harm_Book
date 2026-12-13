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

> **Token superseded (v5, 2026-12-12).** `editorialUpperClass` is the v3/v4 name. The v5 schema permits only `editorialBroaderHarmCategory` (exemption key `editorial_broader_harm_category_exemptions`), and no ledger carries the old value. Recorded in `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/CHANGELOG.md`, Edit 2. This note is otherwise unchanged.

**Why.** The 2026-12-10 run produced 21 concepts and zero `skos:broader` edges. Under attested-only admission, nothing above the concepts could ever be created, so the flat result was guaranteed by the rule, not discovered in the traditions. Admitting suggested classes is the only way to give the catalog a hierarchy without inventing content silently.

**Guards (all required).**
1. *Flag.* The class carries `editorialUpperClass`. A suggested class without the flag fails the exporter's `invalid_node_type` check and is never emitted as attested.
2. *Justification.* `ho:topConceptJustification` states why the grouping is defensible. If that cannot be written honestly, the node is not created.
3. *Falsifier.* The justification names what would show the grouping wrong: a tradition drawing the line elsewhere.
4. *Exemptions.* An editorial class is exempt from `ho:authorFigure` and `ho:verbOfInjury` (`editorial_upper_class_exemptions` in the spec), because no author named it.
5. *Label.* Its `skos:prefLabel` is a grouping name the pipeline coined, not a term a tradition used.

**Worked example.** The Peripatetic concepts AC-01 (habituated character deformation), AC-02 (pleonexia) and AC-03 (akrasia) share no named genus. A suggested node "Harm to the agent's own moral condition" would govern them, with its justification resting on the locus of injury (the agent's disposition), not on a shared mechanism.

**Open within this decision.** Whether the 150–250 word budget applies to editorial nodes. And the locus axis: P7's containment test must name its axis (mechanism, locus or remedy) before it can accept a locus genus such as "harm to the polity". Without that, a suggested node cannot yet be created.

**Status.** Settled (design). Not implemented: no stage creates a suggested node. The first 03b run (2026-12-12) created only attested genera, because P7 is unresolved; see §3.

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

**Status.** Settled (design). Implemented: hint field, origin trace and rejection record in the schema and exporter; gates G-H2, G-H3, G-H5 and G-H6 as scripts with fourteen passing regression cases; one runner; the verbatim check that `basis` equals the stored `quote_record`. Prose only: G-H1 (order) and G-H4 (editorial guards).

**First run (engagement test s1, 2026-12-12).** Twenty-four leaves, five passes, ten critic gates green. Placement created two attested genera and nothing else: **AC-25** particular injustice, governing AC-02 and AC-24 (Nicomachean Ethics V.2-4, R-01); **AC-26** disease of the soul, governing AC-08 and AC-09 (Gorgias 477e-478b, R-04). Four concepts are placed; twenty-two stand top-level with a written containment test naming the candidates rejected and why. No suggested node was created, because the P7 locus axis is unresolved: the 1B guards cannot be met without naming the axis the containment test uses. Both new nodes cite a `source_member_id`, so G-H5 runs on real data for the first time.

**Hint gap found by the same run.** `raw_inventory` carries no `candidate_parent_hints` at all (stage 02 ran before the field existed), so G-H2 passes vacuously: 0 hints, 0 adopted, 0 rejected. The hint channel is exercised only by the fixture suite, not by a run. The next enumerator run must capture hints, or the channel stays untested end to end.

**Drift found while exporting.** `turns[].grounded_in` was written by the deliberation pass but added to neither the schema nor the exporter's allowlist, so eleven turns failed the coverage gate for a field the module also did not list. Fixed in all three places. The lesson matches the hint gap: a new ledger field must land in the schema, the exporter and the module in the same edit.

## 3a. Verbatim check on hint basis (author-confirmed 2026-12-11)

**Decision.** The verbatim check compares a hint's `basis` against a **stored quote record**, captured when the hint is captured at stage 02. It does not compare against deliberation turn text.

**Why.** A hint is captured at stage 02, before any deliberation turn exists. A member's words for a hint may never be repeated in a turn. Comparing against turn text would fail accurate quotes that were simply never repeated, so the check would measure whether a member happened to speak again, not whether the quote is true.

**Mechanism.**
1. At capture (stage 02), each `candidate_parent_hints` entry is written with its `basis` and a `quote_record`: the source member, the exact words, and the source the words came from (for example a turn, a projection, or a roster dimension).
2. The verbatim check runs against `quote_record`, requiring the `basis` to match the stored words exactly after whitespace normalisation.
3. The turn text is not a source for this check. It may be a source for a hint captured from a turn, and that is recorded in the quote record's source field.

**Status.** Settled (author-confirmed). Implemented in the schema (`quote_record` required on every hint) and in `check-hint-accounting.ps1`, tested by cases 13 to 15. The stage 02 module now instructs the quote record at capture (step 5). Not verified: whether a live enumeration writes faithful records, since no run has yet been captured under the rule. The check confirms internal consistency; it cannot confirm the stored words are what the member said.

## 3b. Critiques, nulls and saturation (author-confirmed 2026-12-11)

**Decision 1: a separate critic stage after 03.** Concept critiques (P4) are produced by a dedicated stage that runs after `03-perspective-iterator`, with the critics drawn from the seated council, not from the synthesiser.

- *Why separate.* Stage 03 builds the tree. If it also critiques the tree, the process that built the tree judges its own output, which P4 rules out. A separate stage keeps the critic independent of the tree it critiques.
- *Why the council.* The seated members already hold distinct traditions, so a critique from the member whose tradition sits closest to, or furthest from, a concept gives Phase C real perspective rather than one model's view.
- *Why a stage and not 02b.* 02b is designed to produce turns about claims. Making it also produce concept critiques would blur its purpose.
- *Cost.* One more stage. Accepted.
- *Position: between 03 and 03b.* A critique can add, split or absorb a leaf. If the critic ran after 03b, a leaf it added would arrive unplaced and need a second 03b pass. Running the critic before 03b means placement sees the final leaf set once, which is the same reason 03b runs after all leaves exist. Sequence: 03, then critic, then 03b.

**Decision 2: a null critique is not evidence of saturation.** A reasoned null means one specific critique failed to change one specific concept, under a named reason. That is evidence about that concept under that challenge. Saturation is a separate measure: no new distinct leaves across a full pass (Phase E). A run can reach saturation with null critiques, and can have null critiques without saturation. A pass of reasoned nulls from a weak critic must not be read as a complete catalogue.

**Null rule (consistent with P4 and the stop-conditions).**
- A null critique is valid only if it names one stop-condition (`ontological_distinction_fail`, `textual_provenance_fail`, or `inter_council_saturation`) and states the reason in `neighbor_notes`.
- A critique with no steelman is rejected. A null with no stop-condition is rejected. A rejected critique is a hole, as an undisposed delta is.
- An unreasoned null is a failure, not a finding. Silence about Phase C is never read as "passed."

**Status.** Settled (author-confirmed). Implemented 2026-12-11: `modules/03a-critic.md`, `scripts/check-critiques.ps1` (G-C1 to G-C6), and eleven regression cases. Not yet implemented: the `critiques[]` field in `ledger-schema.json` and the exporter known-key, and no live run. The engagement test run cannot be completed through Phase C until a live critic pass exists.

**A null needs no unstated distinction (author-decided 2026-12-11).** A critique is recorded as `no_change` only where the concept already carries the distinction the critique raises. Where the critique identifies a distinction the concept needs but does not state, the consequence is `split` (or a restatement that becomes a split), not a null. A null is never used to record "the distinction should be written down": that is a change to the concept. CR-002 and CR-003 in the engagement test run were resolved under this rule. Both were initially recorded as nulls, one on an unsupported justification and one on an unstated distinction, and both are now splits.

**Critic load cap (author-confirmed 2026-12-11).** No member critiques more than three concepts in a critique pass. This is the same principle as the engagement cap (Decision 4, amendment 1a): one member answering most of the tree is the imbalance the deliberation rules exist to remove. Overflow is reassigned by seeded order, the same mechanism as the engagement cap, to the next seeded member who has capacity and is not of the concept's tradition. The figure three is invented, to be tuned after a real run.

**Critic gates G-C7 and G-C8 (added 2026-12-11, after the first live batch).** The first six live critiques passed G-C1 to G-C6 and were wrong in ways those gates cannot see. CR-001 faulted "repetition always bends perception away from the mean", which AC-01 does not claim: the concept restricts habituation to acts "contrary to proportion". CR-004 was typed `duplicate` while arguing an omission, and CR-006 was typed `scope_collapse` while asking for a concept the tree lacks. Two rules follow.

- **Locate the fault (G-C7).** Every critique copies the concept wording it faults into `faulted_quote`, and that wording must appear in the target's `harm_mechanism`, `source_text` or `neighbor_notes`. A critique of wording the concept does not contain is not a critique, however well formed it reads.
- **Type-specific evidence (G-C8).** `duplicate` names `duplicate_of`; `misclassification` names `misclassified_as` and `should_be`; `scope_collapse` names at least two `collapsed_scopes`. The consequence must also be permitted for the type (`omission` → `new_leaf` or `split`; `misclassification` and `over_abstraction` → `split`; `scope_collapse` → `split` or `new_leaf`; `duplicate` → `absorb` or `split`). `no_change` and `dissent` remain available with every type except `duplicate`, where a claimed duplication that stands unchanged is a contradiction.

A third change is not a gate. Where a pass contains no `no_change`, the checker prints `REVIEW: no concept survived a critique this pass` and the exit code is unchanged. Six of six critiques in the first batch were splits and none survived; a critic that never lets a concept stand is not discriminating, and the flag makes that pattern visible without pretending it is a rule violation.

**The first batch was corrected (2026-12-11).** CR-001 and CR-006 became reasoned nulls (their faults did not exist in the target); CR-002 became the distributive/corrective split, which is the distinction the concept really merges; CR-003 kept its split on a better ground, that all 23 concepts carry the same 27-word `neighbor_notes` template asserting distinctness by a lexical overlap check, and a lexical measure cannot separate "settled" from "momentary" though the words are opposites. CR-004 became `omission`. CR-005 became a dissent (D-001): the concept already carries the relational content, so the residual is a disagreement about which category is primary, and no split resolves it.

**Limit found in testing.** G-C6 blocks only a pass made entirely of reasoned nulls that records saturation. It does not test whether saturation on a mixed pass is justified. That needs a separate measure, which Phase E's yield formula is meant to supply.

**Realisation: who writes a critic's consequence into the tree (2026-12-11).** The critic records; stage 03 realises. A critique that says `split` changes nothing by itself, and the first live batch recorded three splits with no mechanism that consumed them, so the leaf set could not be called settled and 03b could not place a tree. The rule is now explicit.

- **Ownership.** Stage 03 Phase C owns realisation and is the only writer of `realised_by` and `last_changed_pass`. Stage 03a writes critiques and, for a reasoned null, a `neighbor_notes` rationale; it never writes the tree.
- **Split forms.** `two_concepts`: the target held two mechanisms. The target is narrowed to the first division and one concept is created per remaining division, so `realised_by` names the target and every new id. `restatement`: the parts are stages of one mechanism, or one part is an existing concept, so the target's mechanism and notes are rewritten to carry both and `realised_by` names the target alone. The form is chosen when the critique is written, because whether a division creates a leaf or a sentence is a judgement about the concept, not a mechanical step.
- **Loop.** Critique, realise, re-critique what changed, repeat. It terminates when a pass produces no `new_leaf`, `split` or `absorb`, or when the yield rule fires. Every iteration is an `iteration_log` entry.
- **G-C9 (consequences realised).** `new_leaf`, `split` and `absorb` must carry a `realised_by` whose ids exist and match the form: one non-target concept for `new_leaf` and `absorb`; target plus at least one other for `two_concepts`; the target alone for `restatement`. A null or dissent carries none. This is the gate that stops a critic from recording a revision and leaving the tree untouched.
- **G-C10 (no stale critique).** A concept's `last_changed_pass` may not exceed the highest `pass_number` among its critiques. Realising a consequence rewrites the very concept that was critiqued, so without this a critique of old wording would pass as a current judgement of new wording.
- **G-C7 and superseded critiques.** A critique whose target changed in a later pass is history, and its `faulted_quote` is not re-validated against the rewritten text. G-C10 already forces a fresh critique of that concept; re-checking the old quote would fail a correct record. A null's rationale is the one concept-side write 03a makes, and it is not a change of mechanism, so it does not set `last_changed_pass`.

**The loop was run on the engagement test ledger (2026-12-11).** Pass 1 wrote six critiques. Pass 2 realised the three splits: AC-02 was narrowed to distributive injustice and AC-24 created for corrective injustice; AC-03 and AC-04 were restated, AC-03 to carry the contrast with a settled disposition and AC-04 to say where the harm completes. The four concepts changed or created were then critiqued again (CR-007 to CR-010): two reasoned nulls, one restatement (CR-009, which added the limit that an unjust baseline can only be reopened), and one dissent (D-002, Marcus Aurelius filing the harm of corrupted assent under defection from common reason rather than private disorder). Pass 3 realised CR-009 and re-critiqued AC-24 (CR-011, reasoned null), and the loop closed. All ten gates now pass except G-C1, which fails on the 17 concepts AC-07 to AC-23 that no critic has yet read. That failure is the honest state of the run: the loop works, and most of the tree has not been through it.

## 4. Participation and the initial round (Decision 4)

**Decision.** Every seated member speaks once in the initial round. Silence cannot count toward the quorum.

**Why the question was not a quorum threshold.** The first framing was a participation floor, for example half the roster. The author's objection was that a floor treats the symptom. The 2026-12-10 run passed its quorum with 6 turns while 5 of 11 members never spoke. The cause is upstream: the next-speaker rule (P15) selects by connection only, so a member with no rival and no open objection is never reached. A council that cannot hear all its members is not delivering the reason for convening it.

**Mechanism.**
1. *Initial round.* Every seated member takes one turn, in seeded order. The first speaker opens with `turn_kind` = `opening`; the rest with `spontaneous`.
2. *A rival is a live target only after it has spoken.* Attacking an unspoken member is not a response, so an unspoken member's rival is not yet a target.
3. *Spontaneous openings are constrained.* A member with no live target opens through a secondary principle, diagnostic or textual case, not the tradition's most recognisable trope (P2).
4. *Rival graph governs responses, not access.* After round 1, P15 selects speakers over a roster that has all spoken.

**Amendment 1: re-offer.** A claim that no member engaged in its own round is offered in the next round to a seeded responder drawn from every member except its author. The seed is the run seed with the round number in its derivation, so no new seed is introduced and the run stays replayable from one value.

**Amendment 1a: natural dominance is allowed, but capped (author-stated 2026-12-11).** A round should not be balanced: some members will naturally be drawn into more exchanges than others, and that is a feature of the deliberation, not a fault. The cap is that no member may carry more than **three** engagement turns (`response`, `reoffer` or `follow_up`) in a single round. Dominance above three is a failure of the rule, because it means one perspective is answering the whole round. The cap is an invented floor, tuned after a real run.

**What happens at the cap: reassign, do not fail the round (author-confirmed 2026-12-11).** When a member is selected for a fourth engagement turn in a round, the turn is reassigned, not the round failed.
- *Why not fail the round.* Dominance up to three is natural and fine. A breach is a redistribution point, not a failure of the member. Failing the round would discard eleven turns of work to punish one member's load, and would leave the other members' voice out of the round the rule was built to include.
- *Why not leave the claim unengaged.* That would let the two-round re-offer limit carry the claim forward for no reason except a cap, and the claim would go unvetted because of a scheduling rule rather than because of its content.
- *How the reassignment is chosen.* By seeded order, the same mechanism as the re-offer responder: the next member in the seeded derivation who has capacity in the round and is not the claim's author. It is never chosen by the model, so it cannot be used to steer which member answers which claim.
- *Recorded on the turn.* The reassigned turn carries `reassigned_from` (the member originally selected), so the redistribution is visible in the ledger and not silently replacing a member.
- *What the checker does.* G-D12 enforces the cap on the finished ledger and fails a round that exceeds it. A breach in a finished ledger means the reassignment rule was not applied, which is a defect in the run, not a legitimate outcome.

**Amendment 2a: word floors for substance (author-confirmed 2026-12-11).** A boolean `substantive` set by the model is an assertion, not a test; a one-sentence response could carry it, which reproduces the quota problem one level down. Substance is therefore measured by word count, on the `response` field alone:
- **Initial engagement: at least 50 words.** The first response that engages a claim must name a specific premise, scope, mechanism or step, and carry its challenge or other response kind.
- **Responsive follow-up: 100 words.** A follow-up prompted by an engagement must do more work than the engagement it answers, because it carries the exchange forward. The author set the floor at the lower bound of the range considered (100 to 150); the checker enforces 100. A follow-up of 100 to 149 words passes.
- **Counted field: `response` only.** `steelman`, `latched_premise` and `anti_centroid_entry` are excluded, so structural fields cannot pad the total.
- **Invented, not grounded.** Like the G-D5 turn floors, these figures are not derived from a source. They are labelled invented and are to be tuned after a real run.
- **Scope.** The floor applies to turns that claim engagement (`response`, `reoffer`, `follow_up`). It does not apply to `opening` or `spontaneous` turns, which are not engagement.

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
| 03b hierarchy | `broader_ids`, `origin_hint_ids`, `source_member_id`, suggested parents, `hint_rejections` | add leaves |
| 04 metadata | prose properties | assign structure |
| 05 exporter | TTL, report | adjudicate content |

## 6. Open items

- **Locus axis (P7).** Needed before a suggested node can be created. Blocks 1B in practice, and the first 03b run (2026-12-12) created only attested genera because of it.
- **Word budget for editorial nodes.** Not decided. Still blocks nothing, because no editorial node exists.
- **Verbatim `basis` check.** Implemented: `check-hint-accounting.ps1` compares `basis` to the stored `quote_record` and its member. It has never run against a real hint, because the run carries none.
- **Real-run evidence (partly answered 2026-12-12).** The engagement test run has now exercised 02b over five passes and reached 03b: 26 concepts (24 leaves, 2 attested genera), 4 placed, 29 critiques, 6 dissents. What remains untested in a run is hint capture (0 hints) and editorial-node guards (0 such nodes).
- **Metric.** No report should present category count as the headline result of a run.
- **Critiques are not produced by deliberation (answered in practice 2026-12-12, open in principle).** Phase C ran on the engagement test run, but its critiques, dissents and restatements were written by the assistant under the 03a rules and labelled `engagement_note`, not produced by seated members. They verify the gates and the 03 ↔ 03a loop; they are not evidence of council behaviour. Open: whether 02b should emit concept critiques, or Phase C generate its own, and who authors them.

## 7. Issue register

**Labelling scheme, used across the design notes and the decision log.**

- **I-nn: Issue.** A defect, gap or open question, stated once, with its basis. *Finding* means read from an artifact; *Hypothesis* means a claim a test could refute. Issues come from the review note [[Design Note - Enumeration and Dialog Rules - Sequence, Rationale, Effects and Side Effects (review)]], section 5 and section 3.
- **D-nn: Resolution.** What was decided or built. The D-table in [[Design Note - Generative Council Instrument - Persona Instantiation Conversational Dynamics and Modularization]] holds the row; the decision log holds the settled statement.
- **§n / P-n: Rationale.** Why. The section of this note, or the P-item it rests on.

A resolution names the issue it closes, and an issue names the resolution that answers it. The status is what is true today, not what was intended.

| Issue | Statement | Basis | Resolution | Status (2026-12-12) |
|---|---|---|---|---|
| I-01 | No stage, move, delta type or gate asks for a class | Finding | D21 (1B); D23 (03b) | Resolved in design and implemented for attested classes (03b, 2026-12-12). Suggested classes still blocked by P7. |
| I-02 | The vocabulary of faults penalises abstraction | Finding (vocabulary); Hypothesis (behaviour) | D22 (2B) | Resolved in design. Module wording not yet changed. |
| I-03 | Extraction is mechanism-shaped; no genus field; locus-of-injury test dropped | Finding | D23 (`candidate_parent_hints`, loose capture) | Partly resolved: hint field in schema and gate, but the one run to reach 03b captured no hints. P7 still blocks a suggested node. |
| I-04 | Textual Provenance filters classes with no named text, but not attested ones | Finding | D21 guards (justification, falsifier) | **Resolved mechanically (2026-12-12).** G-H5 requires every attested parent to cite a roster member and a text. Whether the cited text names the grouping is still a manual reading. |
| I-05 | The saturation metric cannot register structural gain | Finding | D25 (value of engagement beyond categories) | Stated. The metric itself is not changed. |
| I-06 | Floors act as targets; partial participation; minimal rounds | Finding; the participation effect is Hypothesis | D24 (every member speaks once) | Implemented and run (2026-12-12): 5 passes, 23 turns, all members engaged. Whether floors still act as targets is unmeasured. |
| I-07 | Randomness varies content but not the direction of output | Finding (revised from an earlier hypothesis) | None | **Open.** Not decided. |
| I-08 | Exporter reports shape and never gates on it | Finding | Coverage gate now accepts `node_type` (`editorialUpperClass`) | Partly resolved. The `editorialUpperClass` rejection is fixed; shape is still warn-only, so a flat catalog still exports. |

**What the register shows.** I-01, I-02, I-04 and I-06 have moved from design to implementation, with the caveats stated in their rows: no suggested class has been created (P7), the 2B wording is unchanged, G-H5 checks the citation but not the reading, and the participation effect is unmeasured. I-03 and I-08 are partly resolved, I-05 is stated but not acted on, and I-07 stays open. The largest remaining gap is not a rule but evidence: the one run to reach 03b carries no hints and no editorial nodes, so two channels that are built and tested in fixtures have never run on real data.
