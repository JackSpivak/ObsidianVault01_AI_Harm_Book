---
type: session
status: seed
tags:
  - session/harm-ontology
  - session/architecture
aliases: []
created: 2026-12-06 3:12 PM
session_date: "2026-12-03 17:42"
participants: [Author, "Copilot: opencode/big-pickle"]
source: copilot/copilot-conversations/agent__show_how_the_current_v0.03.01_core_model_represents_causal_chain@20261203_174200.md
workstream: Harm Ontology → [[Handoff - Harm Ontology]]; Architecture → [[Handoff - Architecture Master Plan]]
harvested_through: 2026/12/06 14:43:47
continued_in:
topics: [causal chain, DUL alignment, harm taxonomy, AIAAIC, Core Compass relocation]
---

# 2026-12-03 Causal Chain, Harm Grammar and AIAAIC

## Summary
- The chat began by asking how the v0.03.01 core model represents a causal chain, and moved through a series of diagrams to the underlying classes and properties: `ho:Factor → ho:CausalRole → ho:FactorAssembly`, bounded by `ho:CausalAssessment` and `ho:assessmentHorizon`, with `ho:HarmAssessment`/`ho:HarmDetermination` valuing the result under a `ho:PerspectiveSpecification`.
- It then asked what the major perspectives say about **causation**, and whether any harm and cause namings are common across traditions. The answer separate a **value axis** from a **substrate axis**, named six working terms, and proposed a five-slot common core.
- A second thread handled vault architecture: where Core Compass belongs, what breaks if it moves, and the move itself to `00_Core_Compass` at the vault root, with all functional and governance fixes.
- A third thread characterised AIAAIC's nine harm types and compared them with the 13 cross-perspective families, producing a mapping, a coverage tally and an import proposal.

## Decisions made
- Core Compass is promoted to `00_Core_Compass` at the vault root, superseding Table D of the architecture master plan; root placement follows the `00_Methods/` convention that cross-hemisphere work sits at the root. → [[Decisions_Log]] (2026-12-05)
- No other decision was taken. The harm grammar, the five-slot core, the causal-role scheme and the AIAAIC import are all proposals awaiting review.

## How the thinking moved
- **Explanation → structure.** The first answer described causation in four pillars; each diagram request forced the model to name actual properties, which exposed that some of the first diagrams were generic rather than the chosen `ho:` vocabulary. The correction came from asking "are these the properties we chose?".
- **One axis → two axes.** The first cross-perspective attempt treated every framework's list as a family on a single axis. The redo separated value from substrate, which is what made AIAAIC, Langham and the Compendium comparable instead of contradictory.
- **Families → questions.** The strongest convergence turned out not to be a category list but five slots that every tradition fills differently. That reversed the earlier framing: the ontology's claim is about questions, not categories.
- **A move → a correction.** The Core Compass relocation was first framed as a user preference, then as a correction: `Outlines_and_Structure` is scoped to acts, chapter order and argument arcs, so a vault-wide compass never belonged inside the book's structure folder.
- **12 → 13.** The table usually called "the 12-family table" has 13 rows; the count matters for the AIAAIC coverage tally, so the comparison reports both 7-of-13 (named type) and 12-of-13 (present anywhere).

## Concepts introduced
- **Value axis vs substrate axis**: what kind of thing is set back, versus what bearer is damaged. → promote to idea note? (y — done)
- **Harm grammar**: the combined naming scheme for harm domain, meta-category, modality, causal role, causal architecture and attribution standard. → promote? (y — done)
- **Five-slot common core**: bearer, judged state, mechanism, warrant, horizon. → promote? (y — done)
- **Causal-role concept scheme**: a `hovoc:`-style vocabulary for roles, with `usesCausalRole` parallel to `usesHarmCategory`. → promote? (y — done)
- **Mechanism leak**: a specific harm whose label names a cause rather than a harm. → promote? (n — kept inside the AIAAIC note)

## Open questions
- Does "harm domain" duplicate `ho:SubstrateHarm`, or is it the broader umbrella?
- Is five the right number of slots, or is bearer scale a sixth?
- Should causal roles become a perspectival vocabulary, or stay predicates of `CausalAssessment`?
- Which of the 69 AIAAIC specifics are worth carrying as `skos:narrower` concepts?
- Should the gap assessment absorb the two new gaps (normative incongruence, enforcement reality), or should the new note stay separate and be cited?

## Original wording
> "show how the current v0.03.01 core model represents causal chain"
- **Attribution:** Author

> "are there any obvious gaps"
- **Attribution:** Author

> "also thinking it should be 00_Core_Compass
> Yes.
> 1. do the rename to 00_ move"
- **Attribution:** Author

> "now compare the AIAAIC harm families with those identified above"
- **Attribution:** Author

> "harvest this conversation"
- **Attribution:** Author

## External references
| Reference | Used for | Status |
|---|---|---|
| Abercrombie et al., *A Collaborative, Human-Centred Taxonomy of AI, Algorithmic, and Automation Harms*, arXiv:2407.01294v2 — https://arxiv.org/abs/2407.01294 | The nine harm types, their definitions, the 69 specific harms | Verified (HTML fetched, §4 and Appendix A read) |
| Langham et al., *Understanding gambling related harm* (BMC Public Health 2016) | Seven-category substrate comparison | Verified earlier |
| Glover et al. 2020, applying Lorenc & Oliver | Equity and psychological harm categories | Verified earlier |
| Model-background rows marked `B` in the 2026-12-03 tables | Extra traditions and schools | Unverified; leads only |

## Artifacts touched
- Read: [[Harm Ontology v0.03.01 Draft Model]], HO-003, HO-005, HO-006, HO-002.a, HO-I.a, [[Interdisciplinary_Harm_Ontology_Compendium v2]], [[Harm Categories Causal Chain Methodology Part 2]], the v0.03.01 design guide and gap assessment, the architecture master plan, the Core Compass index and `.base`, `bookmark-index-maintainer/SKILL.md`, `CLAUDE.md`.
- Moved: `02_Book_Development/Outlines_and_Structure/Core_Compass` → `00_Core_Compass` (18 files, no note renamed).
- Edited: `CoreCompass Status.base` (4 filter strings), `_Master Bookmark Index`, `FileClasses/CoreCompass.md`, `bookmark-index-maintainer/SKILL.md`, `Handoff - Architecture Master Plan`, `CLAUDE.md`, the architecture master plan (Table A, Table E1, Amendment 2026-12-05), `Decisions_Log`, CC-009, the Core Compass template, `_README`.
- Harvested: seven stubs in `03_Ideas_and_Inquiries/Braindumps/_Unfiled Ideas/` and this note.
- Commits: `93cf463` (move, obsidian-git) and `50a3b4a` (first three fixes).

## Follow-ups
- [ ] Confirm or revert the `kind` on the seven harvested stubs (provisional until the author confirms).
- [ ] Sweep the four-plus-seven drafts in the inbox once marked `ready`.
- [ ] Reload Obsidian so the Bases view re-reads its filter (cached while the file changed).
- [ ] Decide whether [[Harm Grammar - Value Axis, Substrate Axis and Six Working Terms]] and [[The Common Core Is a Questionnaire - Five Slots Every Harm Category Fills]] stay separate.
- [ ] Decide whether the gap assessment absorbs the two new gaps or cites the new note.

## Closing checklist
A session = one Copilot chat, from its first message to this checklist. Pauses don't end it.
- [x] Harvest new ideas (incremental, from `harvested_through`)
- [x] Update `harvested_through`
- [ ] Add anything after the last update to this note
- [ ] Rewrite the workstream's Handoff note (forward-facing, short)
- [ ] Set `status: archived`; later set `continued_in`
- [ ] Rename the chat in Copilot history: "[CLOSED] <topic> → see session note"
- [ ] Start a new chat with the Handoff note attached. Don't reopen this one; read its transcript selectively if needed.

## Related
- [[Handoff - Harm Ontology]]
- [[Handoff - Architecture Master Plan]]
- [[Harm Ontology v0.03.01 Draft Model]]
- [[Decisions_Log]]
