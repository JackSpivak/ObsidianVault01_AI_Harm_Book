<#
.SYNOPSIS
    Single entry point for the mechanical 03b-hierarchy gates (v5).

.DESCRIPTION
    Runs, in order:
      G-H3  check-hierarchy.ps1         every concept placed or justified
      G-H5  check-hierarchy.ps1         every parent cites a member and text
      G-H6  check-hierarchy.ps1         broader_ids resolves, no cycle

    v5: G-H2 (hint accounting) and G-H4 (1B editorial-node guards) removed.
    G-H1 (order/admission complete) remains manual.

    Exit 0 = all mechanical pass, 1 = fail, 2 = ledger unreadable.

.PARAMETER LedgerPath
    Path to <run_id>.ledger.json.
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$LedgerPath
)

$ErrorActionPreference = "Stop"
$scripts = $PSScriptRoot

if (-not (Test-Path -LiteralPath $LedgerPath)) {
    Write-Output ("03b gates - ledger not found: " + $LedgerPath)
    exit 2
}

$results = [ordered]@{}

$hier = Join-Path $scripts "check-hierarchy.ps1"
$hierOut = & powershell -NoProfile -ExecutionPolicy Bypass -File $hier -LedgerPath $LedgerPath
$hierCode = $LASTEXITCODE
Write-Output $hierOut
$statusLine = @($hierOut | Where-Object { $_ -like "GATE-STATUS*" }) | Select-Object -First 1
if ($hierCode -eq 2 -or -not $statusLine) {
    $results["G-H3"] = 2; $results["G-H5"] = 2; $results["G-H6"] = 2
} else {
    $results["G-H3"] = if ($statusLine -match "G-H3=pass") { 0 } else { 1 }
    $results["G-H5"] = if ($statusLine -match "G-H5=pass") { 0 } else { 1 }
    $results["G-H6"] = if ($statusLine -match "G-H6=pass") { 0 } else { 1 }
}

$codes = @($results.Values)
if ($codes -contains 2) {
    Write-Output "03b gates - ledger unreadable; no gate result is valid."
    exit 2
}

$failed = @($results.Keys | Where-Object { $results[$_] -ne 0 })

Write-Output ""
Write-Output "03b mechanical gates (v5):"
foreach ($g in $results.Keys) {
    $state = if ($results[$g] -eq 0) { "pass" } else { "FAIL" }
    Write-Output ("  {0,-5} {1}" -f $g, $state)
}
Write-Output "  G-H1  NOT CHECKED here (order/admission complete; manual)"
Write-Output "  G-H2  REMOVED in v5 (hint accounting)"
Write-Output "  G-H4  REMOVED in v5 (Decision 1B editorial-node guards)"

if ($failed.Count -eq 0) {
    Write-Output ""
    Write-Output "Mechanical gates pass. This is NOT full 03b clearance: G-H1 remains manual."
    exit 0
} else {
    Write-Output ""
    Write-Output ("03b gates FAILED: " + ($failed -join ", ") + ". Do not advance the stage.")
    exit 1
}
