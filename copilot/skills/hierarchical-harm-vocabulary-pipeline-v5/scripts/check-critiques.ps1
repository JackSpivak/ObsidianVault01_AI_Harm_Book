<#
.SYNOPSIS
    Gates G-C1 to G-C8 for 03a-critic (Decision 3b: critic stage and reasoned nulls).

.DESCRIPTION
    Reads a pipeline ledger and checks the critique record:
      G-C1  every concept has at least one critique (silence is not a pass).
      G-C2  no critic shares the concept's tradition (independence).
      G-C3  every critique has a steelman and a response, and a permitted critique_type.
      G-C4  every no_change has a permitted stop_condition and a non-empty reason.
      G-C5  every consequence is one of the five permitted values.
      G-C6  a pass made only of reasoned nulls is not recorded as saturated.
      G-C7  every critique quotes wording the target concept actually contains.
      G-C8  the type carries its own evidence (duplicate_of / misclassified_as+should_be /
            collapsed_scopes) and the consequence is permitted for the type.

    It also prints a REVIEW flag, not a gate, when no concept survived a critique in the pass.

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
    if ($null -ne $obj -and $obj.PSObject.Properties.Name -contains $name) { return $obj.$name }
    return $null
}
function Normalize-Text([string]$s) {
    if ($null -eq $s) { return "" }
    $t = $s.ToLowerInvariant() -replace '\s+', ' '
    $t = $t.Trim()
    # Strip a single surrounding pair of quotation marks, so a quoted phrase matches the corpus.
    $t = $t.Trim([char[]]@([char]0x22, [char]0x27, [char]0x201C, [char]0x201D, [char]0x2018, [char]0x2019))
    return $t.Trim()
}

$permittedType = @("omission", "misclassification", "over_abstraction", "scope_collapse", "duplicate")
$permittedConsequence = @("new_concept", "split", "absorb", "no_change", "dissent")
$permittedStop = @("ontological_distinction_fail", "textual_provenance_fail", "inter_council_saturation")

# Consequences permitted for each type. no_change and dissent are reasoned outcomes of a critique
# that produced no structural change; they are allowed for every type EXCEPT duplicate, where a
# claimed duplication that stands unchanged is a contradiction.
$consequenceForType = @{
    "omission"          = @("new_concept", "split", "no_change", "dissent")
    "misclassification" = @("split", "no_change", "dissent")
    "over_abstraction"  = @("split", "no_change", "dissent")
    "scope_collapse"    = @("split", "new_concept", "no_change", "dissent")
    "duplicate"         = @("absorb", "split", "dissent")
}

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
$g7 = New-Object System.Collections.Generic.List[string]
$g8 = New-Object System.Collections.Generic.List[string]
$g9 = New-Object System.Collections.Generic.List[string]
$g10 = New-Object System.Collections.Generic.List[string]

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
    $ctype = [string](Get-Field $cr "critique_type")
    $cons = [string](Get-Field $cr "consequence")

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
    if ($permittedType -notcontains $ctype) {
        $g3.Add("G-C3: critique '$cid' has critique_type '$ctype', not one of: $($permittedType -join ', ')")
    }

    # G-C5: consequence closed.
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

    # G-C7: located fault. The quoted wording must appear in the target concept.
    # A critique superseded by a later rewrite of the target is history: G-C10 already demands a
    # fresh critique for a changed concept, so the stale quote is not re-validated against new text.
    $superseded = $false
    if ($conceptById.ContainsKey($target)) {
        $lc = Get-Field $conceptById[$target] "last_changed_pass"
        $pn = Get-Field $cr "pass_number"
        if ($null -ne $lc -and $null -ne $pn -and -not [string]::IsNullOrWhiteSpace([string]$pn)) {
            if ([int]$lc -gt [int]$pn) { $superseded = $true }
        }
    }
    $quote = Normalize-Text ([string](Get-Field $cr "faulted_quote"))
    if ($superseded) {
        # no G-C7 finding; the fresh critique carries the check
    } elseif ([string]::IsNullOrWhiteSpace($quote)) {
        $g7.Add("G-C7: critique '$cid' has no faulted_quote (a critique must quote the wording it faults)")
    } elseif (-not $conceptById.ContainsKey($target)) {
        $g7.Add("G-C7: critique '$cid' targets '$target', which is not in concepts; the quote cannot be located")
    } else {
        $t = $conceptById[$target]
        $corpus = Normalize-Text ((([string](Get-Field $t "harm_category_mechanism")) + " " + ([string](Get-Field $t "source_text")) + " " + ([string](Get-Field $t "neighbor_notes"))))
        if (-not $corpus.Contains($quote)) {
            $g7.Add("G-C7: critique '$cid' faults wording '$quote' that does not appear in '$target' (the critique is aimed at a definition the concept does not have)")
        }
    }

    # G-C8: type-specific evidence, and consequence permitted for the type.
    if ($permittedType -contains $ctype) {
        switch ($ctype) {
            "duplicate" {
                $dup = [string](Get-Field $cr "duplicate_of")
                if ([string]::IsNullOrWhiteSpace($dup)) {
                    $g8.Add("G-C8: duplicate '$cid' names no duplicate_of (a duplication finding must name the concept duplicated)")
                } elseif (-not $conceptById.ContainsKey($dup)) {
                    $g8.Add("G-C8: duplicate '$cid' names duplicate_of '$dup', which is not in concepts")
                } elseif ($dup -eq $target) {
                    $g8.Add("G-C8: duplicate '$cid' names itself as duplicate_of")
                }
            }
            "misclassification" {
                if ([string]::IsNullOrWhiteSpace([string](Get-Field $cr "misclassified_as"))) {
                    $g8.Add("G-C8: misclassification '$cid' has no misclassified_as (the category the concept uses)")
                }
                if ([string]::IsNullOrWhiteSpace([string](Get-Field $cr "should_be"))) {
                    $g8.Add("G-C8: misclassification '$cid' has no should_be (the category it belongs under)")
                }
            }
            "scope_collapse" {
                $rawScopes = Get-Field $cr "collapsed_scopes"
                $scopes = @()
                if ($null -ne $rawScopes) { $scopes = @($rawScopes | Where-Object { -not [string]::IsNullOrWhiteSpace([string]$_) }) }
                if ($scopes.Count -lt 2) {
                    $g8.Add("G-C8: scope_collapse '$cid' names $($scopes.Count) collapsed scope(s); at least two are required")
                }
            }
        }
        if ($permittedConsequence -contains $cons -and ($consequenceForType[$ctype] -notcontains $cons)) {
            $g8.Add("G-C8: critique '$cid' pairs type '$ctype' with consequence '$cons'; permitted for that type: $($consequenceForType[$ctype] -join ', ')")
        }
    }

    # G-C9: consequences realised by stage 03 Phase C.
    $realisedRaw = Get-Field $cr "realised_by"
    $realised = @()
    if ($null -ne $realisedRaw) { $realised = @($realisedRaw | Where-Object { -not [string]::IsNullOrWhiteSpace([string]$_) } | ForEach-Object { [string]$_ }) }
    if ($cons -in @("new_concept", "split", "absorb")) {
        if ($realised.Count -eq 0) {
            $g9.Add("G-C9: critique '$cid' has consequence '$cons' and no realised_by (recorded, never realised)")
        } else {
            foreach ($rid in $realised) {
                if (-not $conceptById.ContainsKey($rid)) {
                    $g9.Add("G-C9: critique '$cid' names realised_by '$rid', which is not in concepts")
                }
            }
            switch ($cons) {
                "new_concept" {
                    if ($realised.Count -ne 1) { $g9.Add("G-C9: new_concept '$cid' names $($realised.Count) concepts; exactly one is required") }
                    if ($realised -contains $target) { $g9.Add("G-C9: new_concept '$cid' names its own target as the realised leaf") }
                }
                "absorb" {
                    if ($realised.Count -ne 1) { $g9.Add("G-C9: absorb '$cid' names $($realised.Count) concepts; exactly one is required") }
                    if ($realised -contains $target) { $g9.Add("G-C9: absorb '$cid' names its own target as the absorbing concept") }
                }
                "split" {
                    $form = [string](Get-Field $cr "split_form")
                    if ($form -notin @("two_concepts", "restatement")) {
                        $g9.Add("G-C9: split '$cid' has split_form '$form', not two_concepts or restatement")
                    } elseif ($form -eq "two_concepts") {
                        if ($realised.Count -lt 2) { $g9.Add("G-C9: split '$cid' is two_concepts but realised_by names $($realised.Count) concept(s); the target and at least one new concept are required") }
                        if (-not ($realised -contains $target)) { $g9.Add("G-C9: split '$cid' is two_concepts but its realised_by does not include the narrowed target '$target'") }
                    } else {
                        if ($realised.Count -ne 1 -or $realised[0] -ne $target) { $g9.Add("G-C9: split '$cid' is restatement, so realised_by must name the target '$target' alone") }
                    }
                }
            }
        }
    } elseif ($cons -in @("no_change", "dissent")) {
        if ($realised.Count -gt 0) {
            $g9.Add("G-C9: critique '$cid' has consequence '$cons' but names realised_by; a null or dissent realises nothing")
        }
    }
}

# G-C9 also needs the split_form to be present where required; that is covered above per critique.

# G-C10: no stale critique. A concept changed after its last critique must be critiqued again.
foreach ($id in ($conceptById.Keys | Sort-Object)) {
    $conc = $conceptById[$id]
    $lastChanged = Get-Field $conc "last_changed_pass"
    if ($null -eq $lastChanged -or [string]::IsNullOrWhiteSpace([string]$lastChanged)) { continue }
    $passNums = @($critiques | Where-Object { [string](Get-Field $_ "target_concept_id") -eq $id } | ForEach-Object { $p = Get-Field $_ "pass_number"; if ($null -ne $p -and -not [string]::IsNullOrWhiteSpace([string]$p)) { [int]$p } })
    if ($passNums.Count -eq 0) { continue }   # no critique at all is G-C1's finding, not a stale one
    $latest = ($passNums | Measure-Object -Maximum).Maximum
    if ([int]$lastChanged -gt $latest) {
        $g10.Add("G-C10: concept '$id' changed in pass $lastChanged but its latest critique is pass $latest (stale critique)")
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
    "G-C1" = $g1; "G-C2" = $g2; "G-C3" = $g3; "G-C4" = $g4
    "G-C5" = $g5; "G-C6" = $g6; "G-C7" = $g7; "G-C8" = $g8
    "G-C9" = $g9; "G-C10" = $g10
}
$failures = New-Object System.Collections.Generic.List[string]
foreach ($k in $gates.Keys) { $failures.AddRange([string[]]$gates[$k]) }

$states = @($gates.Keys | ForEach-Object { $_ + " " + $(if ($gates[$_].Count -eq 0) { "pass" } else { "FAIL" }) })
Write-Output ($states -join "  ")
$nullCount = @($critiques | Where-Object { [string](Get-Field $_ "consequence") -eq "no_change" }).Count
Write-Output ("Critiques: " + $critiques.Count + " over " + $conceptById.Count + " concept(s); reasoned nulls: " + $nullCount)
foreach ($f in $failures) { Write-Output ("  - " + $f) }

# Review flag (not a gate): a pass in which nothing survived is a pattern worth seeing.
if ($critiques.Count -gt 0 -and $nullCount -eq 0) {
    Write-Output ("REVIEW: no concept survived a critique this pass (0 of " + $critiques.Count + " no_change). Not a gate failure; a critic that never lets a concept stand is not discriminating.")
}

if ($failures.Count -eq 0) { exit 0 } else { exit 1 }
