<#
.SYNOPSIS
    Generates admission gate test ledgers (G-A1/G-A2/G-A3) from base-admission.ledger.json.
#>
[CmdletBinding()]
param([string]$OutDir = (Join-Path $env:TEMP "admission-fixtures-v5"))
$ErrorActionPreference = "Stop"
$basePath = Join-Path $PSScriptRoot "fixtures\base-admission.ledger.json"
if (-not (Test-Path -LiteralPath $basePath)) { throw "Base fixture missing: $basePath" }
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
function Copy-Base { return (Get-Content -LiteralPath $basePath -Raw | ConvertFrom-Json) }
function Save($l,$name){ $l | ConvertTo-Json -Depth 40 | Set-Content -LiteralPath (Join-Path $OutDir ($name+'.ledger.json')) -Encoding UTF8 }
function P($l,$id){ @($l.concept_proposals | Where-Object { $_.proposal_id -eq $id })[0] }
function A($l,$id){ @($l.admission | Where-Object { $_.proposal_id -eq $id })[0] }
function Set-Field($obj,[string]$name,$value){ if($obj.PSObject.Properties.Name -contains $name){ $obj.$name=$value } else { $obj | Add-Member -NotePropertyName $name -NotePropertyValue $value -Force } }

$Cases = @(
  @{ name='00-clean'; want=0; trips=@(); build={ param($l) } },

  @{ name='10-ga1-missing-admission-record'; want=1; trips=@('G-A1'); build={ param($l)
      $l.admission = @($l.admission | Where-Object { $_.proposal_id -ne 'PROP-ROS-01-L01' })
    } },

  @{ name='11-ga1-duplicate-admission-record'; want=1; trips=@('G-A1'); build={ param($l)
      $dup = [pscustomobject]@{ proposal_id='PROP-ROS-01-L01'; decision='admitted'; concept_id='CP-02'; round_id='R1'; decider_member_ids=@('ros-01','ros-02'); rationale='dup' }
      $l.admission = @($l.admission) + $dup
    } },

  @{ name='12-ga1-rejected-without-rationale'; want=1; trips=@('G-A1'); build={ param($l)
      $a = A $l 'PROP-ROS-01-L01'; $a.decision='rejected'; $a.rationale=''; Set-Field $a 'reason' ''
    } },

  @{ name='13-ga1-deferred-recommendation'; want=1; trips=@('G-A1'); build={ param($l)
      $l.admission_recommendations = @([pscustomobject]@{ recommendation_id='AR-1'; turn_id='T1'; round=1; speaker_member_id='ros-02'; recommendation_type='contain'; target_proposal_ids=@('PROP-ROS-01-L01'); target_concept_ids=@(); rationale='test'; disposition='deferred'; disposition_reason=$null })
    } },

  @{ name='20-ga2-attested-edge-reading-by-proposer'; want=1; trips=@('G-A2'); build={ param($l)
      # make reading by proposer of leaf proposal (ros-01) -> should fail
      $l.trace_readings[0].reading_member_id = 'ros-01'
      $l.trace_readings[0].proposal_id = 'PROP-ROS-01-L01'
    } },

  @{ name='21-ga2-attested-edge-missing-reading'; want=1; trips=@('G-A2'); build={ param($l)
      $a = A $l 'PROP-ROS-01-L01'
      $a.edge_decisions[0].reading_id = 'TR-NOPE'
    } },

  @{ name='22-ga2-reading-not-attested'; want=1; trips=@('G-A2'); build={ param($l)
      $l.trace_readings[0].verdict = 'ambiguous'
    } },

  @{ name='23-ga2-reading-unrelated-proposal'; want=1; trips=@('G-A2'); build={ param($l)
      $l.trace_readings[0].proposal_id = 'PROP-UNRELATED'
    } },

  @{ name='30-ga3-axis-unstated-admits-child'; want=1; trips=@('G-A3'); build={ param($l)
      (P $l 'PROP-ROS-01-G01').containment_axis = 'axis_unstated'
    } }
)

$manifest=@()
foreach($case in $Cases){ $l=Copy-Base; & $case.build $l; Save $l $case.name; $manifest += [pscustomobject]@{ case=$case.name; ledger=($case.name+'.ledger.json'); want_exit=$case.want; trips=@($case.trips) } }
$manifest | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $OutDir 'manifest.json') -Encoding UTF8
Write-Output ("Generated " + $Cases.Count + " case ledgers in " + $OutDir)
