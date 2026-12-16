<#
.SYNOPSIS
    Generates the 03b gate test ledgers from the committed base fixture (v5).

.DESCRIPTION
    v5 mechanical gates for 03b: G-H3, G-H5, G-H6 (G-H2/G-H4 removed).
    Builds one ledger per case from a small committed base.

.PARAMETER OutDir
    Where to write generated ledgers. Default: $env:TEMP\03b-fixtures.
#>
[CmdletBinding()]
param([string]$OutDir = (Join-Path $env:TEMP "03b-fixtures"))
$ErrorActionPreference = "Stop"
$basePath = Join-Path $PSScriptRoot "fixtures\base-03b.ledger.json"
if (-not (Test-Path -LiteralPath $basePath)) { throw "Base fixture missing: $basePath" }
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

function Copy-Base { return (Get-Content -LiteralPath $basePath -Raw | ConvertFrom-Json) }
function Set-Field($obj, [string]$name, $value) { $obj | Add-Member -NotePropertyName $name -NotePropertyValue $value -Force }

function Set-PlacedBase($l) {
    foreach ($c in $l.concepts) {
        if ($c.PSObject.Properties.Name -notcontains "source_member_id") { Set-Field $c "source_member_id" "M01" }
        if (-not ($c.PSObject.Properties.Name -contains "source_text")) { Set-Field $c "source_text" "Fixture A, Discussion 1.1 (fixture citation)" }
        if (-not ($c.PSObject.Properties.Name -contains "broader_ids")) { Set-Field $c "broader_ids" @() }
        if (-not ($c.PSObject.Properties.Name -contains "narrower_ids")) { Set-Field $c "narrower_ids" @() }
    }
    $ids = @($l.concepts | ForEach-Object { [string]$_.id })
    $l.concepts[0].broader_ids = @($ids[1])
    $l.concepts[1].narrower_ids = @($ids[0])
    foreach ($c in $l.concepts) {
        if (@($c.broader_ids).Count -eq 0) { $c.top_concept_justification = "Top-level: no parent fits; tested and failed containment." }
    }
}

$Cases = @(
    @{ name = "00-clean"; want = 0; tests = "All v5 mechanical gates pass (G-H3/G-H5/G-H6).";
       build = { param($l) Set-PlacedBase $l } },

    @{ name = "20-g-h3-unplaced"; want = 1; tests = "G-H3 fails: AC-03 has no parent and no justification.";
       build = { param($l) Set-PlacedBase $l; $l.concepts[2].top_concept_justification = "" } },

    @{ name = "30-g-h6-dangling-parent"; want = 1; tests = "G-H6 fails: AC-01 names a parent AC-NOPE that is not a concept.";
       build = { param($l) Set-PlacedBase $l; $l.concepts[0].broader_ids = @("AC-NOPE") } },

    @{ name = "31-g-h6-two-cycle"; want = 1; tests = "G-H6 fails: AC-01 and AC-02 are each other's parent.";
       build = { param($l) Set-PlacedBase $l; $l.concepts[1].broader_ids = @("AC-01"); $l.concepts[1].top_concept_justification = "" } },

    @{ name = "32-g-h6-self-loop"; want = 1; tests = "G-H6 fails: AC-03 is its own parent (cycle of length one).";
       build = { param($l) Set-PlacedBase $l; $l.concepts[2].broader_ids = @("AC-03"); $l.concepts[2].top_concept_justification = "" } },

    @{ name = "40-g-h5-no-member"; want = 1; tests = "G-H5 fails: attested parent AC-02 has no source_member_id.";
       build = { param($l) Set-PlacedBase $l; $l.concepts[1].PSObject.Properties.Remove("source_member_id") } },

    @{ name = "41-g-h5-unknown-member"; want = 1; tests = "G-H5 fails: AC-02 cites M99, not in roster.";
       build = { param($l) Set-PlacedBase $l; $l.concepts[1].source_member_id = "M99" } },

    @{ name = "42-g-h5-no-text"; want = 1; tests = "G-H5 fails: AC-02 has no source_text.";
       build = { param($l) Set-PlacedBase $l; $l.concepts[1].source_text = "" } }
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
