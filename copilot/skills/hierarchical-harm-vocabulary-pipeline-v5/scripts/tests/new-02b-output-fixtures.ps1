<#
.SYNOPSIS
    Generates deliberation-output gate test ledgers from base-02b.ledger.json.
#>
[CmdletBinding()]
param([string]$OutDir = (Join-Path $env:TEMP "02b-output-fixtures-v5"))
$ErrorActionPreference = "Stop"
$basePath = Join-Path $PSScriptRoot "fixtures\base-02b.ledger.json"
if (-not (Test-Path -LiteralPath $basePath)) { throw "Base fixture missing: $basePath" }
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
function Copy-Base { return (Get-Content -LiteralPath $basePath -Raw | ConvertFrom-Json) }
function Save($l,$name){ $l | ConvertTo-Json -Depth 40 | Set-Content -LiteralPath (Join-Path $OutDir ($name+'.ledger.json')) -Encoding UTF8 }

$Cases = @(
  @{ name='00-clean'; want=0; build={ param($l) } },
  @{ name='10-missing-batch-id'; want=1; build={ param($l) $l.turns[0].PSObject.Properties.Remove('batch_id') } },
  @{ name='11-missing-target-proposal-ids'; want=1; build={ param($l) $l.turns[1].target_proposal_ids=@() } },
  @{ name='12-missing-grounded-in-proposal-ids-field'; want=1; build={ param($l) $l.turns[2].PSObject.Properties.Remove('grounded_in_proposal_ids') } },
  @{ name='13-unknown-batch-id'; want=1; build={ param($l) $l.turns[0].batch_id='BATCH-NOPE' } },
  @{ name='14-unknown-target-proposal-id'; want=1; build={ param($l) $l.turns[1].target_proposal_ids=@('PROP-NOPE') } },
  @{ name='20-rec-missing-rationale'; want=1; build={ param($l) $l.admission_recommendations=@([pscustomobject]@{ recommendation_id='AR-1'; turn_id='T-R1-01'; speaker_member_id='R-01'; recommendation_type='contain'; target_proposal_ids=@('PROP-L-01'); rationale='' }) } },
  @{ name='21-rec-bad-type'; want=1; build={ param($l) $l.admission_recommendations=@([pscustomobject]@{ recommendation_id='AR-1'; turn_id='T-R1-01'; speaker_member_id='R-01'; recommendation_type='bogus'; target_proposal_ids=@('PROP-L-01'); rationale='x' }) } },
  @{ name='22-rec-unknown-turn'; want=1; build={ param($l) $l.admission_recommendations=@([pscustomobject]@{ recommendation_id='AR-1'; turn_id='T-NOPE'; speaker_member_id='R-01'; recommendation_type='contain'; target_proposal_ids=@('PROP-L-01'); rationale='x' }) } },
  @{ name='23-rec-unknown-proposal'; want=1; build={ param($l) $l.admission_recommendations=@([pscustomobject]@{ recommendation_id='AR-1'; turn_id='T-R1-01'; speaker_member_id='R-01'; recommendation_type='contain'; target_proposal_ids=@('PROP-NOPE'); rationale='x' }) } },
  @{ name='30-reading-missing-verdict'; want=1; build={ param($l) $l.trace_readings=@([pscustomobject]@{ reading_id='TR-1'; proposal_id='PROP-G-01'; reading_member_id='R-02'; verdict='' }) } },
  @{ name='31-reading-bad-verdict'; want=1; build={ param($l) $l.trace_readings=@([pscustomobject]@{ reading_id='TR-1'; proposal_id='PROP-G-01'; reading_member_id='R-02'; verdict='maybe' }) } },
  @{ name='32-reading-unknown-proposal'; want=1; build={ param($l) $l.trace_readings=@([pscustomobject]@{ reading_id='TR-1'; proposal_id='PROP-NOPE'; reading_member_id='R-02'; verdict='attested' }) } },
  @{ name='33-reading-unknown-turn'; want=1; build={ param($l) $l.trace_readings=@([pscustomobject]@{ reading_id='TR-1'; proposal_id='PROP-G-01'; reading_member_id='R-02'; verdict='attested'; turn_id='T-NOPE' }) } }
)

$manifest=@()
foreach($case in $Cases){ $l=Copy-Base; & $case.build $l; Save $l $case.name; $manifest += [pscustomobject]@{ case=$case.name; ledger=($case.name+'.ledger.json'); want_exit=$case.want } }
$manifest | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $OutDir 'manifest.json') -Encoding UTF8
Write-Output ("Generated " + $Cases.Count + " case ledgers in " + $OutDir)
