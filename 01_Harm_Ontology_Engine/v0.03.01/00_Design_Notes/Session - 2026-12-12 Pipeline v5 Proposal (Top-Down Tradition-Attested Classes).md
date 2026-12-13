---
type: session
status: proposal
created: 2026-12-12
session_date: "2026-12-12"
participants: [Author, "Copilot: anthropic/claude-haiku-5-5"]
workstream: Harm Ontology / pipeline v5 (proposal, not decided)
tags: [session, pipeline-v5, proposal, top-down, tradition-attested, classification]
related:
  - "[[Design Note - Pipeline v5 - Design Process and Test Results]]"
  - "[[Design Note - Dialog and Enumeration Mechanics (decided)]]"
  - "[[Design Idea - Opening Share Rule for Generative Deliberation]]"
  - "[[Decisions_Log]]"
  - "[[Handoff - Pipeline v5 Top-Down Proposal]]"
---

# Session: Pipeline v5 proposal — top-down, tradition-attested classes

## Summary
The author proposed an alternative to the v4 bottom-up order. v4 enumerates harm categories (leaves) from each tradition, then tries to gather and classify them under higher classes that the editor attests. The author's view is that this creates a great deal of complexity and makes sourcing and vetting hard. The proposal reverses the order: each tradition first surfaces the **highest-level groupings it has documented for classifying harm**, and these become the provisional classes. Leaves are then proposed against those classes, not assembled into them afterwards.

The author framed it as a proposal that "may or may not be an improvement". It is recorded as a proposal and has not been decided.

## Proposal (as stated by the author)
1. **Stage 02 changes its goal.** Each member surfaces and offers 5 of the highest-level groupings historically used and documented in its tradition's literature for classifying and categorising subordinate classes and categories of harm. The output is an inventory of **provisional high-level classes**, not leaf HarmCategories.
2. **The class inventory is the input to an iterative process.** The inventoried classes are proposed back to council members.
3. **Round proposal.** In an open share round, each member proposes 3 to 5 provisional HarmCategories that could be good candidates, each tagged for the class or classes it would sit under.
4. **Deliberation round.** Members deliberate on inclusion of those candidates in one or more of the `skos:broader` classes from the original inventory.

## Goals the author set
Preserve, as far as possible, from v4:
1. the modular pipeline structure;
2. the dialog mechanics;
3. the balance of generation and friction;
4. continued source traceability.

The author accepted that the approach will require modification. Preservation is a direction, not a constraint that overrides the change.

## Points raised in the session (for the next session to settle)
- **What the top-down order removes.** v4's leaf-level gates (G-C7, G-C8, G-C9, G-C10, G-H2 on hints) assume leaves exist first. A top-down order moves the object of critique from leaves to classes. Those gates need an equivalent, not deletion.
- **Traceability of a class.** A tradition's own classification scheme has to be sourced to a passage that states the grouping. This is a stronger requirement than v4's: v4 required a source for a leaf. The proposal requires one for the grouping itself, and the Decision 1B editorial-parent rule is the case the proposal is meant to avoid.
- **Where the hierarchy comes from.** If classes come from traditions, the `skos:broader` edges are attested by the traditions that named the class. v4's 03b placement found no roster-attested parent at all in the 2026-12-12 run, so the proposal bears directly on the failure recorded in [[Decisions_Log]].
- **Balance of generation and friction.** The v4 dialog mechanics (rival targets, move menu, anti-centroid rule, re-offer bound) were designed for claims about leaves. The next session must state which of them apply to class proposals, and what the friction looks like when members propose candidates against a class, not against each other's leaves.
- **Stage 02 scope.** Requiring five high-level groupings per member may produce overlap across traditions (for example, several members naming "harm to the person"). Overlap is a question for the deliberation round, not a reason to restrict stage 02.

## Decisions made in this session
- None. The proposal is recorded as a direction for v5. The design note's §5 open decisions (editorial parents, the test corpus, a matched rerun, source-grounded terms) remain open, and this proposal bears on all four.

## Next steps
Implement the proposal in a new conversation, from [[Handoff - Pipeline v5 Top-Down Proposal]]. The first task is to propose a specific approach that meets the four goals, and to state how each v4 gate is preserved, replaced, or dropped.
