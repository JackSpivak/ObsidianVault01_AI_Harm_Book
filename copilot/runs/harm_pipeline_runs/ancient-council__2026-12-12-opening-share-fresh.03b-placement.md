# Stage 03b — hierarchy placement (as returned, with review)

Placement by one isolated synthesis pass against the carried set. Returned output recorded as produced. **[REVIEW]** marks flags added on review.

## Hint accounting (G-H2)
No `candidate_parent_hints` exist in this run. **G-H2 passes vacuously** (zero hints, zero to account for). This is the same empty-hint gap the engagement run had; it is not evidence that hints were tested.

## Applied correction (CP-16 distinctness check, 03b)
- **CP-16 is ABSORBED into CP-01.** Status `absorbed`, `absorbed_into` = CP-01, `realised_by` = [CP-01]. Neither placed nor exported.
- **The pass-3 split of CP-01 is recorded as a mistake.** Its rationale (the "or" in CP-01 joined two mechanisms) does not hold: "unequal distribution" and "violation of due share" describe one allocation. CP-01 keeps its wording.
- Evidence: `03b-distinctness-cp16.md`.

## Parents (all SUGGESTED; no roster member names either grouping)
- **CP-19 — Distributive-relational harm (adikia family)** — `node_type: editorialUpperClass`.
  - Justification: CP-01 and CP-12 share the NE V.1–5 section and the distributive frame. Shared source section only; no tradition names them together.
  - Falsifier: a roster passage that treats the distributive act and the injured party's state as unrelated. (The earlier falsifier, a CP-16 collapse, no longer applies: CP-16 is absorbed.)
  - Children: CP-01, CP-12. **Two children; the group is now thin.**
- **CP-20 — Stoic harm through deferred or dependent assent** — `node_type: editorialUpperClass`.
  - Justification: CP-04, CP-06, CP-08 are all Stoic. **[REVIEW] The pass itself says CP-06 and CP-08 do not share a mechanism with CP-04.** The grouping rests on tradition alone.
  - Falsifier: a Stoic roster passage that names the three as one category (would make it attested), or a demonstration that CP-06 and CP-08 do not share the assent mechanism (would dissolve it).
  - Children: CP-04, CP-06, CP-08.

## Placements
| id | placement | evidence level | flags |
|---|---|---|---|
| CP-01 | placed under CP-19 | NE V.1–5 section-level | — |
| CP-12 | placed under CP-19 | section-level | parent-passage check not done |
| CP-16 | placed under CP-19, **provisional** | section-level | **distinctness not checked; may restate CP-01 — if so, merge, do not keep as child** |
| CP-04 | placed under CP-20 | Discourses 1.1, Ench. 1 section-level | no_change flagged; partition untraced |
| CP-06 | placed under CP-20, **weak** | section-level | **mechanism differs from CP-04; misclassification open** |
| CP-08 | placed under CP-20, **weak** | section-level | **mechanism differs from CP-04; does not name whom betrayal wrongs** |
| CP-03 | top-level; tested CP-19, CP-20, both fail containment | verified (Laches) + section-level | trajectory provisional; persona drift flagged |
| CP-09 | top-level; tested CP-20, fails (Epicurean, no grouping) | section-level; mors nihil verified | metaphysics/naming not separated |
| CP-11 | top-level; no parent tested beyond CP-03 | **UNTRACED** | not treated as traced |
| CP-18 | top-level; tested CP-03, fails containment | **commentary-grounded only** | not passage-verified |
| CP-10 | **held** top-level, label withheld | provenance-failed | not placed under any parent |

## Gate check
- **G-H1 order:** 03 is complete (CP-18 kept whole, loop closed). Pass.
- **G-H2 hint accounting:** vacuous pass (no hints). **Not a substantive pass.**
- **G-H3 placement:** every concept is placed or top-level with a justification. Pass.
- **G-H4 suggested-node guards:** both parents carry `editorialUpperClass`, a justification and a falsifier. Pass. (Note: G-H4 is vacuous in the sense that its test was not run mechanically here.)
- **G-H5 attested citation:** no attested parents, so no citation to check. Vacuously satisfied.
- **G-H6 acyclic:** the structure is two parents over disjoint children, no cycles. Pass.

## What the hierarchy actually is
Two suggested groupings over eight placed concepts; eight concepts top-level, two of them (CP-10, CP-11) flagged as held or untraced. **No grouping in this tree is attested by a roster member.** The hierarchy is an editorial structure over the carried set, not a council finding. That is the most important thing the record says about it.

## Open items
1. **CP-16 distinctness check** — if it restates CP-01, merge and CP-19 loses a child.
2. **CP-06 and CP-08 under CP-20** — weak placements; the author may prefer them top-level.
3. **CP-10 label** — held; the author decides whether it is carried.
4. **CP-11 admission** — untraced; the author decides whether it stands.
5. **Hints** — the run recorded none, so hint accounting has never been exercised on a real run. This is a standing gap, not a pass.
6. **Mojibake in the stage-02 file** — `higher_category` for R-01, R-07, R-08 is corrupted from a file-encoding fault. The placements use the concept records, so they are unaffected, but the stage-02 file should be repaired.
