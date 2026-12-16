<#
.SYNOPSIS
    Regression test for check-deliberation-outputs.ps1 (v5 02b output shape).
#>
[CmdletBinding()]
param([string]$OutDir = (Join-Path $env:TEMP "02b-output-fixtures-v5"))
$ErrorActionPreference = "Stop"
$scripts = Split-Path -Parent $PSScriptRoot
$checker = Join-Path $scripts "check-deliberation-outputs.ps1"
$gen     = Join-Path $PSScriptRoot "new-02b-output-fixtures.ps1"
& powershell -NoProfile -ExecutionPolicy Bypass -File $gen -OutDir $OutDir | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Output "FATAL: fixture generation failed"; exit 1 }
$manifest = Get-Content -LiteralPath (Join-Path $OutDir "manifest.json") -Raw | ConvertFrom-Json
$allOk = $true; $rows=@()
foreach($case in $manifest){
  $path = Join-Path $OutDir $case.ledger
  $out = & powershell -NoProfile -ExecutionPolicy Bypass -File $checker -LedgerPath $path 2>&1
  $code = $LASTEXITCODE
  $ok = ($code -eq $case.want_exit)
  if(-not $ok){ $allOk=$false }
  $rows += [pscustomobject]@{ case=$case.case; exit="$code (want $($case.want_exit))"; result=$(if($ok){'OK'}else{'MISMATCH'}) }
}
$rows | Format-Table -AutoSize | Out-String | Write-Output
Write-Output ("Cases: " + $rows.Count + "   All as expected: " + $allOk)
if ($allOk) { exit 0 } else { exit 1 }
