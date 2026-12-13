<#
.SYNOPSIS
    Single entry point for the mechanical 03b-hierarchy gates.

.DESCRIPTION
    Runs, in order:
      G-H2  check-hint-accounting.ps1   every hint adopted or rejected
      G-H3  check-hierarchy.ps1         every concept placed or justified
      G-H5  check-hierarchy.ps1         every attested parent cites a member and text
      G-H6  check-hierarchy.ps1         broader_ids resolves, no cycle

    Exit 0 only if every mechanical gate passes. The output states plainly that
    G-H1 and G-H4 are NOT checked here (prose-only), so a green result is not
    full clearance for stage 03b.

    The stage must advance only on exit 0 from this script.
    Exit 0 = all pass, 1 = a gate failed, 2 = ledger unreadable.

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

$hint = Join-Path $scripts "check-hint-accounting.ps1"
$hintOut = & powershell -NoProfile -ExecutionPolicy Bypass -File $hint -LedgerPath $LedgerPath
$results["G-H2"] = $LASTEXITCODE
Write-Output $hintOut

$hier = Join-Path $scripts "check-hierarchy.ps1"
$hierOut = & powershell -NoProfile -ExecutionPolicy Bypass -File $hier -LedgerPath $LedgerPath
$hierCode = $LASTEXITCODE
Write-Output $hierOut
# check-hierarchy reports per-gate status on a GATE-STATUS line; read it directly.
$statusLine = @($hierOut | Where-Object { $_ -like "GATE-STATUS*" }) | Select-Object -First 1
if ($hierCode -eq 2 -or -not $statusLine) {
    $results["G-H3"] = 2; $results["G-H5"] = 2; $results["G-H6"] = 2
} else {
    $results["G-H3"] = if ($statusLine -match "G-H3=pass") { 0 } else { 1 }
    $results["G-H5"] = if ($statusLine -match "G-H5=pass") { 0 } else { 1 }
    $results["G-H6"] = if ($statusLine -match "G-H6=pass") { 0 } else { 1 }
}

# Any unreadable ledger is exit 2 from either check; surface it as unreadable.
$codes = @($results.Values)
if ($codes -contains 2) {
    Write-Output "03b gates - ledger unreadable; no gate result is valid."
    exit 2
}

$failed = @($results.Keys | Where-Object { $results[$_] -ne 0 })

Write-Output ""
Write-Output "03b mechanical gates:"
foreach ($g in $results.Keys) {
    $state = if ($results[$g] -eq 0) { "pass" } else { "FAIL" }
    Write-Output ("  {0,-5} {1}" -f $g, $state)
}
Write-Output "  G-H1  NOT CHECKED here (order; prose-only)"
Write-Output "  G-H4  NOT CHECKED here (editorial-node guards; prose-only)"

if ($failed.Count -eq 0) {
    Write-Output ""
    Write-Output "Mechanical gates pass. This is NOT full 03b clearance: G-H1 and G-H4 remain manual."
    exit 0
} else {
    Write-Output ""
    Write-Output ("03b gates FAILED: " + ($failed -join ", ") + ". Do not advance the stage.")
    exit 1
}
