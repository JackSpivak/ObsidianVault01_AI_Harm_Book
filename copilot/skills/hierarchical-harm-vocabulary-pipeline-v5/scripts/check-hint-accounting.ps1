<#
.SYNOPSIS
    RETIRED in v5 (hint channel removed by §9 / Decision 1B drop context).

.DESCRIPTION
    v5 replaces hint accounting (G-H2) with proposal/admission accounting
    (G-P2/G-A1) handled by check-proposals.ps1 and check-admission.ps1.
    This script is kept only as a clear tombstone so old invocations fail loudly.

.PARAMETER LedgerPath
    Path to <run_id>.ledger.json.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$LedgerPath
)
Write-Output "G-H2 - RETIRED in v5: hint accounting removed. Use scripts/check-proposals.ps1 and scripts/check-admission.ps1."
exit 2
