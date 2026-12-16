<#
.SYNOPSIS
    Regression test for v5 proposal gates (G-P1/G-P2).
.RUN
    powershell -NoProfile -ExecutionPolicy Bypass -File scripts\tests\test-proposal-gates.ps1
#>
[CmdletBinding()]
param([string]$OutDir = (Join-Path $env:TEMP "proposal-fixtures-v5"))
$ErrorActionPreference = "Stop"
$scripts = Split-Path -Parent $PSScriptRoot
$checker = Join-Path $scripts "check-proposals.ps1"
$gen     = Join-Path $PSScriptRoot "new-proposal-fixtures.ps1"
& powershell -NoProfile -ExecutionPolicy Bypass -File $gen -OutDir $OutDir | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Output "FATAL: fixture generation failed"; exit 1 }
$manifest = Get-Content -LiteralPath (Join-Path $OutDir "manifest.json") -Raw | ConvertFrom-Json
$allOk = $true; $rows=@()
foreach($case in $manifest){
  $path = Join-Path $OutDir $case.ledger
  $out = & powershell -NoProfile -ExecutionPolicy Bypass -File $checker -LedgerPath $path 2>&1
  $code = $LASTEXITCODE
  $statusLine = @($out | Where-Object { $_ -match '^GATE-STATUS ' }) | Select-Object -First 1
  $tripped=@()
  if($statusLine){ foreach($g in @('G-P1','G-P2')){ if($statusLine -match ($g+'=FAIL')){ $tripped += $g } } }
  $wantTrip = @($case.trips)
  $exitOk = ($code -eq $case.want_exit)
  $tripOk = (($tripped|Sort-Object) -join ',') -eq (($wantTrip|Sort-Object) -join ',')
  $ok = $exitOk -and $tripOk; if(-not $ok){ $allOk=$false }
  $rows += [pscustomobject]@{ case=$case.case; exit="$code (want $($case.want_exit))"; tripped=$(if($tripped.Count){$tripped -join ','}else{'none'}); want=$(if($wantTrip.Count){$wantTrip -join ','}else{'none'}); result=$(if($ok){'OK'}else{'MISMATCH'}) }
}
$rows | Format-Table -AutoSize | Out-String | Write-Output
Write-Output ("Cases: " + $rows.Count + "   All as expected: " + $allOk)
if ($allOk) { exit 0 } else { exit 1 }
