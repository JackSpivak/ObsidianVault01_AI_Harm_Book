---
type: session
status: developing
tags: [handoff, pipeline-v5, proposal, top-down]
aliases: [Pipeline v5 Top-Down Handoff]
created: 2026-12-12
updated: 2026-12-12
workstream: Harm Ontology / pipeline v5 (top-down, tradition-attested classes)
latest_session: "[[Session - 2026-12-12 Pipeline v5 Proposal (Top-Down Tradition-Attested Classes)]]"
parent_handoff: "[[Handoff - Harm Ontology]]"
---

# Handoff — Pipeline v5 top-down proposal

*Rolling, forward-facing note. Attach this note to start a new chat.*

## Status
- v5 is a **revision of v4**, not a rebuild. The skill is copied to `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/` (28 files), v4 is unchanged, and the first edit (v4 references replaced with v5) is recorded in `CHANGELOG.md`.
- The **top-down proposal** is recorded as a direction, not a decision: see [[Session - 2026-12-12 Pipeline v5 Proposal (Top-Down Tradition-Attested Classes)]].
- The **design note** for v5 is [[Design Note - Pipeline v5 - Design Process and Test Results]], draft-in-design. Its §3 gap list and §5 open decisions still apply, and this proposal changes how several of them are answered.

## Where we are
- v4's bottom-up order produced, on the last run, a tree with no roster-attested parent: two editorial groupings over eight placed concepts. See [[Decisions_Log]] (2026-12-12, failed comparison).
- The proposal reverses the order. Stage 02 produces **provisional high-level classes**, each sourced to the tradition's own classification literature. Leaves are then proposed against those classes in a round, and the council deliberates their inclusion under the `skos:broader` classes.
- The author's goals: preserve the modular structure, the dialog mechanics, the balance of generation and friction, and source traceability, as far as possible. Modification is expected.

## Next step (first task in the new conversation)
**Propose a specific approach** for the top-down pipeline, meeting the four goals. For each v4 stage and gate, state whether it is **preserved**, **replaced** or **dropped**, and why. In particular:

1. **Stage 02 (class inventory).** Each member surfaces 5 high-level groupings documented in its tradition's literature for classifying subordinate harm. Define the output schema, including a required source trace for the grouping itself (not only for a leaf).
2. **The class-proposal round.** Members propose 3 to 5 provisional HarmCategories against the inventoried classes, each tagged with the class or classes it would sit under. Define the tagging and how an untagged candidate is treated.
3. **The deliberation round.** Define how members deliberate inclusion under `skos:broader` classes, which dialog mechanics apply (rival targets, move menu, anti-centroid rule, re-offer bound), and what friction looks like against a class.
4. **Gates.** Which of G-C7 to G-C10, G-H2, G-H3, G-H5 and G-H6 are preserved, replaced or dropped. Name the traceability gate that replaces the leaf-level source check for classes.
5. **Overlap.** Several members may name the same class (for example "harm to the person"). Define how overlap is recorded, and that it is resolved in deliberation, not by restricting stage 02.

## Decisions the new conversation must respect
- The proposal is **not decided**. The new conversation proposes; the author decides.
- **Source traceability is required.** A class must be sourced to a passage that states the grouping. A class without one is `untraced` and may not carry a `skos:broader` edge as if attested.
- **Do not restore the editorial-parent route as the default.** Decision 1B editorial parents are an option the author has not settled (design note §5.1). The proposal exists to avoid relying on them.
- **Do not overwrite v4.** All v5 work stays in the v5 folder and is recorded in its changelog.
- **Record, do not rely on chat.** Each stage's output is a record in the ledger, as in v4.
- **Terminology (scoped).** In prose about HarmCategory or `skos:Concept` vocabulary, a HarmCategory is never called a class at any generality: write **broader / narrower / top HarmCategory**, and call a tradition's documented grouping a **grouping**. Outside that subject the word is ordinary (the model layer, `owl:Class`, class hierarchies). Stated in `SKILL.md` Core rule 4 and checked by `scripts/check-terminology.ps1`; a scoped check cannot police this note, so the rule holds here by hand.

## Flags carried from v4 (do not resolve silently)
- Persona drift: R-10's terma persona drew on Pali/Sanskrit Buddhism. Stage 02 needs a persona constraint.
- Untraced output: R-11 returned all-untraced material. Traceability must be a gate, not prose.
- Hint channel: never exercised. A top-down stage 02 still needs a hint-equivalent, or the claim that the channel is preserved is false.
- Imported terms: "role" and "function" were used without their sources. The class inventory must not repeat this.
- Confounds from the 2026-12-12 comparison (model mismatch, inventory shape) apply to any test of v5: a matched rerun is needed before v5 is compared with v4.

## Read first
1. [[Session - 2026-12-12 Pipeline v5 Proposal (Top-Down Tradition-Attested Classes)]] — the proposal as stated, and the points left for the next session.
2. [[Design Note - Pipeline v5 - Design Process and Test Results]] — the test results and the v5 gap list.
3. `copilot/skills/hierarchical-harm-vocabulary-pipeline-v5/CHANGELOG.md` — what has changed in the v5 copy so far.
4. [[Design Note - Dialog and Enumeration Mechanics (decided)]] — the v4 dialog mechanics to preserve or adapt.
5. [[Decisions_Log]] — the 2026-12-12 failed-comparison entry.

## Previous sessions
- [[Session - 2026-12-12 Pipeline v5 Proposal (Top-Down Tradition-Attested Classes)]] — the top-down proposal, recorded as a direction.
- 2026-12-12 — the Opening Share test, its failed comparison, and the v5 copy (see the design note and the Decisions_Log).
