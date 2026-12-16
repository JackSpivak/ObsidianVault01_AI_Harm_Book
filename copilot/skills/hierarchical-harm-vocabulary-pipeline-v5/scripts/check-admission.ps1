<#
.SYNOPSIS
    Gates G-A1, G-A2, G-A3 for v5 admission (03 Phase 0).
.DESCRIPTION
    Mechanical admission checks. Exit 0 = pass, 1 = fail, 2 = unreadable ledger.
.PARAMETER LedgerPath
    Path to <run_id>.ledger.json.
#>
[CmdletBinding()]
param([Parameter(Mandatory=$true, Position=0)][string]$LedgerPath)
$ErrorActionPreference='Stop'
try { $ledger = Get-Content -LiteralPath $LedgerPath -Raw | ConvertFrom-Json } catch { Write-Output ("G-A1/G-A2/G-A3 - cannot read ledger: " + $_.Exception.Message); exit 2 }
function Get-Array($obj,[string]$name){ if($obj.PSObject.Properties.Name -contains $name -and $null -ne $obj.$name){ return ,@($obj.$name) } return ,@() }
function Has($obj,[string]$name){ return ($obj.PSObject.Properties.Name -contains $name) }
function NonEmpty($v){ return -not [string]::IsNullOrWhiteSpace([string]$v) }
$failures = New-Object System.Collections.Generic.List[string]
$proposals = Get-Array $ledger 'concept_proposals'
$batches = Get-Array $ledger 'proposal_batches'
$admission = Get-Array $ledger 'admission'
$readings = Get-Array $ledger 'trace_readings'
$recs = Get-Array $ledger 'admission_recommendations'

$byProposal = @{}; foreach($p in $proposals){ $id=[string]$p.proposal_id; if(NonEmpty $id){ $byProposal[$id]=$p } }
$readById = @{}; foreach($r in $readings){ $rid=[string]$r.reading_id; if(NonEmpty $rid){ $readById[$rid]=$r } }
$admByProposal = @{}
foreach($a in $admission){
  $proposalId=[string]$a.proposal_id
  if(-not (NonEmpty $proposalId)){ $failures.Add('G-A1: admission record missing proposal_id'); continue }
  if($admByProposal.ContainsKey($proposalId)){ $failures.Add("G-A1: proposal '$proposalId' has more than one admission record") } else { $admByProposal[$proposalId]=@($a) }
  $decision=[string]$a.decision
  if($decision -notin @('admitted','merged','rejected')){ $failures.Add("G-A1: proposal '$proposalId' has invalid admission decision '$decision'") }
  if($decision -eq 'rejected' -and -not (NonEmpty $a.rationale) -and -not (NonEmpty $a.reason)){ $failures.Add("G-A1: rejected proposal '$proposalId' missing rationale/reason") }
  if($decision -eq 'merged'){
    $merged = @(Get-Array $a 'merged_from_proposal_ids')
    if($merged.Count -eq 0 -and -not (NonEmpty $a.concept_id)){ $failures.Add("G-A1: merged proposal '$proposalId' missing merged_from_proposal_ids or retained concept_id") }
  }
}

# G-A1: every valid proposal in a presented batch has exactly one admission record
$presented = New-Object System.Collections.Generic.HashSet[string]
foreach($b in $batches){ foreach($bpid in (Get-Array $b 'proposal_ids')){ $s=[string]$bpid; if(NonEmpty $s){ [void]$presented.Add($s) } } }
foreach($proposalId in ($presented | Sort-Object)){
  if(-not $byProposal.ContainsKey($proposalId)){ $failures.Add("G-A1: presented batch references unknown proposal '$proposalId'"); continue }
  $p=$byProposal[$proposalId]
  $status=[string]$p.status
  if($status -eq 'rejected_in_place'){ continue }
  if(-not $admByProposal.ContainsKey($proposalId)){ $failures.Add("G-A1: valid presented proposal '$proposalId' has no admission record") }
}

# G-A1 / G-D6: every admission recommendation disposed, no deferred
foreach($r in $recs){
  $rid=[string]$r.recommendation_id
  $disp=[string]$r.disposition
  if(-not (NonEmpty $disp)){ $failures.Add("G-A1: admission_recommendation '$rid' has no disposition") }
  elseif($disp -eq 'deferred'){ $failures.Add("G-A1: admission_recommendation '$rid' uses forbidden disposition 'deferred'") }
}

# G-A3: axis_unstated grouping may not admit child edges
$axisUnstated = @{}
foreach($p in $proposals){ if([string]$p.proposal_round -eq 'grouping' -and [string]$p.containment_axis -eq 'axis_unstated'){ $axisUnstated[[string]$p.proposal_id]=$true } }
# also map admitted concept ids whose source proposal is axis_unstated
foreach($c in (Get-Array $ledger 'concepts')){
  $apid=[string]$c.admitted_from_proposal_id
  if((NonEmpty $apid) -and $axisUnstated.ContainsKey($apid)){ $axisUnstated[[string]$c.id]=$true }
}
# also map admission records: concept_id/proposal_id for axis_unstated grouping proposals
foreach($a in $admission){
  $ap=[string]$a.proposal_id
  if($axisUnstated.ContainsKey($ap)){
    $cid=[string]$a.concept_id
    if(NonEmpty $cid){ $axisUnstated[$cid]=$true }
  }
}

# G-A2/G-A3 edge decisions
foreach($a in $admission){
  $proposalId=[string]$a.proposal_id
  foreach($ed in (Get-Array $a 'edge_decisions')){
    $child=[string]$ed.child; $grouping=[string]$ed.grouping; $decision=[string]$ed.decision; $readingId=[string]$ed.reading_id
    if($decision -notin @('attested','rejected','redundant')){ $failures.Add("G-A2: edge decision for proposal '$proposalId' has invalid decision '$decision'") }
    if($decision -eq 'attested' -or $decision -eq 'redundant'){
      if($axisUnstated.ContainsKey($grouping)){ $failures.Add("G-A3: grouping '$grouping' is axis_unstated but has $decision child edge (proposal '$proposalId')") }
      if(-not (NonEmpty $readingId) -or -not $readById.ContainsKey($readingId)){ $failures.Add("G-A2: $decision edge for '$proposalId' (grouping '$grouping') missing/unknown reading_id") }
      else {
        $reading=$readById[$readingId]
        $verdict=[string]$reading.verdict
        if($verdict -ne 'attested'){ $failures.Add("G-A2: edge for '$proposalId' cites reading '$readingId' with verdict '$verdict' (expected attested)") }
        $reader=[string]$reading.reading_member_id
        $proposer=''; if($byProposal.ContainsKey($proposalId)){ $proposer=[string]$byProposal[$proposalId].source_member_id }
        if((NonEmpty $proposer) -and (NonEmpty $reader) -and ($reader -eq $proposer)){ $failures.Add("G-A2: edge for '$proposalId' cites reading '$readingId' by proposer '$reader' (must be another member)") }
        $rpid=[string]$reading.proposal_id
        if((NonEmpty $rpid) -and $rpid -ne $grouping -and $rpid -ne $proposalId){
          $groupingMatches=$false
          foreach($c in (Get-Array $ledger 'concepts')){ if([string]$c.id -eq $grouping -and [string]$c.admitted_from_proposal_id -eq $rpid){ $groupingMatches=$true } }
          if(-not $groupingMatches){
            $failures.Add("G-A2: reading '$readingId' references proposal '$rpid' but edge is for child '$proposalId' / grouping '$grouping'")
          }
        }
      }
    }
    if($decision -eq 'attested' -and -not (NonEmpty $readingId)){ $failures.Add("G-A2: attested edge for '$proposalId' missing reading_id") }
  }
}

$a1=@($failures | Where-Object { $_ -like 'G-A1:*' }).Count
$a2=@($failures | Where-Object { $_ -like 'G-A2:*' }).Count
$a3=@($failures | Where-Object { $_ -like 'G-A3:*' }).Count
if($failures.Count -eq 0){
  Write-Output ("G-A1/G-A2/G-A3 - pass: " + $admission.Count + " admission record(s), " + $recs.Count + " recommendation(s), " + $readings.Count + " reading(s)")
  Write-Output "GATE-STATUS G-A1=pass G-A2=pass G-A3=pass"
  exit 0
} else {
  Write-Output ("G-A1/G-A2/G-A3 - FAIL: " + $failures.Count + " problem(s)")
  foreach($f in $failures){ Write-Output ("  - " + $f) }
  Write-Output ("GATE-STATUS G-A1=$(if($a1 -eq 0){'pass'}else{'FAIL'}) G-A2=$(if($a2 -eq 0){'pass'}else{'FAIL'}) G-A3=$(if($a3 -eq 0){'pass'}else{'FAIL'})")
  exit 1
}