<#
.SYNOPSIS
    Generates the 03a critic gate test ledgers (G-C1 to G-C6) from a committed base.

.PURPOSE
    The critic gates enforce the null rule and independence. Each case breaks one rule,
    so a failure points at the one gate it targets.

.RATIONALE
    - One small committed base keeps the suite reproducible and reviewable.
    - Each case mutates one property. A case that trips a second gate is a fixture defect.
    - Generated files go to a scratch directory, not the repository.

.INPUT
    fixtures/base-03a.ledger.json

.OUTPUT
    One <case>.ledger.json per case plus manifest.json in -OutDir.

.PARAMETER OutDir
    Default: $env:TEMP\03a-fixtures.
#>

[CmdletBinding()]
param(
    [string]$OutDir = (Join-Path $env:TEMP "03a-fixtures")
)

$ErrorActionPreference = "Stop"
$basePath = Join-Path $PSScriptRoot "fixtures\base-03a.ledger.json"
if (-not (Test-Path -LiteralPath $basePath)) { throw "Base fixture missing: $basePath" }
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

function Copy-Base { return (Get-Content -LiteralPath $basePath -Raw | ConvertFrom-Json) }
function Get-Crit($l, [string]$id) { return @($l.critiques | Where-Object { $_.critique_id -eq $id })[0] }

$Cases = @(
    @{ name = "00-clean"; want = 0; trips = @();
       build = { param($l) } },

    @{ name = "10-g-c1-concept-uncritiqued"; want = 1; trips = @("G-C1");
       # AC-02 has no critique at all. Silence is not a pass.
       build = { param($l) $l.critiques = @($l.critiques | Where-Object { $_.target_concept_id -ne "AC-02" }) } },

    @{ name = "20-g-c2-same-tradition-critic"; want = 1; trips = @("G-C2");
       # AC-01 is Fixture Alpha; its critic R-01 is also Fixture Alpha. Independence fails.
       build = { param($l) (Get-Crit $l "CR-001").critic_member_id = "R-01" } },

    @{ name = "30-g-c3-no-steelman"; want = 1; trips = @("G-C3");
       # The steelman is empty: P4 requires naming what the concept gets right first.
       build = { param($l) (Get-Crit $l "CR-001").steelman = "" } },

    @{ name = "31-g-c3-bad-critique-type"; want = 1; trips = @("G-C3");
       build = { param($l) (Get-Crit $l "CR-001").critique_type = "disagree" } },

    @{ name = "40-g-c4-null-no-stop"; want = 1; trips = @("G-C4");
       # A no_change with no stop_condition. An unreasoned null is a failure.
       build = { param($l) $c = Get-Crit $l "CR-002"; $c.stop_condition = $null } },

    @{ name = "41-g-c4-null-bad-stop"; want = 1; trips = @("G-C4");
       # A stop_condition that is not in the permitted list.
       build = { param($l) (Get-Crit $l "CR-002").stop_condition = "because_i_said_so" } },

    @{ name = "42-g-c4-null-no-reason"; want = 1; trips = @("G-C4");
       # The null has a valid stop_condition but no reason.
       build = { param($l) (Get-Crit $l "CR-002").reason = "" } },

    @{ name = "50-g-c5-bad-consequence"; want = 1; trips = @("G-C5");
       # 'revise' is not one of the five permitted consequences.
       build = { param($l) (Get-Crit $l "CR-001").consequence = "revise" } },

    @{ name = "60-g-c6-all-null-saturated"; want = 1; trips = @("G-C6");
       # Every critique is a reasoned null, yet the pass records saturation. A null pass is not completeness.
       build = { param($l)
           (Get-Crit $l "CR-001").consequence = "no_change"
           (Get-Crit $l "CR-001").stop_condition = "inter_council_saturation"
           (Get-Crit $l "CR-001").reason = "The scope is already accounted for by an existing concept; the critique adds nothing."
           $l.iteration_log[0].saturation_reached = $true } },

    @{ name = "61-g-c6-mixed-saturated-ok"; want = 0; trips = @();
       # One critique adds a leaf, so the pass is not all-null. Saturation may be recorded
       # by the normal test, so G-C6 must not fire here.
       build = { param($l) $l.iteration_log[0].saturation_reached = $true } }
)

$manifest = @()
foreach ($case in $Cases) {
    $l = Copy-Base
    & $case.build $l
    $path = Join-Path $OutDir ($case.name + ".ledger.json")
    $l | ConvertTo-Json -Depth 30 | Set-Content -LiteralPath $path -Encoding UTF8
    $manifest += [pscustomobject]@{ case = $case.name; ledger = (Split-Path -Leaf $path); want_exit = $case.want; trips = @($case.trips) }
}
$manifest | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $OutDir "manifest.json") -Encoding UTF8
Write-Output ("Generated " + $Cases.Count + " case ledgers in " + $OutDir)
