---
type: session
status: developing
tags: [handoff, ontology/harm, ontology/vocabulary, ontology/pipeline, naming]
aliases: [Catalog Partitioning Handoff, Run Output Handoff]
created: 2026-12-09 4:30 PM
updated: 2026-12-10 1:45 AM
workstream: Harm Ontology / v0.03.01 / pipeline outputs and vocabulary IRIs
latest_session: "[[2026-12-10 Deliberation Stage Implementation and P12-P13 Session]]"
parent_handoff: "[[Handoff - Harm Ontology]]"
previous_handoff: "[[Handoff - Hub and Spoke Tradition Vocabulary]]"
---

# Handoff â€” Catalog Partitioning and Run Outputs

*Rolling, forward-facing note. Overwrite it at each session close; history lives in the session notes and in git. Attach this note to start a new chat.*

**The question this workstream has to answer:** when a council run finishes, what should it leave behind, under what name â€” and how should a harm category's IRI encode the perspective that owns it, without making identity depend on a label or a position that is expected to move?

## Status

- **Implemented this session (logged):** D14, property definitions live in `ho:` and `hovoc:` holds only individuals; D15, export is a named stage; D17/D18, the persona fidelity gate and the no-compression roster render. [[ho-def.ttl]] exists (4 classes, 34 property declarations, including the new `ho:clashesWith` and `ho:dissentingMember`); `modules/05-exporter.md` exists; `modules/01-council-instantiator.md` is rewritten as a rejection gate; the four `hovoc:` properties are renamed `ho:` in the V4 spec and modules 01/04; `05-exporter` is in `SKILL.md` and the ledger `active_stage` enum.
- **Implemented 2026-12-10: `scripts/export-ttl.ps1` (stage 05 as a program).** 961 lines of PowerShell 5.1 (no Python on this machine); `modules/05-exporter.md` rewritten to run-and-audit. Tested against the 12-08 ledger: without a `scheme` block it refuses at the precondition gate and writes only the report; with a test `scheme` block it writes 31 concepts / 1,386 triples, all six gates pass, two runs are byte-identical in TTL, roster and report, and a deliberately wrong `dimension_word_counts` fails the fidelity gate and blocks the TTL. Its output matches the historical artifact's structure (27 of 31 top concepts, the same CP-08/CP-09 S27 drop) and repairs the one semantic defect the old export had: `dcterms:created` is now `^^xsd:date`, not `@en`. It has no concept of a perspective or `perspectives[]` yet, so a conforming multi-catalog export still needs P10â€“P13.
- **Accepted 2026-12-10 (author: "accept recommendations"): the exporter is a script, and stage 04 batches by concept.** A 31-concept export at the spec's own ceilings is ~35â€“40k output tokens â€” above any single response and linear in category count â€” so `05-exporter` becomes a deterministic program reading the ledger, with the module reduced to running it and auditing the report. Metadata population is batched N concepts at a time and appended to the ledger, because prose cannot be scripted; export runs once, whole, after a completeness check. Batching the export is not a separate design question: under A the partition is the batch. Logged 2026-12-10 in [[Decisions_Log]].
- **Deliberation is a separate workstream and was unowned until 2026-12-09:** [[Handoff - Deliberation Stage]]. Personas are now calibrated instruments with nowhere to argue â€” no `run_seed`, no turn log, no stage between inventory and synthesis. It does not block step 1 below (regeneration is that stage's test input), but without it no run can demonstrate seed-dependent divergence.
- **The 12-08 roster fails the new gate at roughly 4.7Ã— under budget:** 854 words of persona prose across 11 members, against a 4,015-word floor. Every dimension of every member is short â€” Core Perspective ranges 14â€“25 words against 75â€“140, Communication Style 8â€“14 against 90â€“160. The roster must be regenerated, not edited up; padding a compressed persona does not restore the missing content.
- **Proposed, nothing implemented:** P10, P11 below. No category IRI was minted or changed; no TTL regenerated; the 2026-12-08 `.ttl` remains the historical artifact.
- **Decided 2026-12-10:** P12 (namespace partition) confirmed â€” one w3id project dir `https://w3id.org/hovoc/`; perspective as path segment (`/catalog/<perspective-slug>/...`); prefixes aliases only; cross-tradition council emits N per-perspective catalogs under adopt A; 12-08 mixed scheme is prototype/historical evidence. P13 (category local names) confirmed â€” stable mint-order local name `<CODE>-<NNNN>` (never reused); label in `skos:prefLabel`; hierarchy in `skos:broader` only; coordinates generated at export/display, never identity/hand-edited. Logged in [[Decisions_Log]].
- **Blocking:** adopt A is the premise of P12/P13 and no 2026-12-07 row for it is present in [[Decisions_Log]] â€” verify or restore before treating it as logged. HD30 still bars `usesHarmCategory`, generated `skos:inScheme` and any mapping grade. Namespace consistency still to settle (`https://w3id.org/ho/def#` vs `/hovoc/def#`).
- **Waiting on the author:** P9 scope question (does a category classify a harm, respond to it, or both), P10/P11 (run artifacts / run_id), and 12-08 fate decision.

## Where we are

- **A is the partition, already adopted.** One home catalog per perspective; no scheme may contain categories from two perspectives; `skos:broader` never crosses a catalog; sharing by `skos:closeMatch` / `skos:exactMatch` / `skos:related`. **Clause 4 amended 2026-12-10 (S56):** "`closeMatch`/`exactMatch` never inside one [catalog]" is withdrawn in substance. SKOS rules out in-scheme `closeMatch` by convention only (Reference §10.6.1), the property's meaning ("interchangeable in some information retrieval applications") is location-independent, and whether a link crosses a catalog is derivable from the two endpoints' `skos:inScheme` — so banning it encodes a derivable fact in property choice. What survives is the rule the clause was proxying for: **a mapping link never substitutes for a home.** The single `hovoc:` namespace was the hand-written export's shortcut, not the design.
- **The 12-08 export is a prototype, not a catalog — but the diagnosis needed correcting.** All 31 categories belong to **one** perspective (the ancient council), spread across **11** distinct traditions (Hippocratic Medicine 4, Epicurean Naturalism 4, Aristotelian Ethics 4, Imperial Stoicism 3, Stoic Discipline 3, Socratic Dialectic 3, Vajrayana Tantra 2, Kagyu Lineage 2, Confucian Ethics 2, Daoist Cosmology 2, Daoist Perspectivism 2). A partitions by perspective; `ho:tradition` is orthogonal to it ([[ho-def.ttl]]: "one perspective may host several traditions"), so neither the tradition count nor the 11 `related` links nor the 11 in-scheme `closeMatch` links are defects. The actual defects are: `CP-01`…`CP-31` are run-local candidate identifiers in published form (P13 wants `<CODE>-<NNNN>`); the scheme is named after the **run** ("Ancient council harm vocabulary"), not the perspective; and no ledger field names the perspective at all, which is why that name had to be invented at export time (S54). The exporter demands `scheme_iri` but has no concept of a perspective, so a conforming re-export needs a `perspectives[]` mapping first.
- **Authority is not the same thing as prefix.** w3id asks for one top-level directory per project and warns against generic words. So `w3id.org/legal/`, `/cogsci/`, `/ethics/` are several generic claims; `w3id.org/<one-id>/legal/` is one claim with a path. `legal:` can still be a declared prefix â€” a prefix is an alias, not an authority.
- **The partition axis must be one kind of thing.** The author's example list mixes a discipline (`cogsci`), a tradition (`classphil`), another discipline (`ethic`), and a branch of one (`judicial`). Under A the only admissible owner is a `PerspectiveType`. Discipline prefixes stay on terminology schemes, not on categories.
- **A namespace-per-perspective bakes A into every IRI.** That is acceptable only because `closeMatch` is the sharing edge, so a second perspective adopting a category needs no IRI change. If A is ever reversed, the IRIs become false statements about ownership.
- **`LH-01.01_Statutory_Violation` splits into three separable questions.** The perspective prefix (`LH`) is good. The label in the IRI is volatile â€” labels are the most-edited field in this project, and P9 is open precisely because they changed. The coordinate encodes tree position in a tree P7 exists to move. Recommendation: mint-order identity (`LH-0042`), label in `skos:prefLabel`, coordinate generated for display only.
- **A stored coordinate duplicates `skos:broader`.** The 2026-11-28 rule already settled this pattern: generate `skos:inScheme`, never hand-store it. A hand-maintained `01.01` is the same defect in a new place; if it is wanted at all, generate it at export.
- **The roster belongs to the run, not to the vocabulary layer.** It is a record of one generation event. It must be rendered by the exporter, not written by stage 01, because produced concepts are only known after stage 04; otherwise the file goes stale on the next pass. Its content is now settled (D18): a transcription, all five dimensions, verbatim, never a summary and never a table cell. Only its location and filename are open (P10).
- **Filename defect, concretely:** `hovoc-v4-ancient-council-20261208-01` encodes the skill version (wrong axis â€” a v5 rerun splits the list), a date with no time (cannot separate two runs in a day), and `-01` with no defined meaning (run sequence or export revision?).

## Pending (proposed, not decided)

**P10 â€” Run artifacts and the run note.**
Every run emits three files under one `run_id`: `<run_id>.ledger.json` (machine state), `<run_id>.ttl` (published graph), `<run_id>.md` (human entry point: full roster, export summary, gate status, repairs, links). The separate `.export-report.json` is dropped; its data lives in a ledger `export` block and is rendered into the note. Roster content: member id, figure, tradition, perspective, archetype, the five dimensions verbatim, produced concept ids, rival links. Deterministic order, no invented prose â€” **content contract settled under D18; only the location and filename remain open**, along with whether a machine-readable roster twin is needed at all.

**P11 â€” Run identity and filenames.**
`run_id = <scope>__<YYYY-MM-DD>T<HHMM>Z__s<seed4>`, assigned once at stage 01, stored in the ledger, never re-derived from the clock at export. Scope is a lowercase hyphenated domain or perspective slug; the skill version and the `hovoc` prefix leave the filename and live inside the files. Sorting puts all runs of one scope together, then in time order. *Open:* separator, whether the seed belongs in the filename, and what the scope slug is when a run spans several perspectives.

**P12 â€” Namespace partition.** âœ… Confirmed 2026-12-10.
One authority, one w3id directory for the project (`https://w3id.org/hovoc/`); the perspective is a path segment: `https://w3id.org/hovoc/catalog/<perspective-slug>/<local-name>`. Declared prefixes (`legal:`, `cogsci:`, â€¦) may alias those paths for legibility, but a prefix is never an authority and no second top-level identifier is claimed. Cross-tradition council runs emit N per-perspective catalogs (no mixed scheme). 12-08 mixed ancient-council scheme = prototype/historical evidence. *Remaining:* settle `ho:` def base (`https://w3id.org/ho/def#` vs `/hovoc/def#`) before redirects.

**P13 â€” Category local names.** âœ… Confirmed 2026-12-10.
Identity is minted and stable: `<CODE>-<NNNN>` (for example `PE-0001`), never reused. Full IRI: `https://w3id.org/hovoc/catalog/<perspective-slug>/<CODE>-<NNNN>`. `skos:prefLabel` carries the words. A coordinate like `PE-01.01` is generated at export from `skos:broader` and used only in human-facing views; it is not identity, not stored as canonical data, never hand-edited. No label and no hierarchy position in the IRI.

**P9, still open from the previous session:** does a category classify a harm (an assessor applies it), respond to it (it carries a remedial/governance posture), or both? `remedialPosture`, `framedByPerspective`, `usageNote`, `usageExample` and `explanation` cannot be defined until that is answered.

## Next step

1. **Regenerate the roster at full budget** before anything else is built on it (D17). The 12-08 roster is 4.7Ã— under budget and its rival links are absent; `ho:clashesWith` has no source data yet. This is stage 01 and is independent of the partition axis. *In parallel, and blocking nothing here:* [[Handoff - Deliberation Stage]] needs D4/D5 settled before its module can be written.
2. **Answer the axis question:** perspective only, or perspective plus a prototype catalog for cross-tradition runs. P12 and P13 cannot be finalised without it.
3. **Then choose the local-name form** (P13). It is the most expensive thing to change later, because every citation and every mapping inherits it.
4. **Then set `run_id` and the three artifacts** (P10, P11) â€” cheap now, and it stops one more hand-named file.
5. **Then decide the 12-08 export's fate** under A: re-home into per-perspective catalogs, or retire as a prototype and keep only as evidence.
6. Only then extend the exporter script (add `perspectives[]`, the run note, the new filename contract) and register D16. The base exporter is written and tested; this step is now an amendment, not a build.

## Cautions

- **Do not register a w3id directory until the redirect target is live.** The service redirects; it does not host. A pull request pointing at nothing will be asked to wait.
- **Do not claim several top-level directories.** One project, one directory, paths underneath.
- **Do not mint a category IRI before P12 and P13 are decided.** IRIs are the most expensive thing in the vault to change, and 31 already exist as a prototype.
- **Do not put a label in an IRI.** Labels are the field this project has changed most; SKOS exists to keep identity and label apart.
- **Do not store a coordinate that can be computed.** It is a second copy of the hierarchy and will drift silently.
- **Do not treat the 12-08 export as a conforming catalog.** It violates A's invariant and its `skos:related`/`closeMatch` sit inside one scheme.
- **Do not write the TTL by hand in pieces and concatenate.** If a batch boundary falls inside a concept the file parses as two half-concepts and no gate catches it until the reference check. Whole-file output from the script, or nothing.
- **Do not size the export from the 12-08 files.** 96 KB of ledger and 85.5 KB of TTL are compression artifacts â€” ~55 words of prose per concept against a spec ceiling of ~457. The first conforming run triples both and meets the cap for the first time.
- **Do not summarise a persona at any stage.** The render prints the five dimensions complete, as headed blocks, with bullet breaks intact. Table cells, excerpts and "highlights" are data loss with better formatting.
- **Do not pad a short legacy persona to pass the budget.** The 854-word 12-08 roster is regenerated at stage 01, not expanded in place; length without the missing lineage, prohibition and rival naming is the same centroid in a longer sentence.
- **Every IRI under a perspective path is A-dependent.** If free sharing is ever allowed again, those IRIs state something false; `closeMatch` is the escape hatch that keeps them true.

## Read first

1. [[2026-12-09 Persona Fidelity and Roster Completeness Session]] â€” D17/D18, the budget table, and the 4.7Ã— measurement.
2. [[2026-12-09 Output, Naming and Catalog Partitioning Session]] â€” the namespace, export and naming reasoning, and the author's four questions verbatim.
3. [[Handoff - Hub and Spoke Tradition Vocabulary]] â€” adopt A, the five bags, and the prefix-split caution.
4. [[2026-12-07 Hub and Spoke Vocabulary Layer Session]] â€” why one home per category.
5. [[ho-def.ttl]] â€” the schema and the namespace rule.
6. `copilot/skills/hierarchical-harm-vocabulary-pipeline-v4/modules/05-exporter.md` â€” the export contract as a script's specification; read it with `scripts/export-ttl.ps1`, which implements it.
7. [[Decisions_Log]] â€” D14, D15, D17/D18; confirm whether the 2026-12-07 A row exists.
8. [w3id creating an identifier](https://github.com/perma-id/w3id.org/blob/master/docs/guides/create-an-id.md) â€” one directory, no generic words, live target first.

## Previous sessions

- [[2026-12-10 Deliberation Stage Implementation and P12-P13 Session]] - P12/P13 confirmed/logged; 20261210-01 ledger run through 02/02b/03/04 (05 pending); deliberation contract implemented in v4 modules/schema.
- [[2026-12-09 Persona Fidelity and Roster Completeness Session]] â€” persona budget gate and no-compression roster render implemented (D17, D18); 12-08 roster measured 4.7Ã— under budget.
- [[2026-12-09 Output, Naming and Catalog Partitioning Session]] â€” namespace + export implemented (D14, D15); output and naming opened; P10â€“P13 proposed.
- [[2026-12-07 Hub and Spoke Vocabulary Layer Session]] â€” layer disentangled; A adopted (log row missing at close); anchor-first order.
- [[2026-12-07 Hub and Spoke Catalogs and Council Ownership Session]] â€” ownership and topology; no decision logged.
- [[2026-11-28 Harm Ontology Membership and Vocabulary Session]] â€” single membership record, directional naming, dual typing.

