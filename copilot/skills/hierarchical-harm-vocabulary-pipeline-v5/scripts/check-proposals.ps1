<#
.SYNOPSIS
    Gates G-P1 (proposal validity) and G-P2 (tag/coverage accounting) for v5.
.DESCRIPTION
    Mechanical checks for concept_proposals / proposal_batches.
    Exit 0 = pass, 1 = fail, 2 = unreadable ledger.
.PARAMETER LedgerPath
    Path to <run_id>.ledger.json.
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory=$true, Position=0)][string]$LedgerPath,
  [string]$SourceDir = ''
)
$ErrorActionPreference = "Stop"
try { $ledger = Get-Content -LiteralPath $LedgerPath -Raw | ConvertFrom-Json } catch { Write-Output ("G-P1/G-P2 - cannot read ledger: " + $_.Exception.Message); exit 2 }
function Get-Array($obj,[string]$name){ if($obj.PSObject.Properties.Name -contains $name -and $null -ne $obj.$name){ return @($obj.$name) } return @() }
function Has($obj,[string]$name){ return ($obj.PSObject.Properties.Name -contains $name) }
function NonEmpty($v){ return -not [string]::IsNullOrWhiteSpace([string]$v) }
$failures = New-Object System.Collections.Generic.List[string]
$proposals = Get-Array $ledger 'concept_proposals'
$batches = Get-Array $ledger 'proposal_batches'
$roster = Get-Array $ledger 'roster'
$concepts = Get-Array $ledger 'concepts'
$admission = Get-Array $ledger 'admission'

$rosterIds = @{}; foreach($m in $roster){ $mid=[string]$m.id; if(NonEmpty $mid){ $rosterIds[$mid]=$true } }
$byProposal = @{}
foreach($p in $proposals){
  $id=[string]$p.proposal_id
  if(-not (NonEmpty $id)){ $failures.Add('G-P1: proposal missing proposal_id'); continue }
  if($byProposal.ContainsKey($id)){ $failures.Add("G-P1: duplicate proposal_id '$id'") } else { $byProposal[$id]=$p }
  foreach($req in @('prefLabel','gloss','source_member_id','source_text','trace_attests','status','proposal_round')){
    if(-not (Has $p $req) -or -not (NonEmpty $p.$req)){ $failures.Add("G-P1: '$id' missing required field '$req'") }
  }
  $ta=[string]$p.trace_attests
  if((NonEmpty $ta) -and ($ta -notin @('grouping','instance'))){ $failures.Add("G-P1: '$id' has invalid trace_attests '$ta'") }
  $sm=[string]$p.source_member_id
  if((NonEmpty $sm) -and (-not $rosterIds.ContainsKey($sm))){ $failures.Add("G-P1: '$id' source_member_id '$sm' not in roster") }
  if(-not (Has $p 'quote_record') -or $null -eq $p.quote_record){ $failures.Add("G-P1: '$id' missing quote_record") }
  else {
    $qr=$p.quote_record
    foreach($qf in @('member_id','words','source')){ if(-not (Has $qr $qf) -or -not (NonEmpty $qr.$qf)){ $failures.Add("G-P1: '$id' quote_record missing '$qf'") } }
    if((Has $qr 'member_id') -and (Has $p 'source_member_id') -and (NonEmpty $qr.member_id) -and (NonEmpty $p.source_member_id) -and ([string]$qr.member_id -ne [string]$p.source_member_id)){
      $failures.Add("G-P1: '$id' quote_record.member_id does not match source_member_id")
    }
    # Commentary-sourced quotes: must resolve to a foundational text in the member's boundary
    $mem = $roster | Where-Object { [string]$_.id -eq [string]$qr.member_id } | Select-Object -First 1
    $bnd = if($mem -and (Has $mem 'tradition_boundary')){ @($mem.tradition_boundary) } else { @() }
    $foundTitles = @($bnd | Where-Object { [string]$_.kind -eq 'foundational' } | ForEach-Object { [string]$_.title })
    if((Has $qr 'via_commentary') -and $null -ne $qr.via_commentary){
      $vc = $qr.via_commentary
      foreach($vf in @('commentary_title','passage','foundational_title','foundational_locator')){
        if(-not (Has $vc $vf) -or -not (NonEmpty $vc.$vf)){ $failures.Add("G-P1: '$id' via_commentary missing '$vf'") }
      }
      $commTitles = @($bnd | Where-Object { [string]$_.kind -eq 'commentary' } | ForEach-Object { [string]$_.title })
      if((Has $vc 'commentary_title') -and (NonEmpty $vc.commentary_title) -and ($vc.commentary_title -notin $commTitles)){ $failures.Add("G-P1: '$id' via_commentary.commentary_title not a commentary entry in member boundary") }
      if((Has $vc 'foundational_title') -and (NonEmpty $vc.foundational_title) -and ($vc.foundational_title -notin $foundTitles)){ $failures.Add("G-P1: '$id' via_commentary.foundational_title not a kind=foundational entry in member boundary") }
      $vkey = ([string]$vc.foundational_title -replace '\s*\(.*$','' -replace ',.*$','').Trim()
      if((Has $qr 'source') -and (NonEmpty $qr.source) -and (NonEmpty $vkey) -and (-not ([string]$qr.source).Contains($vkey))){ $failures.Add("G-P1: '$id' quote_record.source does not name the foundational text it resolves to") }
    } elseif((Has $qr 'source') -and (NonEmpty $qr.source)) {
      $srcOk = $false
      foreach($fe in @($bnd | Where-Object { [string]$_.kind -eq 'foundational' })){
        $names = @([string]$fe.title) + @(@($fe.aliases) | ForEach-Object { [string]$_ })
        foreach($nm in $names){
          $key = ([string]$nm -replace '\s*\(.*$','' -replace ',.*$','').Trim()
          if($key -and ([string]$qr.source).Contains($key)){ $srcOk = $true }
        }
      }
      if(-not $srcOk){ $failures.Add("G-P1: '$id' quote_record.source does not name a kind=foundational text in the member's boundary") }
    }
  }
  $round=[string]$p.proposal_round
  if($round -eq 'grouping'){
    if(-not (NonEmpty $p.boundary_statement)){ $failures.Add("G-P1: grouping '$id' missing boundary_statement") }
    $axis=[string]$p.containment_axis
    if(-not (NonEmpty $axis)){ $failures.Add("G-P1: grouping '$id' missing containment_axis") }
    elseif($axis -notin @('mechanism','locus','remedy','axis_unstated')){ $failures.Add("G-P1: grouping '$id' invalid containment_axis '$axis'") }
    if($ta -and $ta -ne 'grouping'){ $failures.Add("G-P1: grouping '$id' must have trace_attests=grouping") }
  }
  if($round -eq 'leaf'){
    if($ta -and $ta -ne 'instance'){ $failures.Add("G-P1: leaf '$id' must have trace_attests=instance") }
    foreach($rf in @('harm_category_mechanism','harm_category_target_of_impact','harm_category_dimension_of_impact')){
      if(-not (Has $p $rf) -or -not (NonEmpty $p.$rf)){ $failures.Add("G-P1: leaf '$id' missing required field '$rf'") }
    }
  }
  $status=[string]$p.status
  if((NonEmpty $status) -and ($status -notin @('proposed','rejected_in_place','admitted','merged','rejected'))){ $failures.Add("G-P1: '$id' invalid status '$status'") }
  if($status -eq 'rejected_in_place' -and -not (NonEmpty $p.rejection_reason)){ $failures.Add("G-P1: '$id' rejected_in_place without rejection_reason") }
}

$batchIds = @{}
foreach($b in $batches){
  $bid=[string]$b.batch_id
  if(-not (NonEmpty $bid)){ $failures.Add('G-P1: proposal batch missing batch_id'); continue }
  if($batchIds.ContainsKey($bid)){ $failures.Add("G-P1: duplicate batch_id '$bid'") } else { $batchIds[$bid]=$true }
  foreach($bpid in (Get-Array $b 'proposal_ids')){ if(-not $byProposal.ContainsKey([string]$bpid)){ $failures.Add("G-P1: batch '$bid' references unknown proposal_id '$bpid'") } }
}

# G-P2
$admittedConceptProposalIds = @{}
foreach($c in $concepts){ $apid=[string]$c.admitted_from_proposal_id; if(NonEmpty $apid){ $admittedConceptProposalIds[$apid]=$true } }
$admissionByProposal = @{}
foreach($a in $admission){ $ap=[string]$a.proposal_id; if(NonEmpty $ap){ $admissionByProposal[$ap]=$a } }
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
    $accounted = $used -or $admittedConceptProposalIds.ContainsKey($id) -or $admissionByProposal.ContainsKey($id) -or ($status -in @('rejected_in_place','rejected','merged','admitted'))
    if(-not $accounted -and -not (NonEmpty $p.rejection_reason)){ $failures.Add("G-P2: grouping '$id' is unused and has no admission/rejection accounting") }
  }
}

# Selection/mining accounting (optional, non-breaking)
$inventory = Get-Array $ledger 'raw_inventory'
$invIds = @{}; foreach($inv in $inventory){ $iid=[string]$inv.inventory_id; if(NonEmpty $iid){ $invIds[$iid]=$true } }
# organizing_capacity (SKILL 2b): required on hits scanned under scan_schema_version 'v5.1'. Legacy rows (no version) are exempt and reported, not failed.
$legacyInv = 0
foreach($inv in $inventory){
  $iid=[string]$inv.inventory_id
  if([string]$inv.scan_schema_version -eq 'v5.1'){
    $oc=[string]$inv.organizing_capacity
    if($oc -notin @('yes','no','unclear')){ $failures.Add("G-P2: inventory '$iid' (v5.1) missing or invalid organizing_capacity '$oc'") }
    $ax=[string]$inv.axis
    if($oc -eq 'yes' -and $ax -notin @('target','mechanism','bearer_scope','culpability','norm_source','process','other')){ $failures.Add("G-P2: inventory '$iid' organizing_capacity=yes requires a valid axis, got '$ax'") }
    $disp=[string]$inv.disposition
    if($oc -eq 'yes' -and $disp -eq 'candidate_leaf'){ $failures.Add("G-P2: inventory '$iid' organizing_capacity=yes cannot be candidate_leaf") }
    if($oc -eq 'no' -and $disp -eq 'candidate_grouping'){ $failures.Add("G-P2: inventory '$iid' organizing_capacity=no cannot be candidate_grouping") }
    # clause_function fields (SKILL 2b): required on v5.1 rows; capacity precondition enforced.
    foreach($pf in @('setback_present','value_present','remedy_marker')){ $pv=[string]$inv.$pf; if($pv -notin @('yes','no')){ $failures.Add("G-P2: inventory '$iid' (v5.1) missing or invalid $pf '$pv'") } }
    $pol=[string]$inv.clause_function
    if($pol -notin @('harm_occurring','harm_prevention_aim','no_harm_claim')){ $failures.Add("G-P2: inventory '$iid' (v5.1) missing or invalid clause_function '$pol'") }
    if([string]$inv.setback_present -eq 'yes' -and [string]$inv.remedy_marker -eq 'yes' -and -not (NonEmpty ([string]$inv.clause_chain))){ $failures.Add("G-P2: inventory '$iid' has setback+remedy so clause_function is judged, but clause_chain is empty") }
    $fr=[string]$inv.framing
    if($fr -notin @('harm_statement','remedy_goal','method','definition','unclear')){ $failures.Add("G-P2: inventory '$iid' (v5.1) missing or invalid framing '$fr'") }
    elseif($fr -eq 'unclear'){
      $exEmpty = -not (NonEmpty ([string]$inv.excerpt_or_passage_pointer))
      $isBridge = ([string]$inv.disposition -eq 'needs_bridge')
      if($exEmpty -and $isBridge){ $failures.Add("G-P2-REVIEW: inventory '$iid' (v5.1) framing unclear but empty-excerpt needs_bridge (no verifiable text); not organizing-eligible; review/excerpt-recovery needed") }
      else { $failures.Add("G-P2: inventory '$iid' (v5.1) framing is unclear (needs context or ruling); not eligible as organizing_capacity") }
    }
    if($oc -eq 'yes' -and ([string]$inv.value_present -ne 'yes' -or $pol -ne 'harm_occurring' -or $fr -ne 'harm_statement')){ $failures.Add("G-P2: inventory '$iid' organizing_capacity=yes requires value_present=yes, clause_function=harm_occurring, framing=harm_statement (got '$($inv.value_present)', '$pol', '$fr')") }
  } else { $legacyInv++ }
}
$selections = Get-Array $ledger 'proposal_selection'
foreach($s in $selections){
  $sm=[string]$s.member_id; $round=[string]$s.round; $pass=[string]$s.pass
  if(-not (NonEmpty $sm)){ $failures.Add('G-P2: proposal_selection entry missing member_id') }
  if((NonEmpty $sm) -and (-not $rosterIds.ContainsKey($sm))){ $failures.Add("G-P2: proposal_selection member_id '$sm' not in roster") }
  if($pass -notin @('grouping','leaf','mining_grouping','mining_leaf')){ $failures.Add("G-P2: proposal_selection for '$sm' round $round has invalid pass '$pass'") }
  foreach($iid in (Get-Array $s 'considered_inventory_ids')){ if((NonEmpty ([string]$iid)) -and $invIds.Count -gt 0 -and (-not $invIds.ContainsKey([string]$iid))){ $failures.Add("G-P2: proposal_selection references unknown inventory_id '$iid'") } }
  foreach($iid in (Get-Array $s 'deferred_inventory_ids')){ if((NonEmpty ([string]$iid)) -and $invIds.Count -gt 0 -and (-not $invIds.ContainsKey([string]$iid))){ $failures.Add("G-P2: proposal_selection defers unknown inventory_id '$iid'") } }
  foreach($propId in (Get-Array $s 'emitted_proposal_ids')){ if((NonEmpty ([string]$propId)) -and (-not $byProposal.ContainsKey([string]$propId))){ $failures.Add("G-P2: proposal_selection emits unknown proposal_id '$propId'") } }
}

$rejectedInPlace = @($proposals | Where-Object { [string]$_.status -eq 'rejected_in_place' }).Count
if((Has $ledger 'rejection_summary') -and $null -ne $ledger.rejection_summary){
  $rs=$ledger.rejection_summary
  if((Has $rs 'total_rejected_in_place') -and ([int]$rs.total_rejected_in_place -ne $rejectedInPlace)){
    $failures.Add("G-P1: rejection_summary.total_rejected_in_place=$($rs.total_rejected_in_place) but actual rejected_in_place count is $rejectedInPlace")
  }
}

# Verbatim source check (v5.1). Every v5.1 inventory excerpt and every quote_record.words must be a
# whitespace-normalised substring of its cited source file under -SourceDir. Empty excerpt is allowed only
# when disposition is needs_bridge. Missing source file is a failure, not a skip.
function Norm([string]$s){ return (($s -replace '\s+',' ').Trim()) }
$anyV51 = (@($inventory | Where-Object { [string]$_.scan_schema_version -eq 'v5.1' }).Count -gt 0)
if($anyV51 -and -not (NonEmpty $SourceDir)){ $failures.Add("G-P1: v5.1 rows present but -SourceDir not given; verbatim check cannot run") }
$srcCache = @{}
function Get-SourceNorm([string]$name){
  if($srcCache.ContainsKey($name)){ return $srcCache[$name] }
  $path = Join-Path $SourceDir $name
  if(-not (Test-Path -LiteralPath $path)){ return $null }
  $srcCache[$name] = Norm ([System.IO.File]::ReadAllText($path))
  return $srcCache[$name]
}
foreach($inv in $inventory){
  if([string]$inv.scan_schema_version -ne 'v5.1'){ continue }
  $iid=[string]$inv.inventory_id; $ex=[string]$inv.excerpt_or_passage_pointer; $disp=[string]$inv.disposition
  if(-not (NonEmpty $ex)){
    if($disp -ne 'needs_bridge'){ $failures.Add("G-P1: inventory '$iid' has no verbatim excerpt but disposition is '$disp' (empty excerpt requires needs_bridge)") }
    continue
  }
  $srcName=[string]$inv.source_file
  if(-not (NonEmpty $srcName)){ $failures.Add("G-P1: inventory '$iid' (v5.1) has an excerpt but no source_file"); continue }
  $src = Get-SourceNorm $srcName
  if($null -eq $src){ $failures.Add("G-P1: inventory '$iid' source_file '$srcName' not found under SourceDir"); continue }
  if(-not $src.Contains((Norm $ex))){ $failures.Add("G-P1: inventory '$iid' excerpt is not a verbatim substring of '$srcName'") }
}
foreach($p in $proposals){
  $qr=$p.quote_record
  if($null -eq $qr -or -not (NonEmpty ([string]$qr.words))){ continue }
  if([string]$qr.scan_schema_version -ne 'v5.1' -and [string]$p.scan_schema_version -ne 'v5.1'){ continue }
  $pid2=[string]$p.proposal_id
  $srcName=[string]$qr.source_file
  if(-not (NonEmpty $srcName)){ $failures.Add("G-P1: proposal '$pid2' quote_record has no source_file"); continue }
  $src = Get-SourceNorm $srcName
  if($null -eq $src){ $failures.Add("G-P1: proposal '$pid2' source_file '$srcName' not found under SourceDir"); continue }
  if(-not $src.Contains((Norm ([string]$qr.words)))){ $failures.Add("G-P1: proposal '$pid2' quote_record.words is not a verbatim substring of '$srcName'") }
}

$p1 = @($failures | Where-Object { $_ -like 'G-P1:*' }).Count
$p2 = @($failures | Where-Object { $_ -like 'G-P2:*' -and $_ -notlike 'G-P2-REVIEW:*' }).Count
$p2r = @($failures | Where-Object { $_ -like 'G-P2-REVIEW:*' }).Count
if(($p1 + $p2) -eq 0){
  Write-Output ("G-P1/G-P2 - pass: " + $proposals.Count + " proposal(s), " + $batches.Count + " batch(es), " + $rejectedInPlace + " in-place rejection(s); legacy inventory rows without organizing_capacity (exempt): " + $legacyInv + "; review-items: " + $p2r)
  if($p2r -gt 0){ foreach($f in ($failures | Where-Object { $_ -like 'G-P2-REVIEW:*' })){ Write-Output ("  - " + $f) } }
  Write-Output "GATE-STATUS G-P1=pass G-P2=pass"
  exit 0
} else {
  Write-Output ("G-P1/G-P2 - FAIL: " + ($p1+$p2) + " hard problem(s), " + $p2r + " review item(s)")
  foreach($f in $failures){ Write-Output ("  - " + $f) }
  Write-Output ("GATE-STATUS G-P1=$(if($p1 -eq 0){'pass'}else{'FAIL'}) G-P2=$(if($p2 -eq 0){'pass'}else{'FAIL'})")
  exit 1
}
