<#
.SYNOPSIS
    Regression test for the v5 03b mechanical gates (G-H3/G-H5/G-H6).
.DESCRIPTION
    Proves run-03b-gates.ps1 passes a clean ledger and fails each mechanical gate
    for its own reason. Runs the real entry point (not internals).
.RUN
    powershell -NoProfile -ExecutionPolicy Bypass -File scripts\tests\test-03b-gates.ps1
#>
[CmdletBinding()]
param([string]$OutDir = (Join-Path $env:TEMP "03b-fixtures-v5"))
$ErrorActionPreference = "Stop"
$scripts = Split-Path -Parent $PSScriptRoot
$runner  = Join-Path $scripts "run-03b-gates.ps1"
$gen     = Join-Path $PSScriptRoot "new-03b-fixtures.ps1"

& powershell -NoProfile -ExecutionPolicy Bypass -File $gen -OutDir $OutDir | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Output "FATAL: fixture generation failed"; exit 1 }
$manifest = Get-Content -LiteralPath (Join-Path $OutDir "manifest.json") -Raw | ConvertFrom-Json

$expectedFail = @{
    "00-clean"                = @()
    "20-g-h3-unplaced"        = @("G-H3")
    "30-g-h6-dangling-parent" = @("G-H6")
    "31-g-h6-two-cycle"       = @("G-H6")
    "32-g-h6-self-loop"       = @("G-H6")
    "40-g-h5-no-member"       = @("G-H5")
    "41-g-h5-unknown-member"  = @("G-H5")
    "42-g-h5-no-text"         = @("G-H5")
}

$allOk = $true
$results = @()
foreach ($case in $manifest) {
    $path = Join-Path $OutDir $case.ledger
    $out = & powershell -NoProfile -ExecutionPolicy Bypass -File $runner -LedgerPath $path 2>&1
    $code = $LASTEXITCODE
    $actualFail = @()
    foreach ($g in @("G-H3", "G-H5", "G-H6")) {
        $row = @($out | Where-Object { $_ -match ("^\s+" + [regex]::Escape($g) + "\s+(pass|FAIL)") }) | Select-Object -First 1
        if ($row -and $row -match "FAIL") { $actualFail += $g }
    }
    $wantExit = $case.want_exit
    $wantGates = @($expectedFail[$case.case])
    $exitOk  = ($code -eq $wantExit)
    $gatesOk = (($actualFail | Sort-Object) -join ",") -eq (($wantGates | Sort-Object) -join ",")
    $ok = $exitOk -and $gatesOk
    if (-not $ok) { $allOk = $false }
    $results += [pscustomobject]@{
        case         = $case.case
        exit         = "$code (want $wantExit)"
        failed_gates = if ($actualFail.Count) { $actualFail -join "," } else { "none" }
        want_gates   = if ($wantGates.Count) { $wantGates -join "," } else { "none" }
        result       = if ($ok) { "OK" } else { "MISMATCH" }
    }
}
$results | Format-Table -AutoSize | Out-String | Write-Output
Write-Output ("Cases: " + $results.Count + "   All as expected: " + $allOk)
if ($allOk) { exit 0 } else { exit 1 }
