<#
.SYNOPSIS
    Regression test for the 03b mechanical gates.

.PURPOSE
    Proves that run-03b-gates.ps1 passes a clean ledger and fails each mechanical
    gate for its own reason. Without this test, a checker can report a pass while
    checking nothing; that already happened once during development (a wrapped
    empty array disabled the G-H3 branch and every concept looked placed).

.RATIONALE
    - It runs the real entry point, not the internals, so it tests what the
      orchestrator will call.
    - Per-gate attribution is checked, not just the overall exit code. A runner
      that fails for the wrong gate would still exit 1 and hide the error.
    - It exits non-zero on any mismatch, so it can be run in CI or before a commit.

.INPUT
    Generates its own cases via new-03b-fixtures.ps1 into a scratch directory.
    Reads only scripts/ and scripts/tests/fixtures/ from the repository.

.OUTPUT
    A line per case (expected vs actual exit, and the per-gate table), then a
    summary. Exit 0 = every case behaved as expected; 1 = at least one did not.

.RUN
    powershell -NoProfile -ExecutionPolicy Bypass -File scripts\tests\test-03b-gates.ps1
#>

[CmdletBinding()]
param(
    [string]$OutDir = (Join-Path $env:TEMP "03b-fixtures")
)

$ErrorActionPreference = "Stop"
$scripts = Split-Path -Parent $PSScriptRoot
$runner  = Join-Path $scripts "run-03b-gates.ps1"
$gen     = Join-Path $PSScriptRoot "new-03b-fixtures.ps1"

# Generate fresh cases so the test never runs against stale files.
& powershell -NoProfile -ExecutionPolicy Bypass -File $gen -OutDir $OutDir | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Output "FATAL: fixture generation failed"; exit 1 }

$manifest = Get-Content -LiteralPath (Join-Path $OutDir "manifest.json") -Raw | ConvertFrom-Json

# Which gate each case is built to fail. Clean case fails none.
$expectedFail = @{
    "00-clean"             = @()
    "10-g-h2-unaccounted"  = @("G-H2")
    "13-verbatim-no-quote-record" = @("G-H2")
    "14-verbatim-basis-differs"   = @("G-H2")
    "15-verbatim-wrong-member"    = @("G-H2")
    "11-g-h2-dangling"     = @("G-H2")
    "12-g-h2-empty-reason" = @("G-H2")
    "20-g-h3-unplaced"     = @("G-H3")
    "30-g-h6-dangling-parent" = @("G-H6")
    "31-g-h6-two-cycle"    = @("G-H6")
    "32-g-h6-self-loop"    = @("G-H6")
    "40-g-h5-no-member"    = @("G-H5")
    "41-g-h5-unknown-member" = @("G-H5")
    "42-g-h5-no-text"      = @("G-H5")
}

$allOk = $true
$results = @()

foreach ($case in $manifest) {
    $path = Join-Path $OutDir $case.ledger
    $out = & powershell -NoProfile -ExecutionPolicy Bypass -File $runner -LedgerPath $path 2>&1
    $code = $LASTEXITCODE

    # Read the per-gate table the runner printed.
    $actualFail = @()
    foreach ($g in @("G-H2", "G-H3", "G-H5", "G-H6")) {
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
        case        = $case.case
        exit        = "$code (want $wantExit)"
        failed_gates = if ($actualFail.Count) { $actualFail -join "," } else { "none" }
        want_gates   = if ($wantGates.Count) { $wantGates -join "," } else { "none" }
        result      = if ($ok) { "OK" } else { "MISMATCH" }
    }
}

$results | Format-Table -AutoSize | Out-String | Write-Output
Write-Output ("Cases: " + $results.Count + "   All as expected: " + $allOk)
if ($allOk) { exit 0 } else { exit 1 }
