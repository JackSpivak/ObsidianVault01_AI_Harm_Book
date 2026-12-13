# Changelog — hierarchical-harm-vocabulary-pipeline-v5

## v5 (in progress)

**Origin.** Copied from `hierarchical-harm-vocabulary-pipeline-v4` (28 files). v4 is unchanged. v5 revises and upgrades rather than rebuilds.

### Edit 1 — references to v4 replaced with v5
- `SKILL.md`: name, description, title, and the "Core V5 Rules" heading.
- Module titles 01, 02, 02b, 03, 03a, 03b, 04, 05: "(V5)".
- `schemas/ledger-schema.json`: schema title and the inventory description.
- `scripts/export-ttl.ps1`: header line "05-exporter (V5)".
- `scripts/tests/README.md`: scope line.

### Edit 2 — terminology rule (scoped), and its check
- `SKILL.md`: Core V5 Rules gains rule 4. It applies to prose whose subject is HarmCategory or `skos:Concept` vocabulary; outside that subject the word "class" is ordinary and stays in use (the model layer, `owl:Class`, class hierarchies, class-versus-individual decisions).
- New `scripts/check-terminology.ps1`. Reads `SKILL.md` and modules 02, 02b, 03, 03a, 03b, 04, 05 — a fixed list, not a tree. Flags the standalone word, allows `owl:Class` or the marker `<!-- terminology-ok -->` on the line, skips the rule block between `<!-- terminology-check:off -->` and `<!-- terminology-check:on -->`, and does not flag identifiers (a CamelCase or snake_case token has no word boundary at "class").
- Prose fixed where the subject is vocabulary: 04 "exempt for an editorial upper class" → "exempt for an editorial superordinate"; 04 "The upper-class exemptions are listed" → "The exemptions listed"; 04 "(v1 class, source record, transcript)" → "(v1 `owl:Class`, ...)"; 05 "any id duplicated within its class" → "within its record type"; model-layer lines in `SKILL.md` and 05 marked `<!-- terminology-ok -->`.
- **Token decision: `editorialUpperClass` and `editorial_upper_class_exemptions` are kept.** `ho:nodeType` is model-layer (`ho:` is "the model/schema layer" per the namespace rule), and its value names a node's structural role rather than a kind of vocabulary object, which is what rule 4 branch 4 exempts. Renaming would also desynchronise `ho-def.ttl`, whose `skos:scopeNote` states the permitted value, and would rewrite historical records in `copilot/runs`.
- Scope of the check: module 01 and `schemas/*.json` are excluded; the roster and the model layer are their subject.
- **Open.** Whether `ho:` values should follow vocabulary naming after all. If yes, the rename needs `ho-def.ttl`, `concept-property-spec.json`, `ledger-schema.json`, `check-hierarchy.ps1`, `export-ttl.ps1` and modules 03b, 04, 05 in one edit, with the run records left as history.

### References to v4 deliberately kept
These name existing data or record history. Renaming them would break a link or falsely attribute a source.
- `schemas/concept-property-spec.json`, `budget_source` fields ("v4 spec (2026-12-08)" and similar). These record where each word budget came from. The v4 spec is the source, so the attribution is correct.
- `schemas/sample-ledger.json`, `run_id` "classical-philosophy-v4-sample". Existing sample identifier.
- `scripts/export-ttl.ps1`, usage example path `hovoc-v4-ancient-council-20261208-01.ledger.json`. Points at an existing run file.

### Known defects carried from v4 (to be revised in later edits)
Recorded from the 2026-12-12 Opening Share test. These are the target of the v5 revision, not yet changed:
1. Stage 02 does not capture candidate parent hints, so the hint channel (G-H2) never runs.
2. Stage 02 permits knowledge beyond the persona, producing persona drift (R-10) and untraced output (R-11).
3. Traceability is a prose requirement, not a gate the checker reads.
4. The 03 realisation step creates splits without a distinctness check (CP-16 was a restatement; CP-17 was unsourced).
5. The 03a stop-condition values are not enforced (CP-04 and CP-14 used non-standard values).
6. The test harness does not enforce a matched model across the comparison arms.

### Reusable from v4 and the Opening Share test (to be retained, possibly revised)
- The Opening Share Rule (`design note: Design Idea - Opening Share Rule for Generative Deliberation`), as an optional, flagged stage-02 variant. Off by default; the 2026-12-12 test did not show it helps.
- The gates that caught real faults: G-C7 (verbatim faulted quote), G-C8 (type-specific evidence), G-C9 and G-C10 (realisation and staleness), G-H5 (attested citation resolves), and the REVIEW flag for a pass with no null.
- The seeded derivation `sha256(seed|round|roster_index|claim)` with author exclusion, verified against the baseline's recorded schedule.
- The record-not-transcript principle for deliberation.

### Open for decision before later edits
- Whether the Decision 1B editorial-parent machinery is kept, given that it produced two thin suggested groupings in the test run.
- Whether the Adikia, Stoic, Daoist and Buddhist material from the 2026-12-12 run is carried into v5 as a test corpus.
