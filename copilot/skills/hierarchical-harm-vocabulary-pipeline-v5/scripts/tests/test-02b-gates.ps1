<#
.SYNOPSIS
    Regression test for the 02b engagement gates (G-D9, G-D10, G-D11, G-D12).

.PURPOSE
    Shows that check-deliberation.ps1 passes a clean ledger, fails each gate only for the
    rule it targets, and does not punish an honest non-substantive turn.

.RATIONALE
    A checker can report a pass while checking nothing. The 03b checker already had that
    defect (a wrapped empty array disabled a branch). Attribution is tested per gate, not
    just the overall exit.

.INPUT
    Generates its own cases from fixtures/base-02b.ledger.json via new-02b-fixtures.ps1.

.OUTPUT
    A table of cases (expected vs actual exit, gates tripped), then a summary.
    Exit 0 = every case as expected; 1 = at least one was not.

.RUN
    powershell -NoProfile -ExecutionPolicy Bypass -File scripts\tests\test-02b-gates.ps1
#>

[CmdletBinding()]
param(
    [string]$OutDir = (Join-Path $env:TEMP "02b-fixtures")
)

$ErrorActionPreference = "Stop"
$scripts = Split-Path -Parent $PSScriptRoot
$checker = Join-Path $scripts "check-deliberation.ps1"
$gen     = Join-Path $PSScriptRoot "new-02b-fixtures.ps1"

& powershell -NoProfile -ExecutionPolicy Bypass -File $gen -OutDir $OutDir | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Output "FATAL: fixture generation failed"; exit 1 }

$manifest = Get-Content -LiteralPath (Join-Path $OutDir "manifest.json") -Raw | ConvertFrom-Json
$allOk = $true
$rows = @()

foreach ($case in $manifest) {
    $path = Join-Path $OutDir $case.ledger
    $out = & powershell -NoProfile -ExecutionPolicy Bypass -File $checker -LedgerPath $path 2>&1
    $code = $LASTEXITCODE
    $summary = @($out | Where-Object { $_ -match '^G-D9 ' }) | Select-Object -First 1

    $tripped = @()
    if ($summary) {
        if ($summary -match 'G-D9 FAIL')  { $tripped += "G-D9" }
        if ($summary -match 'G-D10 FAIL') { $tripped += "G-D10" }
        if ($summary -match 'G-D11 FAIL') { $tripped += "G-D11" }
        if ($summary -match 'G-D12 FAIL') { $tripped += "G-D12" }
    }

    $wantTrip = @($case.trips)
    $exitOk  = ($code -eq $case.want_exit)
    $tripOk  = (($tripped | Sort-Object) -join ",") -eq (($wantTrip | Sort-Object) -join ",")
    $ok = $exitOk -and $tripOk
    if (-not $ok) { $allOk = $false }

    $rows += [pscustomobject]@{
        case     = $case.case
        exit     = "$code (want $($case.want_exit))"
        tripped  = if ($tripped.Count) { $tripped -join "," } else { "none" }
        want     = if ($wantTrip.Count) { $wantTrip -join "," } else { "none" }
        result   = if ($ok) { "OK" } else { "MISMATCH" }
    }
}

$rows | Format-Table -AutoSize | Out-String | Write-Output
Write-Output ("Cases: " + $rows.Count + "   All as expected: " + $allOk)
if ($allOk) { exit 0 } else { exit 1 }
