<#
.SYNOPSIS
    Gate G-H2 for 03b-hierarchy: every candidate parent hint is accounted for.

.DESCRIPTION
    Reads a pipeline ledger and checks hint accounting only:
      1. Every hint_id in raw_inventory[].candidate_parent_hints is either
         (a) present in some concept's origin_hint_ids, or
         (b) present in hint_rejections[] with a non-empty reason.
      2. No origin_hint_ids entry dangles: each must name a hint_id that exists
         in raw_inventory.
      3. No hint_id appears twice in the hint register.

    It does not judge whether a hint was a good one. That is a placement question
    for 03b. Exit 0 = pass, 1 = fail, 2 = unreadable ledger.

.PARAMETER LedgerPath
    Path to <run_id>.ledger.json.
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$LedgerPath
)

$ErrorActionPreference = "Stop"

try {
    $ledger = Get-Content -LiteralPath $LedgerPath -Raw | ConvertFrom-Json
} catch {
    Write-Output ("G-H2 - cannot read ledger: " + $_.Exception.Message)
    exit 2
}

function Get-Array($obj, [string]$name) {
    if ($obj.PSObject.Properties.Name -contains $name -and $null -ne $obj.$name) {
        return , @($obj.$name)
    }
    return , @()
}

$failures = New-Object System.Collections.Generic.List[string]

# 1. Build the hint register from raw inventory.
$register = @{}
$inventory = Get-Array $ledger "raw_inventory"
foreach ($item in $inventory) {
    foreach ($h in (Get-Array $item "candidate_parent_hints")) {
        $id = [string]$h.hint_id
        if ([string]::IsNullOrWhiteSpace($id)) {
            $failures.Add("hint on inventory item '$($item.inventory_id)' has no hint_id")
            continue
        }
        if ($register.ContainsKey($id)) {
            $failures.Add("hint_id '$id' appears more than once in the register")
        } else {
            $register[$id] = $item.inventory_id
        }

        # Verbatim check (Decision 3B amendment 2): basis must equal the stored quote record.
        # Compared against the stored record captured at stage 02, not deliberation turn text.
        $qr = $h.quote_record
        if ($null -eq $qr) {
            $failures.Add("hint '$id': no quote_record stored at capture, so the verbatim check cannot run")
            continue
        }
        $norm = { param($s) (([string]$s) -replace '\s+', ' ').Trim() }
        $basisNorm = & $norm $h.basis
        $wordsNorm = & $norm $qr.words
        if ([string]::IsNullOrWhiteSpace($wordsNorm)) {
            $failures.Add("hint '$id': quote_record.words is empty")
        } elseif ($basisNorm -ne $wordsNorm) {
            $failures.Add("hint '$id': basis does not match its quote_record (not verbatim)")
        }
        if ([string]$qr.member_id -ne [string]$h.source_member_id) {
            $failures.Add("hint '$id': quote_record.member_id '$($qr.member_id)' does not match source_member_id '$($h.source_member_id)'")
        }
    }
}

# 2. Collect what the concepts and rejections account for.
$adopted = @{}
foreach ($c in (Get-Array $ledger "concepts")) {
    foreach ($hid in (Get-Array $c "origin_hint_ids")) {
        $key = [string]$hid
        if (-not $register.ContainsKey($key)) {
            $failures.Add("concept '$($c.id)' origin_hint_ids names '$key', which is not in raw_inventory (dangling trace)")
        } else {
            $adopted[$key] = $true
        }
    }
}

$rejected = @{}
foreach ($r in (Get-Array $ledger "hint_rejections")) {
    $key = [string]$r.hint_id
    if ([string]::IsNullOrWhiteSpace($r.reason)) {
        $failures.Add("hint_rejections entry '$key' has no reason")
        continue
    }
    if (-not $register.ContainsKey($key)) {
        $failures.Add("hint_rejections entry '$key' names a hint not in raw_inventory (dangling rejection)")
        continue
    }
    $rejected[$key] = $true
}

# 3. Every registered hint must be adopted or rejected.
$accounted = 0
foreach ($id in ($register.Keys | Sort-Object)) {
    $isAdopted = $adopted.ContainsKey($id)
    $isRejected = $rejected.ContainsKey($id)
    if ($isAdopted -or $isRejected) {
        $accounted++
    } else {
        $failures.Add("hint '$id' (on '$($register[$id])') is neither adopted nor rejected: silently ignored")
    }
}

if ($failures.Count -eq 0) {
    Write-Output ("G-H2 - pass: " + $register.Count + " hint(s), all accounted for (" + $adopted.Count + " adopted, " + $rejected.Count + " rejected)")
    exit 0
} else {
    Write-Output ("G-H2 - FAIL: " + $failures.Count + " problem(s) across " + $register.Count + " hint(s)")
    foreach ($f in $failures) { Write-Output ("  - " + $f) }
    exit 1
}
