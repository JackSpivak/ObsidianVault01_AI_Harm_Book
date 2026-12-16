<#
.SYNOPSIS
    Generates proposal gate test ledgers (G-P1/G-P2) from base-proposals.ledger.json.
#>
[CmdletBinding()]
param([string]$OutDir = (Join-Path $env:TEMP "proposal-fixtures-v5"))
$ErrorActionPreference = "Stop"
$basePath = Join-Path $PSScriptRoot "fixtures\base-proposals.ledger.json"
if (-not (Test-Path -LiteralPath $basePath)) { throw "Base fixture missing: $basePath" }
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
function Copy-Base { return (Get-Content -LiteralPath $basePath -Raw | ConvertFrom-Json) }
function Save($l,$name){ $l | ConvertTo-Json -Depth 40 | Set-Content -LiteralPath (Join-Path $OutDir ($name+'.ledger.json')) -Encoding UTF8 }
function P($l,$id){ @($l.concept_proposals | Where-Object { $_.proposal_id -eq $id })[0] }
function Set-Field($obj,[string]$name,$value){ if($obj.PSObject.Properties.Name -contains $name){ $obj.$name=$value } else { $obj | Add-Member -NotePropertyName $name -NotePropertyValue $value -Force } }

$Cases = @(
  @{ name='00-clean'; want=0; trips=@(); build={ param($l) } },
  @{ name='10-gp1-missing-quote'; want=1; trips=@('G-P1'); build={ param($l) $p=P $l 'PROP-ROS-01-L01'; $p.PSObject.Properties.Remove('quote_record') } },
  @{ name='11-gp1-bad-trace-attests'; want=1; trips=@('G-P1'); build={ param($l) (P $l 'PROP-ROS-01-L01').trace_attests='bogus' } },
  @{ name='12-gp1-source-not-in-roster'; want=1; trips=@('G-P1'); build={ param($l) $p=P $l 'PROP-ROS-01-L01'; $p.source_member_id='ros-99'; $p.quote_record.member_id='ros-99' } },
  @{ name='13-gp1-grouping-missing-boundary'; want=1; trips=@('G-P1'); build={ param($l) (P $l 'PROP-ROS-01-G01').boundary_statement='' } },
  @{ name='14-gp1-leaf-missing-mechanism'; want=1; trips=@('G-P1'); build={ param($l) (P $l 'PROP-ROS-01-L01').harm_category_mechanism='' } },
  @{ name='15-gp1-leaf-trace-mismatch'; want=1; trips=@('G-P1'); build={ param($l) (P $l 'PROP-ROS-01-L01').trace_attests='grouping' } },
  @{ name='16-gp1-rejected-in-place-no-reason'; want=1; trips=@('G-P1'); build={ param($l) $p=P $l 'PROP-ROS-01-L01'; $p.status='rejected_in_place'; Set-Field $p 'rejection_reason' $null; $l.rejection_summary.total_rejected_in_place=1 } },
  @{ name='17-gp1-batch-unknown-proposal'; want=1; trips=@('G-P1'); build={ param($l) $l.proposal_batches[0].proposal_ids = @('PROP-ROS-01-G01','PROP-ROS-01-L01','PROP-NOPE') } },
  @{ name='18-gp1-rejection-summary-mismatch'; want=1; trips=@('G-P1'); build={ param($l) $p=P $l 'PROP-ROS-01-L01'; $p.status='rejected_in_place'; Set-Field $p 'rejection_reason' 'textual_provenance_fail'; $l.rejection_summary.total_rejected_in_place=0 } },
  @{ name='20-gp2-leaf-untagged-no-reason'; want=1; trips=@('G-P2'); build={ param($l) $p=P $l 'PROP-ROS-01-L01'; $p.proposed_broader_ids=@(); Set-Field $p 'untagged_reason' $null } },
  @{ name='21-gp2-leaf-unknown-tag'; want=1; trips=@('G-P2'); build={ param($l) $p=P $l 'PROP-ROS-01-L01'; $p.proposed_broader_ids=@('PROP-NOPE') } },
  @{ name='22-gp2-grouping-unaccounted'; want=1; trips=@('G-P2'); build={ param($l)
      # add an unused grouping proposal with no admission/rejection accounting
      $p=[pscustomobject]@{ proposal_id='PROP-ROS-01-G02'; proposal_round='grouping'; prefLabel='Unused'; gloss='unused'; source_member_id='ros-01'; source_text='Hippocrates, On the Nature of Man'; quote_record=[pscustomobject]@{member_id='ros-01';words='q';source='Hippocrates, On the Nature of Man'}; trace_attests='grouping'; boundary_statement='b'; containment_axis='mechanism'; status='proposed' }
      $l.concept_proposals = @($l.concept_proposals) + $p
      $l.proposal_batches[0].proposal_ids = @($l.proposal_batches[0].proposal_ids) + 'PROP-ROS-01-G02'
    } }
)

$manifest=@()
foreach($case in $Cases){ $l=Copy-Base; & $case.build $l; Save $l $case.name; $manifest += [pscustomobject]@{ case=$case.name; ledger=($case.name+'.ledger.json'); want_exit=$case.want; trips=@($case.trips) } }
$manifest | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $OutDir 'manifest.json') -Encoding UTF8
Write-Output ("Generated " + $Cases.Count + " case ledgers in " + $OutDir)
