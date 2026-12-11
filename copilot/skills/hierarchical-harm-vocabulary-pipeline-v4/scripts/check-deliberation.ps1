<#
.SYNOPSIS
    Gates G-D9, G-D10 and G-D11 for 02b-deliberator (Decision 4).

.DESCRIPTION
    Reads a pipeline ledger and checks the engagement rules only:
      G-D9   round 1 contains exactly one turn per seated member; no member twice, none absent.
      G-D10  no claim is offered as turn_kind 'reoffer' more than twice after its own round.
             A 'follow_up' is not counted against the bound but must name prompted_by_turn_id.
      G-D11  every turn that counts as engagement has substantive = true. A 'response',
             'reoffer' or 'follow_up' that is not substantive does not count and must not be
             tallied as engagement.

    It does not judge whether a turn is good. It checks structure and the stated flags.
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
    Write-Output ("G-D9/10/11 - cannot read ledger: " + $_.Exception.Message)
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

$failures = New-Object System.Collections.Generic.List[string]
$d9Failures = New-Object System.Collections.Generic.List[string]
$d10Failures = New-Object System.Collections.Generic.List[string]
$d11Failures = New-Object System.Collections.Generic.List[string]

$rosterObjects = Get-Array $ledger "roster"
$roster = @($rosterObjects | ForEach-Object { [string]$_.id })
$turns = Get-Array $ledger "turns"
$mode = [string](Get-Field $ledger "deliberation_mode")

# A 'none' run does no deliberation, so there is nothing to score.
if ($mode -eq "none") {
    Write-Output "G-D9/10/11 - skipped: deliberation_mode is 'none' (no deliberation to score)."
    exit 0
}

# ---- G-D9: initial round is exactly the roster, once each.
$round1 = @($turns | Where-Object { [int]$_.round -eq 1 })
$round1Speakers = @($round1 | ForEach-Object { [string]$_.speaker_member_id })
$seen = @{}
foreach ($s in $round1Speakers) {
    if ($seen.ContainsKey($s)) { $d9Failures.Add("G-D9: member '$s' speaks more than once in round 1") }
    $seen[$s] = $true
}
foreach ($m in $roster) {
    if (-not $seen.ContainsKey($m)) { $d9Failures.Add("G-D9: seated member '$m' is absent from round 1") }
}
foreach ($s in $round1Speakers) {
    if ($roster -notcontains $s) { $d9Failures.Add("G-D9: round 1 speaker '$s' is not a seated member") }
}

# ---- G-D10: reoffer bound. Build the round in which each claim was first made.
$claimRound = @{}
foreach ($t in $turns) {
    $tid = [string]$t.turn_id
    if (-not $claimRound.ContainsKey($tid)) { $claimRound[$tid] = [int]$t.round }
}
# Count reoffers per engaged claim.
$reofferCount = @{}
foreach ($t in $turns) {
    if ([string](Get-Field $t "turn_kind") -ne "reoffer") { continue }
    $claim = [string](Get-Field $t "engages_claim_turn_id")
    if ([string]::IsNullOrWhiteSpace($claim)) {
        $d10Failures.Add("G-D10: reoffer '$($t.turn_id)' names no engaged claim")
        continue
    }
    if (-not $claimRound.ContainsKey($claim)) {
        $d10Failures.Add("G-D10: reoffer '$($t.turn_id)' engages '$claim', which is not a turn in this run")
        continue
    }
    if ([int]$t.round -le $claimRound[$claim]) {
        $d10Failures.Add("G-D10: reoffer '$($t.turn_id)' is not in a round after its claim '$claim'")
    }
    if (-not $reofferCount.ContainsKey($claim)) { $reofferCount[$claim] = 0 }
    $reofferCount[$claim]++
}
foreach ($claim in $reofferCount.Keys) {
    if ($reofferCount[$claim] -gt 2) {
        $d10Failures.Add("G-D10: claim '$claim' is re-offered $($reofferCount[$claim]) times (bound is 2)")
    }
}
# A follow_up must name what prompted it.
foreach ($t in $turns) {
    if ([string](Get-Field $t "turn_kind") -eq "follow_up") {
        $p = [string](Get-Field $t "prompted_by_turn_id")
        if ([string]::IsNullOrWhiteSpace($p)) {
            $d10Failures.Add("G-D10: follow_up '$($t.turn_id)' has no prompted_by_turn_id")
        } elseif (-not $claimRound.ContainsKey($p)) {
            $d10Failures.Add("G-D10: follow_up '$($t.turn_id)' is prompted by '$p', which is not a turn in this run (dangling prompt)")
        }
    }
}

# ---- G-D12: natural dominance allowed, capped at 3 engagement turns per member per round (Decision 4, amendment 1a).
# Invented cap; tuned after a real run.
$d12Failures = New-Object System.Collections.Generic.List[string]
$engagementRoundLoad = @{}
foreach ($t in $turns) {
    $kind = [string](Get-Field $t "turn_kind")
    if (@("response", "reoffer", "follow_up") -notcontains $kind) { continue }
    $key = [string]$t.round + "|" + [string]$t.speaker_member_id
    if (-not $engagementRoundLoad.ContainsKey($key)) { $engagementRoundLoad[$key] = 0 }
    $engagementRoundLoad[$key]++
}
foreach ($key in $engagementRoundLoad.Keys) {
    if ($engagementRoundLoad[$key] -gt 3) {
        $parts = $key.Split("|")
        $d12Failures.Add("G-D12: member '$($parts[1])' carries $($engagementRoundLoad[$key]) engagement turns in round $($parts[0]) (cap is 3)")
    }
}

# ---- G-D11: substance is measured by word count on the 'response' field (Decision 4, amendment 2a).
# Floors are INVENTED, not grounded; tune after a real run.
#   initial engagement ('response', 'reoffer'): at least 50 words
#   responsive follow-up ('follow_up'):         at least 100 words
# 'opening' and 'spontaneous' are not engagement and carry no floor.
# The 'substantive' flag is NOT trusted: it is recorded but the word count decides.
$floorFor = @{ "response" = 50; "reoffer" = 50; "follow_up" = 100 }

function Get-WordCount([string]$text) {
    if ([string]::IsNullOrWhiteSpace($text)) { return 0 }
    return @($text -split '\s+' | Where-Object { $_ -ne '' }).Count
}

$engagementTurns = @($turns | Where-Object { $floorFor.ContainsKey([string](Get-Field $_ "turn_kind")) })
$substantiveTotal = 0
foreach ($t in $engagementTurns) {
    $kind = [string](Get-Field $t "turn_kind")
    $words = Get-WordCount ([string](Get-Field $t "response"))
    $floor = $floorFor[$kind]
    if ($words -ge $floor) {
        $substantiveTotal++
    }
    # Below the floor is NOT a failure. The turn is honest but does not count toward the quorum
    # (Decision 4: a bare acknowledgement does not count). Only a missing response fails G-D11.
    if ($words -eq 0) {
        $d11Failures.Add("G-D11: '$($t.turn_id)' ($kind) has no response text")
    }
}
$engagementTotal = $engagementTurns.Count

$failures.AddRange([string[]]$d9Failures)
$failures.AddRange([string[]]$d10Failures)
$failures.AddRange([string[]]$d11Failures)
$failures.AddRange([string[]]$d12Failures)

$r9 = if ($d9Failures.Count -eq 0) { "pass" } else { "FAIL" }
$r10 = if ($d10Failures.Count -eq 0) { "pass" } else { "FAIL" }
$r11 = if ($d11Failures.Count -eq 0) { "pass" } else { "FAIL" }

$r12 = if ($d12Failures.Count -eq 0) { "pass" } else { "FAIL" }
Write-Output ("G-D9 " + $r9 + "  G-D10 " + $r10 + "  G-D11 " + $r11 + "  G-D12 " + $r12)
Write-Output ("Engagement turns: " + $engagementTotal + ", substantive: " + $substantiveTotal + " (non-substantive engagement does not count toward the quorum)")
foreach ($f in $failures) { Write-Output ("  - " + $f) }

if ($failures.Count -eq 0) { exit 0 } else { exit 1 }
