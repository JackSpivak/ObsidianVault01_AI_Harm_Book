<#
.SYNOPSIS
    Regression test for the 03a critic gates (G-C1 to G-C10).

.PURPOSE
    Shows that check-critiques.ps1 passes a clean critique record and fails each gate for its own
    rule, including the null rule (a null is reasoned, and is not saturation), the located fault
    (a critique must quote wording the concept contains), and type-specific evidence.

.RATIONALE
    A checker can report a pass while checking nothing. Every checker in this suite has had that
    defect at least once. Attribution is tested per gate, not just the overall exit, and the
    non-gate REVIEW flag is tested too, since a flag nobody verifies is decoration.

.INPUT
    Generates its own cases from fixtures/base-03a.ledger.json via new-03a-fixtures.ps1.

.OUTPUT
    A table of cases (expected vs actual exit, gates tripped, review flag), then a summary.
    Exit 0 = every case as expected; 1 = at least one was not.

.RUN
    powershell -NoProfile -ExecutionPolicy Bypass -File scripts\tests\test-03a-gates.ps1
#>

[CmdletBinding()]
param(
    [string]$OutDir = (Join-Path $env:TEMP "03a-fixtures")
)

$ErrorActionPreference = "Stop"
$scripts = Split-Path -Parent $PSScriptRoot
$checker = Join-Path $scripts "check-critiques.ps1"
$gen     = Join-Path $PSScriptRoot "new-03a-fixtures.ps1"

& powershell -NoProfile -ExecutionPolicy Bypass -File $gen -OutDir $OutDir | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Output "FATAL: fixture generation failed"; exit 1 }

$manifest = Get-Content -LiteralPath (Join-Path $OutDir "manifest.json") -Raw | ConvertFrom-Json
$allOk = $true
$rows = @()
$gateNames = @("G-C1","G-C2","G-C3","G-C4","G-C5","G-C6","G-C7","G-C8","G-C9","G-C10")

foreach ($case in $manifest) {
    $path = Join-Path $OutDir $case.ledger
    $out = & powershell -NoProfile -ExecutionPolicy Bypass -File $checker -LedgerPath $path 2>&1
    $code = $LASTEXITCODE
    $stateLine = @($out | Where-Object { $_ -match '^G-C1 ' }) | Select-Object -First 1

    $tripped = @()
    if ($stateLine) {
        foreach ($g in $gateNames) {
            if ($stateLine -match ($g + ' FAIL')) { $tripped += $g }
        }
    }

    $sawReview = (@($out | Where-Object { $_ -match '^REVIEW: ' }).Count -gt 0)

    $wantTrip = @($case.trips)
    $exitOk = ($code -eq $case.want_exit)
    $tripOk = (($tripped | Sort-Object) -join ",") -eq (($wantTrip | Sort-Object) -join ",")
    $reviewOk = ($sawReview -eq [bool]$case.want_review)
    $ok = $exitOk -and $tripOk -and $reviewOk
    if (-not $ok) { $allOk = $false }

    $rows += [pscustomobject]@{
        case    = $case.case
        exit    = "$code (want $($case.want_exit))"
        tripped = if ($tripped.Count) { $tripped -join "," } else { "none" }
        want    = if ($wantTrip.Count) { $wantTrip -join "," } else { "none" }
        review  = if ($sawReview) { "yes" } else { "no" }
        result  = if ($ok) { "OK" } else { "MISMATCH" }
    }
}

$rows | Format-Table -AutoSize | Out-String | Write-Output
Write-Output ("Cases: " + $rows.Count + "   All as expected: " + $allOk)
if ($allOk) { exit 0 } else { exit 1 }

