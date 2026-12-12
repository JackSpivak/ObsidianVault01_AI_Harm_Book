<#
.SYNOPSIS
    Generates the 03b gate test ledgers from the committed base fixture.

.PURPOSE
    The 03b gates (G-H2, G-H3, G-H5, G-H6) are mechanical checks. They are only
    trustworthy if each one has been shown to fail for its own reason. This
    generator builds one ledger per case from a small committed base, so the
    cases are reproducible from source and nothing large is stored in the
    repository.

.RATIONALE
    - A committed base (fixtures/base-03b.ledger.json) is ~1.5 KB. Fourteen copies
      of a real 208 KB run would bloat the repo and tie the tests to a run that
      may change.
    - Each case mutates exactly one thing from a clean base, so a failure in a case
      points at the one property that case was built to test.
    - Generated files go to a scratch directory outside the repository by default,
      so the repository only ever holds the generator and the base.

.INPUT
    fixtures/base-03b.ledger.json  (committed; the clean starting point)

.OUTPUT
    One <case>.ledger.json per case in -OutDir (default: %TEMP%\03b-fixtures).
    Each case has an expected exit code from run-03b-gates.ps1, listed in
    $Cases below and written to manifest.json beside the ledgers.

.PARAMETER OutDir
    Where to write the generated ledgers. Default: $env:TEMP\03b-fixtures.

.EXAMPLE
    powershell -NoProfile -ExecutionPolicy Bypass -File scripts\tests\new-03b-fixtures.ps1
#>

[CmdletBinding()]
param(
    [string]$OutDir = (Join-Path $env:TEMP "03b-fixtures")
)

$ErrorActionPreference = "Stop"
$basePath = Join-Path $PSScriptRoot "fixtures\base-03b.ledger.json"
if (-not (Test-Path -LiteralPath $basePath)) { throw "Base fixture missing: $basePath" }

New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

function Copy-Base {
    # Deep copy via JSON round trip, so mutations never leak between cases.
    return (Get-Content -LiteralPath $basePath -Raw | ConvertFrom-Json)
}

function Set-Field($obj, [string]$name, $value) {
    $obj | Add-Member -NotePropertyName $name -NotePropertyValue $value -Force
}

function New-Hint([string]$id, [string]$text, [string]$member, [string]$basis) {
    # A correct hint: basis equals its stored quote record, attributed to the same member (Decision 3B amendment 2).
    [pscustomobject]@{
        hint_id = $id; hint_text = $text; source_member_id = $member; basis = $basis
        quote_record = [pscustomobject]@{ member_id = $member; words = $basis; source = "fixture: roster dimension (captured at stage 02)" }
    }
}

# Build a placed-and-justified base: AC-01 -> AC-02 placed; every other top-level concept justified.
function Set-PlacedBase($l) {
    # Every concept carries origin_hint_ids (empty by default), so cases can assign it directly.
    foreach ($c in $l.concepts) { Set-Field $c "origin_hint_ids" @() }
    # Every concept also carries a citation, so that a case which turns a concept into a
    # parent (the cycle cases place AC-01 or AC-03 under something) fails G-H6 alone and
    # not G-H5 as well. G-H5 reads the citation only where a concept actually has children.
    foreach ($c in $l.concepts) {
        if ($c.PSObject.Properties.Name -notcontains "source_member_id") { Set-Field $c "source_member_id" "M01" }
        if (-not ($c.PSObject.Properties.Name -contains "source_text")) { Set-Field $c "source_text" "Fixture A, Discussion 1.1 (fixture citation)" }
    }
    $ids = @($l.concepts | ForEach-Object { [string]$_.id })
    $l.concepts[0].broader_ids = @($ids[1])
    foreach ($c in $l.concepts) {
        if (@($c.broader_ids).Count -eq 0) {
            $c.top_concept_justification = "Top-level: no parent fits; tested and failed containment."
        }
    }
}

# Two hints on two inventory items, both accounted for by default.
function Add-Hints($l) {
    Set-Field $l.raw_inventory[0] "candidate_parent_hints" @(New-Hint "HINT-001" "harms to the body" "M01" "one of many possible harms to the body")
    Set-Field $l.raw_inventory[1] "candidate_parent_hints" @(New-Hint "HINT-002" "harms to the psyche" "M02" "a harm of the psyche, as opposed to the body")
}

# Each case: name, expected exit code from run-03b-gates.ps1, what it tests, and the mutation.
$Cases = @(
    @{ name = "00-clean";            want = 0; tests = "All three mechanical gates pass on a fully accounted, placed, acyclic ledger.";
       build = { param($l) Set-PlacedBase $l; Add-Hints $l; $l.concepts[0].origin_hint_ids = @("HINT-001"); Set-Field $l "hint_rejections" @([pscustomobject]@{ hint_id = "HINT-002"; reason = "no children fit the psyche grouping" }) } },

    @{ name = "13-verbatim-no-quote-record"; want = 1; tests = "G-H2 verbatim check fails: HINT-001 has no quote_record stored at capture.";
       build = { param($l) Set-PlacedBase $l; Add-Hints $l; $l.concepts[0].origin_hint_ids = @("HINT-001"); Set-Field $l "hint_rejections" @([pscustomobject]@{ hint_id = "HINT-002"; reason = "rejected for test" }); $l.raw_inventory[0].candidate_parent_hints[0].PSObject.Properties.Remove("quote_record") } },

    @{ name = "14-verbatim-basis-differs"; want = 1; tests = "G-H2 verbatim check fails: HINT-001 basis is not the stored quote record's words.";
       build = { param($l) Set-PlacedBase $l; Add-Hints $l; $l.concepts[0].origin_hint_ids = @("HINT-001"); Set-Field $l "hint_rejections" @([pscustomobject]@{ hint_id = "HINT-002"; reason = "rejected for test" }); $l.raw_inventory[0].candidate_parent_hints[0].basis = "one of many possible harms to the BODY, as it is later paraphrased" } },

    @{ name = "15-verbatim-wrong-member"; want = 1; tests = "G-H2 verbatim check fails: the quote record is attributed to a different member than the hint's source.";
       build = { param($l) Set-PlacedBase $l; Add-Hints $l; $l.concepts[0].origin_hint_ids = @("HINT-001"); Set-Field $l "hint_rejections" @([pscustomobject]@{ hint_id = "HINT-002"; reason = "rejected for test" }); $l.raw_inventory[0].candidate_parent_hints[0].quote_record.member_id = "M09" } },

    @{ name = "10-g-h2-unaccounted"; want = 1; tests = "G-H2 fails only: HINT-002 is neither adopted nor rejected (silently ignored).";
       build = { param($l) Set-PlacedBase $l; Add-Hints $l; $l.concepts[0].origin_hint_ids = @("HINT-001") } },

    @{ name = "11-g-h2-dangling";    want = 1; tests = "G-H2 fails: a concept traces to HINT-999, which is not in the raw inventory.";
       build = { param($l) Set-PlacedBase $l; Add-Hints $l; $l.concepts[0].origin_hint_ids = @("HINT-001", "HINT-999"); Set-Field $l "hint_rejections" @([pscustomobject]@{ hint_id = "HINT-002"; reason = "rejected for test" }) } },

    @{ name = "12-g-h2-empty-reason"; want = 1; tests = "G-H2 fails: a rejection with an empty reason does not count as accounting.";
       build = { param($l) Set-PlacedBase $l; Add-Hints $l; $l.concepts[0].origin_hint_ids = @("HINT-001"); Set-Field $l "hint_rejections" @([pscustomobject]@{ hint_id = "HINT-002"; reason = "" }) } },

    @{ name = "20-g-h3-unplaced";    want = 1; tests = "G-H3 fails only: AC-03 has no parent and no justification.";
       build = { param($l) Set-PlacedBase $l; Add-Hints $l; $l.concepts[0].origin_hint_ids = @("HINT-001"); Set-Field $l "hint_rejections" @([pscustomobject]@{ hint_id = "HINT-002"; reason = "rejected for test" }); $l.concepts[2].top_concept_justification = "" } },

    @{ name = "30-g-h6-dangling-parent"; want = 1; tests = "G-H6 fails only: AC-01 names a parent AC-NOPE that is not a concept.";
       build = { param($l) Set-PlacedBase $l; Add-Hints $l; $l.concepts[0].origin_hint_ids = @("HINT-001"); Set-Field $l "hint_rejections" @([pscustomobject]@{ hint_id = "HINT-002"; reason = "rejected for test" }); $l.concepts[0].broader_ids = @("AC-NOPE") } },

    @{ name = "31-g-h6-two-cycle";  want = 1; tests = "G-H6 fails only: AC-01 and AC-02 are each other's parent.";
       build = { param($l) Set-PlacedBase $l; Add-Hints $l; $l.concepts[0].origin_hint_ids = @("HINT-001"); Set-Field $l "hint_rejections" @([pscustomobject]@{ hint_id = "HINT-002"; reason = "rejected for test" }); $l.concepts[1].broader_ids = @("AC-01") } },

    @{ name = "32-g-h6-self-loop";  want = 1; tests = "G-H6 fails only: AC-03 is its own parent (a cycle of length one).";
       build = { param($l) Set-PlacedBase $l; Add-Hints $l; $l.concepts[0].origin_hint_ids = @("HINT-001"); Set-Field $l "hint_rejections" @([pscustomobject]@{ hint_id = "HINT-002"; reason = "rejected for test" }); $l.concepts[2].broader_ids = @("AC-03") } },

    @{ name = "40-g-h5-no-member";  want = 1; tests = "G-H5 fails only: the attested parent AC-02 carries no source_member_id, so its grouping is uncited.";
       build = { param($l) Set-PlacedBase $l; Add-Hints $l; $l.concepts[0].origin_hint_ids = @("HINT-001"); Set-Field $l "hint_rejections" @([pscustomobject]@{ hint_id = "HINT-002"; reason = "rejected for test" }); $l.concepts[1].PSObject.Properties.Remove("source_member_id") } },

    @{ name = "41-g-h5-unknown-member"; want = 1; tests = "G-H5 fails only: AC-02 cites M99, which is not in ledger.roster, so the citation does not resolve.";
       build = { param($l) Set-PlacedBase $l; Add-Hints $l; $l.concepts[0].origin_hint_ids = @("HINT-001"); Set-Field $l "hint_rejections" @([pscustomobject]@{ hint_id = "HINT-002"; reason = "rejected for test" }); $l.concepts[1].source_member_id = "M99" } },

    @{ name = "42-g-h5-no-text";    want = 1; tests = "G-H5 fails only: AC-02 names a member but no text, so nothing names the grouping.";
       build = { param($l) Set-PlacedBase $l; Add-Hints $l; $l.concepts[0].origin_hint_ids = @("HINT-001"); Set-Field $l "hint_rejections" @([pscustomobject]@{ hint_id = "HINT-002"; reason = "rejected for test" }); $l.concepts[1].source_text = "" } }
)

$manifest = @()
foreach ($case in $Cases) {
    $l = Copy-Base
    & $case.build $l
    $path = Join-Path $OutDir ($case.name + ".ledger.json")
    $l | ConvertTo-Json -Depth 30 | Set-Content -LiteralPath $path -Encoding UTF8
    $manifest += [pscustomobject]@{ case = $case.name; ledger = (Split-Path -Leaf $path); want_exit = $case.want; tests = $case.tests }
}

$manifest | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $OutDir "manifest.json") -Encoding UTF8
Write-Output ("Generated " + $Cases.Count + " case ledgers in " + $OutDir + " (manifest.json written)")
