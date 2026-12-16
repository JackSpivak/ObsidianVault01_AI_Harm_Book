---
type: test-readme
scope: hierarchical-harm-vocabulary-pipeline-v5 / gate tests (03b hierarchy, 02b deliberation, 03a critic)
status: active
---

# Gate tests

## Purpose
Show that each mechanical gate passes a clean ledger and fails for its own reason. Three suites live here: 03b hierarchy (G-H2, G-H3, G-H5, G-H6), 02b deliberation (G-D9 to G-D12) and 03a critic (G-C1 to G-C10). Each has its own base fixture, generator and runner; none shares state with another.

## Rationale
A checker can report a pass while checking nothing. This already happened during development more than once: a wrapped empty array disabled the G-H3 branch, so every concept looked placed, and a roster collapsed to one string disabled part of G-D9. A test that fails only on the intended gate is the only evidence that a gate is live.

The test asserts per-gate attribution, not only the overall exit code. A runner that fails for the wrong gate would still exit 1 and hide the error.

## Inputs
- `fixtures/base-03b.ledger.json`: a committed six-concept base (about 1.5 KB, two roster members so G-H5 has a roster to resolve against). It is the single clean starting point.
- `new-03b-fixtures.ps1`: the generator. It builds one ledger per case from the base; the case definitions live there, and the base is never edited per case.
- Reads `scripts/run-03b-gates.ps1` and the check scripts it calls.

## Outputs
- Generated ledgers and `manifest.json` in a scratch directory (default `%TEMP%\03b-fixtures`). Nothing generated is committed.
- A table of cases with expected and actual exit codes and failed gates, then a summary line.

## Run instructions
From the skill root, one command per suite:

```
powershell -NoProfile -ExecutionPolicy Bypass -File scripts\tests\test-03b-gates.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File scripts\tests\test-02b-gates.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File scripts\tests\test-03a-gates.ps1
```

| Suite | Checker | Cases | Base fixture |
|---|---|---|---|
| 03b hierarchy | `scripts/run-03b-gates.ps1` (calls `check-hierarchy.ps1`, `check-hint-accounting.ps1`) | 14 | `fixtures/base-03b.ledger.json` |
| 02b deliberation | `scripts/check-deliberation.ps1` | see `new-02b-fixtures.ps1` | `fixtures/base-02b.ledger.json` |
| 03a critic | `scripts/check-critiques.ps1` | 26 | `fixtures/base-03a.ledger.json` |

Exit 0 means every case behaved as expected. Exit 1 means at least one did not, and the table names it.

To generate a suite's cases without testing them, run its `new-*-fixtures.ps1` with `-OutDir <dir>`. Generated ledgers are never committed.

## Cases — 03b
| Case | Expected exit | Gate that fails |
|---|---|---|
| 00-clean | 0 | none |
| 10-g-h2-unaccounted | 1 | G-H2 |
| 11-g-h2-dangling | 1 | G-H2 |
| 12-g-h2-empty-reason | 1 | G-H2 |
| 13-verbatim-no-quote-record | 1 | G-H2 |
| 14-verbatim-basis-differs | 1 | G-H2 |
| 15-verbatim-wrong-member | 1 | G-H2 |
| 20-g-h3-unplaced | 1 | G-H3 |
| 30-g-h6-dangling-parent | 1 | G-H6 |
| 31-g-h6-two-cycle | 1 | G-H6 |
| 32-g-h6-self-loop | 1 | G-H6 |
| 40-g-h5-no-member | 1 | G-H5 |
| 41-g-h5-unknown-member | 1 | G-H5 |
| 42-g-h5-no-text | 1 | G-H5 |

The generator gives every concept a citation, so a case that turns a concept into a parent (the cycle cases) fails G-H6 alone and not G-H5 as well. Cases 13–15 cover the verbatim hint check inside G-H2; G-H5 reads the citation only where a concept actually has children.

## Cases — 03a critic

| Case | Expected exit | Gate that fails | Review flag |
|---|---|---|---|
| 00-clean | 0 | none | no |
| 10-g-c1-concept-uncritiqued | 1 | G-C1 | yes |
| 20-g-c2-same-tradition-critic | 1 | G-C2 | no |
| 30-g-c3-no-steelman | 1 | G-C3 | no |
| 31-g-c3-bad-critique-type | 1 | G-C3 | no |
| 40-g-c4-null-no-stop | 1 | G-C4 | no |
| 41-g-c4-null-bad-stop | 1 | G-C4 | no |
| 42-g-c4-null-no-reason | 1 | G-C4 | no |
| 50-g-c5-bad-consequence | 1 | G-C5 | no |
| 60-g-c6-all-null-saturated | 1 | G-C6 | no |
| 61-g-c6-mixed-saturated-ok | 0 | none | no |
| 70-g-c7-no-quote | 1 | G-C7 | no |
| 71-g-c7-quote-not-in-concept | 1 | G-C7 | no |
| 72-g-c7-target-missing | 1 | G-C1, G-C7 | no |
| 80-g-c8-duplicate-no-target | 1 | G-C8 | no |
| 81-g-c8-misclassification-no-categories | 1 | G-C8 | yes |
| 82-g-c8-scope-collapse-one-scope | 1 | G-C8 | no |
| 83-g-c8-type-consequence-mismatch | 1 | G-C8 | no |
| 84-g-c8-duplicate-same-concept | 1 | G-C8 | no |
| 90-review-no-null | 0 | none | yes |
| 100-g-c9-split-unrealised | 1 | G-C9 | no |
| 101-g-c9-split-unknown-id | 1 | G-C9 | no |
| 102-g-c9-null-with-realised | 1 | G-C9 | no |
| 103-g-c10-stale | 1 | G-C10 | no |
| 104-g-c9-newconcept-own-target | 1 | G-C9 | no |
| 105-g-c7-stale-quote-ok | 0 | none | no |

The last column is the non-gate `REVIEW` flag: it prints when a pass contains no `no_change`. Two cases expect it while exiting 1 (10 and 81) because removing the only null is a side effect of the mutation that trips the gate; case 90 expects it while exiting 0, which is the flag's real purpose. Case 105 is the opposite check on the same mechanism: a critique whose target was rewritten later keeps a quote the rewrite removed, and G-C7 must not fail it, because G-C10 already demands a fresh critique.

## Known limits
- 03b: G-H1 (order) and G-H4 (editorial guards) are not tested, because they are not implemented. G-H4 is also vacuous until a node is flagged `editorialBroaderHarmCategory`.
- 03b: G-H5 checks that a parent's citation exists and resolves against `ledger.roster`. It cannot check that the cited passage names the grouping; that stays a manual reading.
- 03a: G-C6 catches only an all-null saturated pass. A mixed pass can still record saturation without justification, and no case covers that because no gate does.
- 03a: G-C7 proves the quoted wording exists in the target. It cannot prove the quote is the wording at fault. A critique can be located and still be the wrong critique; only review catches that.
- 03a: G-C9 checks that `realised_by` resolves and matches the split form. It cannot check that the realisation is the one the critique asked for: a restatement that rewrites the wrong paragraph still passes.
- 03a: the critic load cap is procedural. No case tests it, because no gate enforces it.
- All fixtures are synthetic. They prove the gates' logic, not that a real run satisfies them.
## v5 note (§9 step 7)
03a fixtures/harness migrated to v5 `new_concept` semantics (26/26 pass). 03b fixtures/harness migrated to v5 G-H3/G-H5/G-H6 only (8/8 pass). 02b fixtures/harness migrated to v5-shaped context (proposal_batches/concept_proposals/admission_recommendations/trace_readings + turn batch/proposal anchors); G-D9/10/11/12 still pass (11/11). check-proposals.ps1 (G-P1/G-P2) and check-admission.ps1 (G-A1-G-A3) have smoke fixture tests (13/13 and 10/10 pass). export-ttl.ps1 has v5 edge-filtering smoke coverage (test-export-edge-filtering.ps1 pass) and bug fixes (mangled edge-filter block, strict-mode domain_of_impact access, v5 known-top keys). scripts/check-deliberation-outputs.ps1 adds mechanical checks for v5 02b turn batch/proposal anchoring and admission_recommendation/trace_reading shape (fixture harness 14/14 pass). Combined runner: scripts/run-proposal-admission-gates.ps1.
