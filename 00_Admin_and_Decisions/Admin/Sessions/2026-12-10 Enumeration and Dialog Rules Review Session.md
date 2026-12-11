---
type: session
status: developing
tags:
  - session/harm-ontology
  - session/pipeline
  - session/deliberation
  - session/hierarchy
aliases: [Enumeration and Dialog Rules Review Session, Why No Hierarchy Session]
created: 2026-12-10 4:44 PM
session_date: "2026-12-10 16:44"
participants: [Author, "Copilot: Claude Sonnet 5.5"]
workstream: Harm Ontology / v0.03.01 / pipeline enumeration, deliberation and hierarchy
harvested_through: 2026-12-10 end of chat
continued_in:
topics: [too few HarmCategories, no hierarchy, enumerator, 02 02b 03 gates, iteration loops, randomness vs debate, higher classes, locus of injury, upper domains, taxonomy-merger, P7 containment test, provenance rungs attested entailed suggested arbitrary, test 9(a), exporter coverage gate, ho:nodeType editorialUpperClass]
---

# 2026-12-10 Enumeration and Dialog Rules Review Session

## Summary

The author asked for an evaluation of the enumeration and dialog rules against two symptoms: **too few `HarmCategory` concepts** and **no hierarchical relations** (or none that survived). The author suspected a wrong balance between generative randomness and convergence/debate, and asked why the enumerator never found broader classes (harm to individuals, family or community, morality, society) that clearly exist in the traditions.

The session was a review. **No rule, module, schema, ledger or decision was changed.** The one artifact is a new design note: [[Design Note - Enumeration and Dialog Rules - Sequence, Rationale, Effects and Side Effects (review)]]. It was written, then revised once after the sources it had marked "not read" were read.

## Main conclusions (all in the design note)

1. **Symptom 2 is not a survival problem.** Neither 12-10 ledger has any `broader_ids`. The exporter keeps `broader` edges and derives `narrower`; it drops only dangling, self-loop and cyclic edges, each logged. The 12-08 ledger has 31 concepts, 4 with `broader_ids`.
2. **The rules have no way to produce a class.** The consequence set (`new_leaf`, `split`, `absorb`, `no_change`, `dissent`), the delta types, the move menu (only a downward `taxonomic_split`), the critique types (`over_abstraction` but no `missing_genus`) and the saturation metric (counts leaves only) all point one way. Module 03 has no placement gate. All 12 deltas across both seeds are new or split.
3. **V4 dropped three capabilities that the original Setup had.** The enumerator's "Upper Domains Discovered" output and per-leaf `domain_id`; the **locus of injury** test in the distinction gate (V4 keeps mechanism and normative failure only); the merger's upper-class minting and staging bucket. Locus of injury is the axis the author described.
4. **Randomness is not the main problem.** The seed fork (`…s7c2e`) gave different hashes, speakers, moves and delta labels from seed a3f1. What no seed varies is the **direction** of output. Participation is partial (6 and 5 of 11 spoke; **R-05 and R-11 spoke in neither**), and the minimum is 2 rounds against the original 3.
5. **The data already hold a grouping axis.** 14 of 23 inventory items, spanning all 11 traditions, carry a civic / political / institutional / social tag in `domain_of_impact`. Nothing reads it.
6. **Epistemic frame the author supplied, recorded as a four-rung scale of warrant:** attested, entailed, **suggested** (consistent with the traditions' combined contribution and hinted at, but not strongly enough to be a logical inference), arbitrary. The pipeline allows rungs 1 and 2 in principle but asks for neither, and excludes rung 3 by default (Textual Provenance and the single-child rule) without that ever having been decided.
7. **Caution on P7:** its containment test (shared mechanism family, unit of analysis and remedial posture) could reject a class defined by locus, because a locus genus differs in unit of analysis by construction. This is an interpretation of the wording; the rule should name the axis of classification.
8. **Downstream, not causal for this symptom:** the exporter's shape check is warn-only; its coverage-gate key lists predate the 02b fields, so both 12-10 ledgers would fail export (predicted from source, not run); `ho:nodeType editorialUpperClass` is declared in `ho-def.ttl` but absent from the ledger schema, property spec and exporter.

## Corrections made during the session

The first draft of the design note marked claims that depended on unread sources. After those were read, four things changed: the handoff's "silent" S27 drop is a logged repair; test 9(a) had half-run (a fork exists); `ho:nodeType` is declared; and the "randomness acts on form only" hypothesis was replaced. The note's section 10 is the verification log.

## Decisions

**None taken, none logged.** Four are the author's and are listed in the design note, section 8: whether rung 3 ("suggested") classes are admitted and under what flag; whether abstraction is a defect or a second duty; which stage owns hierarchy (02b, a restored merger, or 03); and whether participation should be part of the quorum.

## Open / next

See [[Handoff - Deliberation Stage]], which carries the forward-facing list. In short: the author's four calls; run stage 03 on the 7c2e ledger to finish test 9(a); tag inventory items by level (T1); dry-run the exporter on a copy of a 12-10 ledger (T6); then decide how P7's containment test names its axis before any hierarchy module is written.

## Not verified

The 12-08 TTL; [[Decisions_Log]] (handoff references taken as stated); whether stage 03 sweep critiques are stored (the ledger has no field for them); the 12-10 session notes; the actual behaviour of `export-ttl.ps1`.

## Files touched

- `01_Harm_Ontology_Engine/v0.03.01/00_Design_Notes/Design Note - Enumeration and Dialog Rules - Sequence, Rationale, Effects and Side Effects (review).md` (new, then revised)
- `01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/Handoff - Deliberation Stage.md` (status, where we are and next steps updated)
- `00_Admin_and_Decisions/Admin/Sessions/2026-12-10 Enumeration and Dialog Rules Review Session.md` (this note)

No other files were changed. The attached [[Handoff - Mapping Edges and Catalog Conformance]] was read for context and not edited: its rules (which edges may be asserted) were found not to cause the symptoms.
