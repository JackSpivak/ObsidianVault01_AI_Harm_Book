<#
.SYNOPSIS
    v5 mechanical checks for 02b deliberation outputs (batch anchoring, trace readings, admission recommendations).
.DESCRIPTION
    Complements check-deliberation.ps1 (turn engagement G-D9/10/11/12). This script checks v5 02b output shape:
      - turns carry batch_id + target_proposal_ids + grounded_in_proposal_ids; ids resolve.
      - admission_recommendations have required fields; turn/proposal refs resolve.
      - trace_readings have required fields; proposal/turn refs resolve.
    Exit 0 = pass, 1 = fail, 2 = unreadable ledger.
.PARAMETER LedgerPath
    Path to <run_id>.ledger.json.
#>
[CmdletBinding()]
param([Parameter(Mandatory=$true, Position=0)][string]$LedgerPath)
$ErrorActionPreference='Stop'
try { $ledger = Get-Content -LiteralPath $LedgerPath -Raw | ConvertFrom-Json } catch { Write-Output ("02b outputs - cannot read ledger: " + $_.Exception.Message); exit 2 }
function Get-Array($obj,[string]$name){ if($obj.PSObject.Properties.Name -contains $name -and $null -ne $obj.$name){ return @($obj.$name) } return @() }
function Has($obj,[string]$name){ return ($obj.PSObject.Properties.Name -contains $name) }
function NonEmpty($v){ return -not [string]::IsNullOrWhiteSpace([string]$v) }
$failures = New-Object System.Collections.Generic.List[string]
$turns = Get-Array $ledger 'turns'
$batches = Get-Array $ledger 'proposal_batches'
$proposals = Get-Array $ledger 'concept_proposals'
$recs = Get-Array $ledger 'admission_recommendations'
$readings = Get-Array $ledger 'trace_readings'
$mode = [string]$ledger.deliberation_mode
if ($mode -eq 'none' -and $turns.Count -eq 0) { Write-Output "02b outputs - skipped: deliberation_mode is 'none' and no turns."; exit 0 }

$batchIds = @{}; foreach($b in $batches){ $id=[string]$b.batch_id; if(NonEmpty $id){ $batchIds[$id]=$true } }
$proposalIds = @{}; foreach($p in $proposals){ $id=[string]$p.proposal_id; if(NonEmpty $id){ $proposalIds[$id]=$true } }
$turnIds = @{}; foreach($t in $turns){ $id=[string]$t.turn_id; if(NonEmpty $id){ $turnIds[$id]=$true } }

# Turns: batch anchoring / proposal refs
foreach($t in $turns){
  $tid=[string]$t.turn_id
  $bid=''; if(Has $t 'batch_id'){ $bid=[string]$t.batch_id }
  if(-not (NonEmpty $bid)){ $failures.Add("turn '$tid' missing batch_id") }
  elseif($batchIds.Count -gt 0 -and -not $batchIds.ContainsKey($bid)){ $failures.Add("turn '$tid' references unknown batch_id '$bid'") }
  $targets = @(Get-Array $t 'target_proposal_ids' | ForEach-Object {[string]$_} | Where-Object {NonEmpty $_})
  $grounded = @(Get-Array $t 'grounded_in_proposal_ids' | ForEach-Object {[string]$_} | Where-Object {NonEmpty $_})
  if($targets.Count -eq 0){ $failures.Add("turn '$tid' missing target_proposal_ids") }
  foreach($propId in $targets){ if($proposalIds.Count -gt 0 -and -not $proposalIds.ContainsKey($propId)){ $failures.Add("turn '$tid' target_proposal_id '$propId' not in concept_proposals") } }
  if(-not (Has $t 'grounded_in_proposal_ids')){ $failures.Add("turn '$tid' missing grounded_in_proposal_ids field") }
  foreach($propId in $grounded){ if($proposalIds.Count -gt 0 -and -not $proposalIds.ContainsKey($propId)){ $failures.Add("turn '$tid' grounded_in_proposal_id '$propId' not in concept_proposals") } }
}

# Admission recommendations
$allowedRec = @('contain','exclude','retag','merge_groupings','split_grouping','new_concept','contest_trace','no_change')
foreach($r in $recs){
  $rid=[string]$r.recommendation_id
  foreach($req in @('recommendation_id','turn_id','speaker_member_id','recommendation_type','rationale')){
    if(-not (Has $r $req) -or -not (NonEmpty ([string]$r.$req))){ $failures.Add("recommendation '$rid' missing required field '$req'") }
  }
  $rt=[string]$r.recommendation_type
  if((NonEmpty $rt) -and ($rt -notin $allowedRec)){ $failures.Add("recommendation '$rid' has invalid recommendation_type '$rt'") }
  $rtid=[string]$r.turn_id
  if((NonEmpty $rtid) -and $turnIds.Count -gt 0 -and -not $turnIds.ContainsKey($rtid)){ $failures.Add("recommendation '$rid' references unknown turn_id '$rtid'") }
  foreach($propId in (Get-Array $r 'target_proposal_ids')){ $s=[string]$propId; if((NonEmpty $s) -and $proposalIds.Count -gt 0 -and -not $proposalIds.ContainsKey($s)){ $failures.Add("recommendation '$rid' references unknown target proposal '$s'") } }
}

# Trace readings
$allowedVerdict = @('attested','not_attested','ambiguous')
foreach($r in $readings){
  $rid=[string]$r.reading_id
  foreach($req in @('reading_id','proposal_id','reading_member_id','verdict')){
    if(-not (Has $r $req) -or -not (NonEmpty ([string]$r.$req))){ $failures.Add("trace_reading '$rid' missing required field '$req'") }
  }
  $v=[string]$r.verdict
  if((NonEmpty $v) -and ($v -notin $allowedVerdict)){ $failures.Add("trace_reading '$rid' has invalid verdict '$v'") }
  $propId=[string]$r.proposal_id
  if((NonEmpty $propId) -and $proposalIds.Count -gt 0 -and -not $proposalIds.ContainsKey($propId)){ $failures.Add("trace_reading '$rid' references unknown proposal_id '$propId'") }
  $rtid=[string]$r.turn_id
  if((NonEmpty $rtid) -and $turnIds.Count -gt 0 -and -not $turnIds.ContainsKey($rtid)){ $failures.Add("trace_reading '$rid' references unknown turn_id '$rtid'") }
}

if($failures.Count -eq 0){
  Write-Output ("02b outputs - pass: " + $turns.Count + " turn(s), " + $recs.Count + " recommendation(s), " + $readings.Count + " trace reading(s)")
  exit 0
} else {
  Write-Output ("02b outputs - FAIL: " + $failures.Count + " problem(s)")
  foreach($f in $failures){ Write-Output ("  - " + $f) }
  exit 1
}
