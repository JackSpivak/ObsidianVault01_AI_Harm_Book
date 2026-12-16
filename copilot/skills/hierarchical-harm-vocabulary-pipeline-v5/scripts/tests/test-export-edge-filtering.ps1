<#
.SYNOPSIS
    Smoke test for v5 export-ttl.ps1 admission-edge filtering (attested/redundant/rejected/missing).
#>
[CmdletBinding()]
param([string]$OutDir = (Join-Path $env:TEMP "export-ttl-v5-test"))
$ErrorActionPreference = "Stop"
$scripts = Split-Path -Parent $PSScriptRoot
$exporter = Join-Path $scripts "export-ttl.ps1"
$base = Join-Path (Split-Path -Parent $scripts) "schemas\sample-ledger.json"
if (-not (Test-Path -LiteralPath $base)) { throw "Base sample missing: $base" }
if (Test-Path -LiteralPath $OutDir) { Remove-Item -Recurse -Force -LiteralPath $OutDir }
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

$ledger = Get-Content -LiteralPath $base -Raw | ConvertFrom-Json
$ledger.run_id = 'edge-test'
# Add three more leaf concepts under CP-01 with different edge decisions.
function Add-Concept($id,$label,$proposalId){
  $c = [pscustomobject]@{
    id=$id; prefLabel=$label; tradition='Classical Greek Medicine'; archetype='Somatic & Humoral Pathologist';
    author_figure='Hippocrates of Kos'; source_member_id='ros-01'; source_text='Hippocrates, On the Nature of Man';
    admitted_from_proposal_id=$proposalId; trace_attests='instance';
    harm_category_mechanism='fixture mechanism'; harm_category_target_of_impact='dul:BiologicalObject'; harm_category_dimension_of_impact='bodily';
    broader_ids=@('CP-01'); narrower_ids=@(); status='admitted_metadata_pending'
  }
  $ledger.concepts = @($ledger.concepts) + $c
  $p = [pscustomobject]@{
    proposal_id=$proposalId; proposal_round='leaf'; prefLabel=$label; gloss='fixture'; harm_category_mechanism='fixture mechanism';
    harm_category_target_of_impact='dul:BiologicalObject'; harm_category_dimension_of_impact='bodily';
    source_member_id='ros-01'; source_text='Hippocrates, On the Nature of Man';
    quote_record=[pscustomobject]@{member_id='ros-01';words='fixture quote';source='Hippocrates, On the Nature of Man'};
    trace_attests='instance'; proposed_broader_ids=@('PROP-ROS-01-G01'); status='admitted'
  }
  $ledger.concept_proposals = @($ledger.concept_proposals) + $p
  $ledger.proposal_batches[0].proposal_ids = @($ledger.proposal_batches[0].proposal_ids) + $proposalId
}
Add-Concept 'CP-03' 'Redundant Edge Concept' 'PROP-ROS-01-L03'
Add-Concept 'CP-04' 'Rejected Edge Concept' 'PROP-ROS-01-L04'
Add-Concept 'CP-05' 'Legacy Edge Concept' 'PROP-ROS-01-L05'
# also add narrower refs on CP-01 for realism
$ledger.concepts[0].narrower_ids = @('CP-02','CP-03','CP-04','CP-05')

# Admission records: CP-03 redundant, CP-04 rejected, CP-05 no edge decision
$ledger.admission = @($ledger.admission) + [pscustomobject]@{ proposal_id='PROP-ROS-01-L03'; decision='admitted'; concept_id='CP-03'; edge_decisions=@([pscustomobject]@{ child='CP-03'; grouping='CP-01'; decision='redundant'; reason='ancestor already attested'; reading_id='TR-001' }); round_id='R1'; decider_member_ids=@('ros-01','ros-02'); rationale='redundant edge' }
$ledger.admission = @($ledger.admission) + [pscustomobject]@{ proposal_id='PROP-ROS-01-L04'; decision='admitted'; concept_id='CP-04'; edge_decisions=@([pscustomobject]@{ child='CP-04'; grouping='CP-01'; decision='rejected'; reason='not attested'; reading_id='TR-001' }); round_id='R1'; decider_member_ids=@('ros-01','ros-02'); rationale='rejected edge' }
$ledger.admission = @($ledger.admission) + [pscustomobject]@{ proposal_id='PROP-ROS-01-L05'; decision='admitted'; concept_id='CP-05'; round_id='R1'; decider_member_ids=@('ros-01','ros-02'); rationale='legacy no edge decision' }

$ledgerPath = Join-Path $OutDir 'edge-test.ledger.json'
$ledger | ConvertTo-Json -Depth 60 | Set-Content -LiteralPath $ledgerPath -Encoding UTF8

$out = & powershell -NoProfile -ExecutionPolicy Bypass -File $exporter -LedgerPath $ledgerPath -OutDir $OutDir -Force 2>&1
$code = $LASTEXITCODE
$ttlPath = Join-Path $OutDir 'edge-test.ttl'
$reportPath = Join-Path $OutDir 'edge-test.export-report.json'
$ttl = if(Test-Path $ttlPath){ Get-Content -LiteralPath $ttlPath -Raw } else { '' }
$report = if(Test-Path $reportPath){ Get-Content -LiteralPath $reportPath -Raw } else { '' }

$checks = @()
function Check($name,$cond){ $script:checks += [pscustomobject]@{ check=$name; result=$(if($cond){'OK'}else{'FAIL'}) }; if(-not $cond){ $script:allOk=$false } }
$allOk = $true
Check 'export exit 0' ($code -eq 0)
Check 'ttl exists' (Test-Path $ttlPath)
function Block([string]$id){ $m=[regex]::Match($ttl,'(?ms)^hovoc:'+[regex]::Escape($id)+'\b.*?(?=^hovoc:|\z)'); if($m.Success){ $m.Value } else { '' } }
$b2=Block 'CP-02'; $b3=Block 'CP-03'; $b4=Block 'CP-04'; $b5=Block 'CP-05'
Check 'attested edge exported (CP-02 broader CP-01)' ($b2 -match 'skos:broader\s+hovoc:CP-01')
Check 'redundant edge NOT exported (CP-03 broader CP-01)' ($b3 -and -not ($b3 -match 'skos:broader\s+hovoc:CP-01'))
Check 'rejected edge NOT exported (CP-04 broader CP-01)' ($b4 -and -not ($b4 -match 'skos:broader\s+hovoc:CP-01'))
Check 'missing decision edge exported as legacy fallback (CP-05 broader CP-01)' ($b5 -match 'skos:broader\s+hovoc:CP-01')
Check 'report mentions redundant' ($report -match 'redundant')
Check 'report mentions unattested_edge_export or admission_edge_summary' ($report -match 'unattested_edge_export|admission_edge_summary')

$checks | Format-Table -AutoSize | Out-String | Write-Output
Write-Output ("All as expected: " + $allOk)
if(-not $allOk){
  Write-Output '--- exporter output ---'
  $out | Select-Object -Last 20 | ForEach-Object { Write-Output $_ }
}
if ($allOk) { exit 0 } else { exit 1 }
