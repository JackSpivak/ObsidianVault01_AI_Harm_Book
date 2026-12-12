<#
.SYNOPSIS
    Gates G-C1 to G-C6 for 03a-critic (Decision 3b: critic stage and reasoned nulls).

.DESCRIPTION
    Reads a pipeline ledger and checks the critique record only:
      G-C1  every concept has at least one critique (silence is not a pass).
      G-C2  no critic shares the concept's tradition (independence).
      G-C3  every critique has a steelman and a response, and a permitted critique_type.
      G-C4  every no_change has a permitted stop_condition and a non-empty reason.
      G-C5  every consequence is one of the five permitted values.
      G-C6  a pass made only of reasoned nulls is not recorded as saturated.

    It checks structure and the null rule. It does not judge whether a critique is correct.
    Exit 0 = pass, 1 = fail, 2 = unreadable ledger.

.PARAMETER LedgerPath
    Path to <run_id>.ledger.json.
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$LedgerPath
)

$ErrorActionPreference = "Stop"

try {
    $ledger = Get-Content -LiteralPath $LedgerPath -Raw | ConvertFrom-Json
} catch {
    Write-Output ("G-C - cannot read ledger: " + $_.Exception.Message)
    exit 2
}

function Get-Array($obj, [string]$name) {
    if ($obj.PSObject.Properties.Name -contains $name -and $null -ne $obj.$name) {
        return , @($obj.$name)
    }
    return , @()
}
function Get-Field($obj, [string]$name) {
    if ($obj.PSObject.Properties.Name -contains $name) { return $obj.$name }
    return $null
}

$permittedType = @("omission", "misclassification", "over_abstraction", "scope_collapse", "duplicate")
$permittedConsequence = @("new_leaf", "split", "absorb", "no_change", "dissent")
$permittedStop = @("ontological_distinction_fail", "textual_provenance_fail", "inter_council_saturation")

$concepts = Get-Array $ledger "concepts"
$critiques = Get-Array $ledger "critiques"
$roster = Get-Array $ledger "roster"

$conceptById = @{}
foreach ($c in $concepts) { $conceptById[[string]$c.id] = $c }
$rosterById = @{}
foreach ($m in $roster) { $rosterById[[string]$m.id] = $m }

$g1 = New-Object System.Collections.Generic.List[string]
$g2 = New-Object System.Collections.Generic.List[string]
$g3 = New-Object System.Collections.Generic.List[string]
$g4 = New-Object System.Collections.Generic.List[string]
$g5 = New-Object System.Collections.Generic.List[string]
$g6 = New-Object System.Collections.Generic.List[string]

# G-C1: coverage. Every concept must be critiqued at least once.
$critiquedIds = @{}
foreach ($cr in $critiques) { $critiquedIds[[string](Get-Field $cr "target_concept_id")] = $true }
foreach ($id in ($conceptById.Keys | Sort-Object)) {
    if (-not $critiquedIds.ContainsKey($id)) { $g1.Add("G-C1: concept '$id' has no critique (silence is not a pass)") }
}

foreach ($cr in $critiques) {
    $cid = [string](Get-Field $cr "critique_id")
    $target = [string](Get-Field $cr "target_concept_id")
    $critic = [string](Get-Field $cr "critic_member_id")

    # G-C2: independence. The critic's tradition must differ from the concept's tradition.
    if ($conceptById.ContainsKey($target) -and $rosterById.ContainsKey($critic)) {
        $ct = [string]$conceptById[$target].tradition
        $mt = [string]$rosterById[$critic].tradition
        if ($ct -eq $mt -and -not [string]::IsNullOrWhiteSpace($ct)) {
            $g2.Add("G-C2: critique '$cid' of '$target' is by '$critic', who shares its tradition '$ct'")
        }
    } elseif (-not $rosterById.ContainsKey($critic)) {
        $g2.Add("G-C2: critique '$cid' names critic '$critic', who is not a seated member")
    }

    # G-C3: P4 uptake. Steelman and response present; critique_type permitted.
    if ([string]::IsNullOrWhiteSpace([string](Get-Field $cr "steelman"))) {
        $g3.Add("G-C3: critique '$cid' has no steelman (P4: name what the concept gets right first)")
    }
    if ([string]::IsNullOrWhiteSpace([string](Get-Field $cr "response"))) {
        $g3.Add("G-C3: critique '$cid' has no response (the specific failure)")
    }
    $ctype = [string](Get-Field $cr "critique_type")
    if ($permittedType -notcontains $ctype) {
        $g3.Add("G-C3: critique '$cid' has critique_type '$ctype', not one of: $($permittedType -join ', ')")
    }

    # G-C5: consequence closed.
    $cons = [string](Get-Field $cr "consequence")
    if ($permittedConsequence -notcontains $cons) {
        $g5.Add("G-C5: critique '$cid' has consequence '$cons', not one of: $($permittedConsequence -join ', ')")
    }

    # G-C4: reasoned null.
    if ($cons -eq "no_change") {
        $stop = [string](Get-Field $cr "stop_condition")
        $reason = [string](Get-Field $cr "reason")
        if ($permittedStop -notcontains $stop) {
            $g4.Add("G-C4: no_change '$cid' has stop_condition '$stop', not one of: $($permittedStop -join ', ')")
        }
        if ([string]::IsNullOrWhiteSpace($reason)) {
            $g4.Add("G-C4: no_change '$cid' has no reason (an unreasoned null is a failure, not a finding)")
        }
    }
}

# G-C6: a pass made only of reasoned nulls must not be recorded as saturated.
$allNull = ($critiques.Count -gt 0) -and (@($critiques | Where-Object { [string](Get-Field $_ "consequence") -ne "no_change" }).Count -eq 0)
$passes = Get-Array $ledger "iteration_log"
$lastPass = if ($passes.Count) { $passes[$passes.Count - 1] } else { $null }
if ($allNull -and $null -ne $lastPass -and ([string](Get-Field $lastPass "saturation_reached") -eq "True")) {
    $g6.Add("G-C6: every critique is a reasoned null, yet the last pass records saturation_reached: true. A null pass does not establish completeness.")
}

$gates = [ordered]@{
    "G-C1" = $g1; "G-C2" = $g2; "G-C3" = $g3; "G-C4" = $g4; "G-C5" = $g5; "G-C6" = $g6
}
$failures = New-Object System.Collections.Generic.List[string]
foreach ($k in $gates.Keys) { $failures.AddRange([string[]]$gates[$k]) }

$states = @($gates.Keys | ForEach-Object { $_ + " " + $(if ($gates[$_].Count -eq 0) { "pass" } else { "FAIL" }) })
Write-Output ($states -join "  ")
Write-Output ("Critiques: " + $critiques.Count + " over " + $conceptById.Count + " concept(s); reasoned nulls: " + @($critiques | Where-Object { [string](Get-Field $_ "consequence") -eq "no_change" }).Count)
foreach ($f in $failures) { Write-Output ("  - " + $f) }

if ($failures.Count -eq 0) { exit 0 } else { exit 1 }
