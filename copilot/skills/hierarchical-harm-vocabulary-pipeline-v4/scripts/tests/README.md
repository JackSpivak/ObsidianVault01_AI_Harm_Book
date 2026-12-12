---
type: test-readme
scope: hierarchical-harm-vocabulary-pipeline-v4 / gate tests (03b hierarchy, 02b deliberation, 03a critic)
status: active
---

# Gate tests

## Purpose
Show that each mechanical gate passes a clean ledger and fails for its own reason. Three suites live here: 03b hierarchy (G-H2, G-H3, G-H6), 02b deliberation (G-D9 to G-D12) and 03a critic (G-C1 to G-C8). Each has its own base fixture, generator and runner; none shares state with another.

## Rationale
A checker can report a pass while checking nothing. This already happened during development more than once: a wrapped empty array disabled the G-H3 branch, so every concept looked placed, and a roster collapsed to one string disabled part of G-D9. A test that fails only on the intended gate is the only evidence that a gate is live.

The test asserts per-gate attribution, not only the overall exit code. A runner that fails for the wrong gate would still exit 1 and hide the error.

## Inputs
- `fixtures/base-03b.ledger.json`: a committed six-concept base (about 1 KB). It is the single clean starting point.
- `new-03b-fixtures.ps1`: the generator. It builds one ledger per case from the base; the case definitions live there, and the base is never edited per case.
- Reads `scripts/run-03b-gates.ps1` and the check scripts it calls.

## Outputs
- Generated ledgers and `manifest.json` in a scratch directory (default `%TEMP%\03b-fixtures`). Nothing generated is committed.
- A table of cases with expected and actual exit codes and failed gates, then a summary line.

## Run instructions
From the skill root:

```
powershell -NoProfile -ExecutionPolicy Bypass -File scripts\tests\test-03b-gates.ps1
```

Exit 0 means every case behaved as expected. Exit 1 means at least one did not, and the table names it.

To generate the cases without testing them:

```
powershell -NoProfile -ExecutionPolicy Bypass -File scripts\tests\new-03b-fixtures.ps1 -OutDir <dir>
```

## Cases
| Case | Expected exit | Gate that fails |
|---|---|---|
| 00-clean | 0 | none |
| 10-g-h2-unaccounted | 1 | G-H2 |
| 11-g-h2-dangling | 1 | G-H2 |
| 12-g-h2-empty-reason | 1 | G-H2 |
| 20-g-h3-unplaced | 1 | G-H3 |
| 30-g-h6-dangling-parent | 1 | G-H6 |
| 31-g-h6-two-cycle | 1 | G-H6 |
| 32-g-h6-self-loop | 1 | G-H6 |

## Known limits
- Covers only the mechanical gates. G-H1 (order), G-H4 (editorial guards) and G-H5 (attested citation) are not tested, because they are not implemented.
- The fixture is synthetic. It proves the gates' logic, not that a real run satisfies them.
- Does not test the verbatim check on `basis`, which is not implemented.
