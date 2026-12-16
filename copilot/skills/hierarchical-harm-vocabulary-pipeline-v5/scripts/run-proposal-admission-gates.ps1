<#
.SYNOPSIS
    Single entry point for v5 proposal/admission mechanical gates.
.DESCRIPTION
    Runs:
      G-P1/G-P2  check-proposals.ps1
      G-A1/A2/A3 check-admission.ps1
    Exit 0 = all pass, 1 = fail, 2 = unreadable ledger.
.PARAMETER LedgerPath
    Path to <run_id>.ledger.json.
#>
[CmdletBinding()]
param([Parameter(Mandatory=$true, Position=0)][string]$LedgerPath)
$ErrorActionPreference = "Stop"
$scripts = $PSScriptRoot
if (-not (Test-Path -LiteralPath $LedgerPath)) { Write-Output ("proposal/admission gates - ledger not found: " + $LedgerPath); exit 2 }

$results = [ordered]@{}
$prop = Join-Path $scripts "check-proposals.ps1"
$propOut = & powershell -NoProfile -ExecutionPolicy Bypass -File $prop -LedgerPath $LedgerPath
$propCode = $LASTEXITCODE
Write-Output $propOut
$status = @($propOut | Where-Object { $_ -like "GATE-STATUS*" }) | Select-Object -First 1
if ($propCode -eq 2 -or -not $status) { $results['G-P1']=2; $results['G-P2']=2 } else { $results['G-P1']=if($status -match 'G-P1=pass'){0}else{1}; $results['G-P2']=if($status -match 'G-P2=pass'){0}else{1} }

$adm = Join-Path $scripts "check-admission.ps1"
$admOut = & powershell -NoProfile -ExecutionPolicy Bypass -File $adm -LedgerPath $LedgerPath
$admCode = $LASTEXITCODE
Write-Output $admOut
$status = @($admOut | Where-Object { $_ -like "GATE-STATUS*" }) | Select-Object -First 1
if ($admCode -eq 2 -or -not $status) { $results['G-A1']=2; $results['G-A2']=2; $results['G-A3']=2 } else { $results['G-A1']=if($status -match 'G-A1=pass'){0}else{1}; $results['G-A2']=if($status -match 'G-A2=pass'){0}else{1}; $results['G-A3']=if($status -match 'G-A3=pass'){0}else{1} }

$codes = @($results.Values)
if ($codes -contains 2) { Write-Output "proposal/admission gates - ledger unreadable; no gate result is valid."; exit 2 }
$failed = @($results.Keys | Where-Object { $results[$_] -ne 0 })
Write-Output ""
Write-Output "Proposal/admission mechanical gates (v5):"
foreach ($g in $results.Keys) { $state = if ($results[$g] -eq 0) { 'pass' } else { 'FAIL' }; Write-Output ("  {0,-5} {1}" -f $g, $state) }
if ($failed.Count -eq 0) { Write-Output ""; Write-Output "Mechanical gates pass."; exit 0 } else { Write-Output ""; Write-Output ("Proposal/admission gates FAILED: " + ($failed -join ', ') + "."); exit 1 }
