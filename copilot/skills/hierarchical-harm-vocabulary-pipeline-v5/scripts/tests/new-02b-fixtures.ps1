<#
.SYNOPSIS
    Generates the 02b engagement-gate test ledgers (G-D9, G-D10, G-D11, G-D12) from a committed base (v5-shaped).

.PURPOSE
    The engagement rules (Decision 4) are only as good as the checker that scores them. v5 keeps the same turn-engagement gates; base fixture carries minimal proposal/batch context.
    Each case here breaks exactly one rule, so a failure points at the one gate it targets.

.RATIONALE
    - One clean base (fixtures/base-02b.ledger.json) is small, reviewable and reproducible.
    - Each case mutates one property. A case that trips a second gate is a fixture defect,
      and the regression test will show it.
    - Generated files go to a scratch directory, not the repository.

.INPUT
    fixtures/base-02b.ledger.json

.OUTPUT
    One <case>.ledger.json per case plus manifest.json in -OutDir.

.PARAMETER OutDir
    Default: $env:TEMP\02b-fixtures.
#>

[CmdletBinding()]
param(
    [string]$OutDir = (Join-Path $env:TEMP "02b-fixtures")
)

$ErrorActionPreference = "Stop"
$basePath = Join-Path $PSScriptRoot "fixtures\base-02b.ledger.json"
if (-not (Test-Path -LiteralPath $basePath)) { throw "Base fixture missing: $basePath" }
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

function Copy-Base { return (Get-Content -LiteralPath $basePath -Raw | ConvertFrom-Json) }

function Set-Field($obj, [string]$name, $value) {
    $obj | Add-Member -NotePropertyName $name -NotePropertyValue $value -Force
}

function Get-Turn($l, [string]$id) { return @($l.turns | Where-Object { $_.turn_id -eq $id })[0] }

# Each case: name, expected exit code, gate(s) it must trip, and the mutation.
$Cases = @(
    @{ name = "00-clean"; want = 0; trips = @();
       build = { param($l) } },

    @{ name = "10-d9-member-absent"; want = 1; trips = @("G-D9");
       # R-04 is seated but never speaks in round 1.
       build = { param($l) $l.turns = @($l.turns | Where-Object { $_.speaker_member_id -ne "R-04" }) } },

    @{ name = "11-d9-member-twice"; want = 1; trips = @("G-D9");
       # R-02 speaks twice in round 1; R-04 is still silent.
       build = { param($l) (Get-Turn $l "T-R1-04").speaker_member_id = "R-02" } },

    @{ name = "20-d10-third-reoffer"; want = 1; trips = @("G-D10");
       # T-R1-01 is re-offered three times: rounds 2, 3 and 4. Bound is two.
       # Added reoffers carry a response that clears the 50-word floor, so only G-D10 trips.
       build = { param($l)
           $resp = "A substantive reply that names a specific step of the claim: the move from a single act to a settled disposition is asserted rather than shown, and the argument should state the condition under which repetition forms a hexis, because without that condition the claim cannot be tested against an ordinary case of habit that never settles into character."
           $extra = @(
             [pscustomobject]@{ turn_id = "T-R3-01"; round = 3; turn_kind = "reoffer"; speaker_member_id = "R-03"; substantive = $true; engages_claim_turn_id = "T-R1-01"; prompted_by_turn_id = $null; batch_id = "BATCH-01"; target_proposal_ids = @("PROP-G-01"); grounded_in_proposal_ids = @("PROP-G-01"); response = $resp },
             [pscustomobject]@{ turn_id = "T-R4-01"; round = 4; turn_kind = "reoffer"; speaker_member_id = "R-04"; substantive = $true; engages_claim_turn_id = "T-R1-01"; prompted_by_turn_id = $null; batch_id = "BATCH-01"; target_proposal_ids = @("PROP-G-01"); grounded_in_proposal_ids = @("PROP-G-01"); response = $resp })
           $l.turns = @($l.turns) + $extra } },

    @{ name = "21-d10-follow-up-unnamed"; want = 1; trips = @("G-D10");
       # A follow_up with no prompting engagement. Its response clears the 100-word follow-up floor,
       # so only the missing prompt trips G-D10.
       build = { param($l)
           $resp = "A responsive follow-up that carries the exchange forward rather than restating the original claim. The earlier reply identified the step where repetition becomes character as the open point, and this turn takes that step up directly: it proposes that a habit becomes a hexis only when the agent would act against the habit under pressure, and that this counterfactual is what separates a stable disposition from a repeated behaviour. That is a testable condition, and it is stated so that a later turn can engage it or reject it on its own terms rather than on the strength of the earlier assertion."
           $l.turns = @($l.turns) + [pscustomobject]@{ turn_id = "T-R2-02"; round = 2; turn_kind = "follow_up"; speaker_member_id = "R-03"; substantive = $true; engages_claim_turn_id = "T-R1-01"; prompted_by_turn_id = $null; batch_id = "BATCH-01"; target_proposal_ids = @("PROP-G-01"); grounded_in_proposal_ids = @("PROP-G-01"); response = $resp } } },

    @{ name = "30-d11-empty-response"; want = 1; trips = @("G-D11");
       # An engagement turn with no response text at all. That is a missing response, which fails.
       build = { param($l) (Get-Turn $l "T-R2-01").response = "" } },

    @{ name = "22-d12-dominance-over-cap"; want = 1; trips = @("G-D12");
       # The base has one round-2 engagement by R-02. Three added turns by R-02 make four in
       # round 2, one over the cap of three. Each clears the 50-word floor and names a claim,
       # so only the dominance cap trips.
       build = { param($l)
           $resp = "A substantive reply that names a specific step of the claim: the argument moves from an observed case to a general condition without showing that the observed case is representative, and the scope of the general condition is left open, so the claim cannot yet be tested against a contrary case that the condition would have to explain. The responsive point is that a single observed case cannot establish the condition for every case in its category, and the argument should either state the class of cases it covers or accept that the condition is local. Until the scope is stated, a contrary case that the condition would have to explain remains open, and the claim is only as general as its least general example."
           # Every added turn engages the one claim that exists in the base (T-R1-01), as a
           # follow-up prompted by the base's own engagement, so G-D10 does not trip.
           $extra = @(
             [pscustomobject]@{ turn_id = "T-R2-03"; round = 2; turn_kind = "follow_up"; speaker_member_id = "R-02"; substantive = $true; engages_claim_turn_id = "T-R1-01"; prompted_by_turn_id = "T-R2-01"; batch_id = "BATCH-01"; target_proposal_ids = @("PROP-G-01"); grounded_in_proposal_ids = @("PROP-G-01"); response = $resp },
             [pscustomobject]@{ turn_id = "T-R2-04"; round = 2; turn_kind = "follow_up"; speaker_member_id = "R-02"; substantive = $true; engages_claim_turn_id = "T-R1-01"; prompted_by_turn_id = "T-R2-01"; batch_id = "BATCH-01"; target_proposal_ids = @("PROP-G-01"); grounded_in_proposal_ids = @("PROP-G-01"); response = $resp },
             [pscustomobject]@{ turn_id = "T-R2-05"; round = 2; turn_kind = "follow_up"; speaker_member_id = "R-02"; substantive = $true; engages_claim_turn_id = "T-R1-01"; prompted_by_turn_id = "T-R2-01"; batch_id = "BATCH-01"; target_proposal_ids = @("PROP-G-01"); grounded_in_proposal_ids = @("PROP-G-01"); response = $resp })
           $l.turns = @($l.turns) + $extra } },

    @{ name = "24-d10-dangling-prompt"; want = 1; trips = @("G-D10");
       # A follow_up names a prompting turn (T-R9-99) that does not exist in the run. The prompt
       # is present but dangling, which G-D10 must reject. The response clears the 100-word floor,
       # so only the dangling prompt trips.
       build = { param($l)
           $resp = "A responsive follow-up that carries the exchange forward rather than restating the original claim. It takes up the step the earlier reply named and proposes the test that would establish or refute the condition, stated so that a later turn can engage it on its own terms. The test is to find a case within the category that the condition fails to explain. If the condition explains every such case, the scope it claims is the scope it has. If one case resists it, the claim must narrow its scope or name the further condition it depends on, and that is a concrete point of disagreement. The reply is written so that its premise is visible, which is what makes a follow-up responsive rather than merely additional, and the dependence on an unnamed prior turn is what this case is built to expose."
           $l.turns = @($l.turns) + [pscustomobject]@{ turn_id = "T-R2-02"; round = 2; turn_kind = "follow_up"; speaker_member_id = "R-03"; substantive = $true; engages_claim_turn_id = "T-R1-01"; prompted_by_turn_id = "T-R9-99"; batch_id = "BATCH-01"; target_proposal_ids = @("PROP-G-01"); grounded_in_proposal_ids = @("PROP-G-01"); response = $resp } } },

    @{ name = "23-reassignment-repeats-to-cap"; want = 0; trips = @();
       # Models the live cap rule (Decision 4, amendment 1a) applied repeatedly: R-02 is selected
       # for five round-2 turns, including the base's own T-R2-01. The cap keeps three and
       # reassigns the rest, with reassigned_from set. The result must PASS G-D12.
       # A rule that reassigns only the first excess turn would leave R-02 at four and fail here.
       build = { param($l)
           $resp = "A substantive reply that names a specific step of the claim: the argument moves from an observed case to a general condition without showing that the observed case is representative, and the scope of the general condition is left open, so the claim cannot yet be tested against a contrary case that the condition would have to explain. The responsive point is that a single observed case cannot establish the condition for every case in its category, and the argument should either state the class of cases it covers or accept that the condition is local. Until the scope is stated, a contrary case that the condition would have to explain remains open, and the claim is only as general as its least general example."
           $load = @{ "R-02" = 1 }
           $members = @("R-03","R-04")
           $added = @()
           $n = 3
           foreach ($i in 1..4) {
               $id = "T-R2-" + $n.ToString("00"); $n++
               if (-not $load.ContainsKey("R-02")) { $load["R-02"] = 0 }
               if ($load["R-02"] -lt 3) {
                   $load["R-02"]++
                   $added += [pscustomobject]@{ turn_id=$id; round=2; turn_kind="follow_up"; speaker_member_id="R-02"; substantive=$true; engages_claim_turn_id="T-R1-01"; prompted_by_turn_id="T-R2-01"; batch_id="BATCH-01"; target_proposal_ids=@("PROP-G-01"); grounded_in_proposal_ids=@("PROP-G-01"); response=$resp; reassigned_from=$null }
               } else {
                   $to = @($members | Where-Object { -not $load.ContainsKey($_) -or $load[$_] -lt 3 })[0]
                   if (-not $load.ContainsKey($to)) { $load[$to] = 0 }
                   $load[$to]++
                   $added += [pscustomobject]@{ turn_id=$id; round=2; turn_kind="follow_up"; speaker_member_id=$to; substantive=$true; engages_claim_turn_id="T-R1-01"; prompted_by_turn_id="T-R2-01"; batch_id="BATCH-01"; target_proposal_ids=@("PROP-G-01"); grounded_in_proposal_ids=@("PROP-G-01"); response=$resp; reassigned_from="R-02" }
               }
           }
           $l.turns = @($l.turns) + $added } },

    @{ name = "31-short-engagement-honest"; want = 0; trips = @();
       # A reoffer of 12 words is below the 50-word floor. It is honest and does NOT fail the
       # gate; it simply does not count toward the quorum (Decision 4). The checker must not punish it.
       build = { param($l) (Get-Turn $l "T-R2-01").response = "I agree with this claim entirely as stated." } },

    @{ name = "32-flag-ignored-words-decide"; want = 0; trips = @();
       # The substantive flag says true but the response is 12 words. The word count decides,
       # so the turn is not counted. This must not fail, and must not be counted.
       build = { param($l) $t = Get-Turn $l "T-R2-01"; $t.response = "I agree with this claim entirely as stated."; $t.substantive = $true } }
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
