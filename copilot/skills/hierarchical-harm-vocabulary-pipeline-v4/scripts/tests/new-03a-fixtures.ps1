<#
.SYNOPSIS
    Generates the 03a critic gate test ledgers (G-C1 to G-C8) from a committed base.

.PURPOSE
    The critic gates enforce independence, the null rule, the located fault, and type-specific
    evidence. Each case breaks one rule, so a failure points at the one gate it targets.

.RATIONALE
    - One small committed base keeps the suite reproducible and reviewable.
    - Each case mutates one property. A case that trips a second gate is a fixture defect.
    - G-C7 and G-C8 exist because six live critiques faulted wording their concepts did not
      contain (or paired a type with a consequence that did not follow) and every earlier gate
      passed them. The cases below reproduce that defect class mechanically.
    - Generated files go to a scratch directory, not the repository.

.INPUT
    fixtures/base-03a.ledger.json

.OUTPUT
    One <case>.ledger.json per case plus manifest.json in -OutDir. Each manifest row carries
    want_exit, the gates expected to trip, and want_review (the non-gate REVIEW flag).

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
    @{ name = "00-clean"; want = 0; trips = @(); review = $false;
       build = { param($l) } },

    @{ name = "10-g-c1-concept-uncritiqued"; want = 1; trips = @("G-C1"); review = $true;
       # AC-02 has no critique at all. Silence is not a pass. Removing the only null critique also
       # leaves a pass with no survival, so the REVIEW flag is expected.
       build = { param($l) $l.critiques = @($l.critiques | Where-Object { $_.target_concept_id -ne "AC-02" }) } },

    @{ name = "20-g-c2-same-tradition-critic"; want = 1; trips = @("G-C2"); review = $false;
       # AC-01 is Fixture Alpha; its critic R-01 is also Fixture Alpha. Independence fails.
       build = { param($l) (Get-Crit $l "CR-001").critic_member_id = "R-01" } },

    @{ name = "30-g-c3-no-steelman"; want = 1; trips = @("G-C3"); review = $false;
       # The steelman is empty: P4 requires naming what the concept gets right first.
       build = { param($l) (Get-Crit $l "CR-001").steelman = "" } },

    @{ name = "31-g-c3-bad-critique-type"; want = 1; trips = @("G-C3"); review = $false;
       build = { param($l) (Get-Crit $l "CR-001").critique_type = "disagree" } },

    @{ name = "40-g-c4-null-no-stop"; want = 1; trips = @("G-C4"); review = $false;
       # A no_change with no stop_condition. An unreasoned null is a failure.
       build = { param($l) $c = Get-Crit $l "CR-002"; $c.stop_condition = $null } },

    @{ name = "41-g-c4-null-bad-stop"; want = 1; trips = @("G-C4"); review = $false;
       # A stop_condition that is not in the permitted list.
       build = { param($l) (Get-Crit $l "CR-002").stop_condition = "because_i_said_so" } },

    @{ name = "42-g-c4-null-no-reason"; want = 1; trips = @("G-C4"); review = $false;
       # The null has a valid stop_condition but no reason.
       build = { param($l) (Get-Crit $l "CR-002").reason = "" } },

    @{ name = "50-g-c5-bad-consequence"; want = 1; trips = @("G-C5"); review = $false;
       # 'revise' is not one of the five permitted consequences.
       build = { param($l) (Get-Crit $l "CR-001").consequence = "revise" } },

    @{ name = "60-g-c6-all-null-saturated"; want = 1; trips = @("G-C6"); review = $false;
       # Every critique is a reasoned null, yet the pass records saturation. A null pass is not
       # completeness. The stop_condition here is deliberately one the design says is NOT
       # evidence of saturation; it is used only to make every critique a null.
       build = { param($l)
           (Get-Crit $l "CR-001").consequence = "no_change"
           (Get-Crit $l "CR-001").stop_condition = "inter_council_saturation"
           (Get-Crit $l "CR-001").reason = "The scope is already accounted for by an existing concept; the critique adds nothing."
           $l.iteration_log[0].saturation_reached = $true } },

    @{ name = "61-g-c6-mixed-saturated-ok"; want = 0; trips = @(); review = $false;
       # One critique adds a leaf, so the pass is not all-null. G-C6 must not fire here.
       # Note the limit: G-C6 does not test whether saturation on a mixed pass is justified.
       build = { param($l) $l.iteration_log[0].saturation_reached = $true } },

    @{ name = "70-g-c7-no-quote"; want = 1; trips = @("G-C7"); review = $false;
       # No faulted_quote. A critique that quotes nothing cannot be located in the concept.
       build = { param($l) (Get-Crit $l "CR-001").faulted_quote = "" } },

    @{ name = "71-g-c7-quote-not-in-concept"; want = 1; trips = @("G-C7"); review = $false;
       # The quote is well formed but the concept does not contain it: the critique is aimed at
       # a definition of its own making. This is the live defect CR-001 showed.
       build = { param($l) (Get-Crit $l "CR-001").faulted_quote = "repetition always bends perception away from the mean" } },

    @{ name = "72-g-c7-target-missing"; want = 1; trips = @("G-C1","G-C7"); review = $false;
       # The critique points at a concept id that does not exist. G-C1 fires too, because the
       # real concept is now uncovered; both findings are true and the case asserts both.
       build = { param($l) (Get-Crit $l "CR-001").target_concept_id = "AC-99" } },

    @{ name = "80-g-c8-duplicate-no-target"; want = 1; trips = @("G-C8"); review = $false;
       # A duplication finding that names no concept it duplicates. A label, not a finding.
       build = { param($l) $c = Get-Crit $l "CR-001"; $c.critique_type = "duplicate"; $c.consequence = "absorb" } },

    @{ name = "81-g-c8-misclassification-no-categories"; want = 1; trips = @("G-C8"); review = $true;
       # misclassification without the category used or the category it belongs under. Splitting it
       # leaves no null, so the REVIEW flag is expected too.
       build = { param($l) $c = Get-Crit $l "CR-002"; $c.critique_type = "misclassification"; $c.consequence = "split"; $c.stop_condition = $null; $c.reason = $null } },

    @{ name = "82-g-c8-scope-collapse-one-scope"; want = 1; trips = @("G-C8"); review = $false;
       # A collapse needs two scopes to collapse. One is not a collapse.
       build = { param($l) (Get-Crit $l "CR-001").collapsed_scopes = @("the whole category") } },

    @{ name = "83-g-c8-type-consequence-mismatch"; want = 1; trips = @("G-C8"); review = $false;
       # duplicate leading to new_leaf: a duplication cannot be resolved by adding a leaf.
       build = { param($l) $c = Get-Crit $l "CR-001"; $c.critique_type = "duplicate"; $c.duplicate_of = "AC-02"; $c.consequence = "new_leaf" } },

    @{ name = "84-g-c8-duplicate-same-concept"; want = 1; trips = @("G-C8"); review = $false;
       # A concept cannot duplicate itself.
       build = { param($l) $c = Get-Crit $l "CR-001"; $c.critique_type = "duplicate"; $c.duplicate_of = "AC-01"; $c.consequence = "absorb" } },

    @{ name = "90-review-no-null"; want = 0; trips = @(); review = $true;
       # Every critique produces a change, so no concept survives. Structurally valid (exit 0),
       # but the checker must print the REVIEW flag: a pass where nothing survives is a pattern.
       build = { param($l) $c = Get-Crit $l "CR-002"; $c.consequence = "split"; $c.stop_condition = $null; $c.reason = $null } }
)

$manifest = @()
foreach ($case in $Cases) {
    $l = Copy-Base
    & $case.build $l
    $path = Join-Path $OutDir ($case.name + ".ledger.json")
    $l | ConvertTo-Json -Depth 30 | Set-Content -LiteralPath $path -Encoding UTF8
    $manifest += [pscustomobject]@{ case = $case.name; ledger = (Split-Path -Leaf $path); want_exit = $case.want; trips = @($case.trips); want_review = $case.review }
}
$manifest | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $OutDir "manifest.json") -Encoding UTF8
Write-Output ("Generated " + $Cases.Count + " case ledgers in " + $OutDir)
