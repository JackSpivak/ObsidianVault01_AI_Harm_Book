<#
.SYNOPSIS
    Gates G-P1 (proposal validity) and G-P2 (tag/coverage accounting) for v5.

.DESCRIPTION
    Checks concept_proposals / proposal_batches:
      G-P1  each proposal has minimum fields, resolvable quote_record, permitted
            trace_attests, source_member_id in roster, source_text present;
            grouping proposals require boundary_statement and containment_axis;
            leaf proposals require mechanism/target/dimension and trace_attests=instance;
            rejection_summary counts match in-place rejections.
      G-P2  every leaf proposal has a resolving proposed_broader_id or explicit
            untagged_reason; every grouping proposal is used by an admitted concept
            or has a rejection/admission reason/status.

    Mechanical only. Does not judge semantic quality.
    Exit 0 = pass, 1 = fail, 2 = unreadable ledger.

.PARAMETER LedgerPath
    Path to <run_id>.ledger.json.
#>
[CmdletBinding()]
param([Parameter(Mandatory=$true, Position=0)][string]$LedgerPath)
$ErrorActionPreference = "Stop"
try { $ledger = Get-Content -LiteralPath $LedgerPath -Raw | ConvertFrom-Json } catch { Write-Output ("G-P1/G-P2 - cannot read ledger: " + $_.Exception.Message); exit 2 }
function Get-Array($obj,[string]$name){ if($obj.PSObject.Properties.Name -contains $name -and $null -ne $obj.$name){ return ,@($obj.$name) } return ,@() }
function Has($obj,[string]$name){ return ($obj.PSObject.Properties.Name -contains $name) }
function NonEmpty($v){ return -not [string]::IsNullOrWhiteSpace([string]$v) }
$failures = New-Object System.Collections.Generic.List[string]
$proposals = Get-Array $ledger 'concept_proposals'
$batches = Get-Array $ledger 'proposal_batches'
$roster = Get-Array $ledger 'roster'
$concepts = Get-Array $ledger 'concepts'
$admission = Get-Array $ledger 'admission'

$rosterIds = @{}; foreach($m in $roster){ $id=[string]$m.id; if(NonEmpty $id){ $rosterIds[$id]=$true } }
$byProposal = @{}
foreach($p in $proposals){
  $id=[string]$p.proposal_id
  if(-not (NonEmpty $id)){ $failures.Add('G-P1: proposal missing proposal_id'); continue }
  if($byProposal.ContainsKey($id)){ $failures.Add("G-P1: duplicate proposal_id '$id'") } else { $byProposal[$id]=$p }
  foreach($req in @('prefLabel','gloss','source_member_id','source_text','trace_attests','status','proposal_round')){
    if(-not (Has $p $req) -or -not (NonEmpty $p.$req)){ $failures.Add("G-P1: '$id' missing required field '$req'") }
  }
  $ta=[string]$p.trace_attests
  if(NonEmpty $ta -and @('grouping','instance') -notcontains $ta){ $failures.Add("G-P1: '$id' has invalid trace_attests '$ta'") }
  $sm=[string]$p.source_member_id
  if(NonEmpty $sm -and -not $rosterIds.ContainsKey($sm)){ $failures.Add("G-P1: '$id' source_member_id '$sm' not in roster") }
  # quote_record
  if(-not (Has $p 'quote_record') -or $null -eq $p.quote_record){ $failures.Add("G-P1: '$id' missing quote_record") }
  else {
    $qr=$p.quote_record
    foreach($qf in @('member_id','words','source')){ if(-not (Has $qr $qf) -or -not (NonEmpty $qr.$qf)){ $failures.Add("G-P1: '$id' quote_record missing '$qf'") } }
    if((Has $qr 'member_id') -and (Has $p 'source_member_id') -and (NonEmpty $qr.member_id) -and (NonEmpty $p.source_member_id) -and ([string]$qr.member_id -ne [string]$p.source_member_id)){
      $failures.Add("G-P1: '$id' quote_record.member_id does not match source_member_id")
    }
  }
  $round=[string]$p.proposal_round
  if($round -eq 'grouping'){
    if(-not (NonEmpty $p.boundary_statement)){ $failures.Add("G-P1: grouping '$id' missing boundary_statement") }
    $axis=[string]$p.containment_axis
    if(-not (NonEmpty $axis)){ $failures.Add("G-P1: grouping '$id' missing containment_axis") }
    elseif(@('mechanism','locus','remedy','axis_unstated') -notcontains $axis){ $failures.Add("G-P1: grouping '$id' invalid containment_axis '$axis'") }
    if($ta -and $ta -ne 'grouping'){ $failures.Add("G-P1: grouping '$id' must have trace_attests=grouping") }
  }
  if($round -eq 'leaf'){
    if($ta -and $ta -ne 'instance'){ $failures.Add("G-P1: leaf '$id' must have trace_attests=instance") }
    foreach($rf in @('harm_category_mechanism','harm_category_target_of_impact','harm_category_dimension_of_impact')){
      if(-not (Has $p $rf) -or -not (NonEmpty $p.$rf)){ $failures.Add("G-P1: leaf '$id' missing required field '$rf'") }
    }
  }
  $status=[string]$p.status
  if(NonEmpty $status -and @('proposed','rejected_in_place','admitted','merged','rejected') -notcontains $status){ $failures.Add("G-P1: '$id' invalid status '$status'") }
  if($status -eq 'rejected_in_place' -and -not (NonEmpty $p.rejection_reason)){ $failures.Add("G-P1: '$id' rejected_in_place without rejection_reason") }
}

# batch references
$batchIds = @{}
foreach($b in $batches){
  $bid=[string]$b.batch_id
  if(-not (NonEmpty $bid)){ $failures.Add('G-P1: proposal batch missing batch_id'); continue }
  if($batchIds.ContainsKey($bid)){ $failures.Add("G-P1: duplicate batch_id '$bid'") } else { $batchIds[$bid]=$true }
  foreach($proposalId in (Get-Array $b 'proposal_ids')){ if(-not $byProposal.ContainsKey([string]$proposalId)){ $failures.Add("G-P1: batch '$bid' references unknown proposal_id '$proposalId'") } }
}

# G-P2
$admittedConceptProposalIds = @{}
foreach($c in $concepts){ $apid=[string]$c.admitted_from_proposal_id; if(NonEmpty $apid){ $admittedConceptProposalIds[$apid]=$true } }
$admissionByProposal = @{}
foreach($a in $admission){ $proposalId=[string]$a.proposal_id; if(NonEmpty $proposalId){ $admissionByProposal[$proposalId]=$a } }

foreach($id in ($byProposal.Keys | Sort-Object)){
  $p=$byProposal[$id]; $round=[string]$p.proposal_round; $status=[string]$p.status
  if($round -eq 'leaf'){
    $tags = @(Get-Array $p 'proposed_broader_ids' | ForEach-Object {[string]$_} | Where-Object {NonEmpty $_})
    $hasTag = $false
    foreach($t in $tags){ if($byProposal.ContainsKey($t)){ $hasTag=$true } else { $failures.Add("G-P2: leaf '$id' tags unknown grouping proposal '$t'") } }
    $hasUntag = (Has $p 'untagged_reason') -and (NonEmpty $p.untagged_reason)
    if(-not $hasTag -and -not $hasUntag){ $failures.Add("G-P2: leaf '$id' has no resolving tag and no untagged_reason") }
  }
  if($round -eq 'grouping'){
    $used = $false
    foreach($other in $proposals){ foreach($t in (Get-Array $other 'proposed_broader_ids')){ if([string]$t -eq $id){ $used=$true } } }
    $accounted = $used -or $admittedConceptProposalIds.ContainsKey($id) -or $admissionByProposal.ContainsKey($id) -or $status -in @('rejected_in_place','rejected','merged','admitted')
    if(-not $accounted -and -not (NonEmpty $p.rejection_reason)){ $failures.Add("G-P2: grouping '$id' is unused and has no admission/rejection accounting") }
  }
}

# rejection summary check (lightweight)
$rejectedInPlace = @($proposals | Where-Object { [string]$_.status -eq 'rejected_in_place' }).Count
if(Has $ledger 'rejection_summary' -and $null -ne $ledger.rejection_summary){
  $rs=$ledger.rejection_summary
  if((Has $rs 'total_rejected_in_place') -and ([int]$rs.total_rejected_in_place -ne $rejectedInPlace)){
    $failures.Add("G-P1: rejection_summary.total_rejected_in_place=$($rs.total_rejected_in_place) but actual rejected_in_place count is $rejectedInPlace")
  }
}

$p1 = @($failures | Where-Object { $_ -like 'G-P1:*' }).Count
$p2 = @($failures | Where-Object { $_ -like 'G-P2:*' }).Count
if($failures.Count -eq 0){
  Write-Output ("G-P1/G-P2 - pass: " + $proposals.Count + " proposal(s), " + $batches.Count + " batch(es), " + $rejectedInPlace + " in-place rejection(s)")
  Write-Output "GATE-STATUS G-P1=pass G-P2=pass"
  exit 0
} else {
  Write-Output ("G-P1/G-P2 - FAIL: " + $failures.Count + " problem(s)")
  foreach($f in $failures){ Write-Output ("  - " + $f) }
  Write-Output ("GATE-STATUS G-P1=$(if($p1 -eq 0){'pass'}else{'FAIL'}) G-P2=$(if($p2 -eq 0){'pass'}else{'FAIL'})")
  exit 1
}
