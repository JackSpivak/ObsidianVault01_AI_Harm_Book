<#
.SYNOPSIS
    Gates G-H3 (placement) and G-H6 (acyclic and resolving) for 03b-hierarchy.

.DESCRIPTION
    Reads a pipeline ledger and checks the concept graph only:
      G-H3  every concept is either placed (non-empty broader_ids) or top-level
            with a non-empty top_concept_justification.
      G-H6  every broader_ids entry resolves to an existing concept id, and the
            broader relation has no cycle (a self-loop counts as a cycle).

    It does not judge whether a parent is correct. That is a placement question.
    Exit 0 = pass, 1 = fail, 2 = unreadable ledger.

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
    Write-Output ("G-H3/G-H6 - cannot read ledger: " + $_.Exception.Message)
    exit 2
}

function Get-Array($obj, [string]$name) {
    if ($obj.PSObject.Properties.Name -contains $name -and $null -ne $obj.$name) {
        return , @($obj.$name)
    }
    return , @()
}

$failures = New-Object System.Collections.Generic.List[string]
$concepts = Get-Array $ledger "concepts"

# Index concepts by id.
$byId = @{}
foreach ($c in $concepts) {
    $id = [string]$c.id
    if ([string]::IsNullOrWhiteSpace($id)) { $failures.Add("a concept has no id"); continue }
    if ($byId.ContainsKey($id)) { $failures.Add("concept id '$id' appears more than once") ; continue }
    $byId[$id] = $c
}

# Parent map from broader_ids.
$parents = @{}
foreach ($id in $byId.Keys) {
    $parents[$id] = @()
    $c = $byId[$id]
    foreach ($p in (Get-Array $c "broader_ids")) {
        $parentId = [string]$p
        if (-not $byId.ContainsKey($parentId)) {
            # G-H6: dangling parent reference.
            $failures.Add("G-H6: '$id' broader_ids names '$parentId', which is not a concept")
        } else {
            $parents[$id] += $parentId
        }
    }
}

# G-H3: every concept placed or justified top-level.
foreach ($id in ($byId.Keys | Sort-Object)) {
    $c = $byId[$id]
    $hasParent = (Get-Array $c "broader_ids").Count -gt 0
    if (-not $hasParent) {
        $just = [string]$c.top_concept_justification
        if ([string]::IsNullOrWhiteSpace($just)) {
            $failures.Add("G-H3: '$id' is top-level with no top_concept_justification (unplaced and unexplained)")
        }
    }
}

# G-H6: cycle detection on broader relation (iterative DFS, colour marking).
$state = @{}   # 0/absent = unvisited, 1 = on stack, 2 = done
$cycleReported = $false
foreach ($start in ($byId.Keys | Sort-Object)) {
    if ($state.ContainsKey($start) -and $state[$start] -eq 2) { continue }
    $stack = New-Object System.Collections.Generic.Stack[object]
    $stack.Push(@($start, 0))
    while ($stack.Count -gt 0) {
        $top = $stack.Pop()
        $node = [string]$top[0]
        $idx = [int]$top[1]
        if ($idx -eq 0) { $state[$node] = 1 }
        $plist = @($parents[$node])
        if ($idx -lt $plist.Count) {
            $stack.Push(@($node, ($idx + 1)))
            $next = $plist[$idx]
            $ns = if ($state.ContainsKey($next)) { $state[$next] } else { 0 }
            if ($ns -eq 1) {
                $failures.Add("G-H6: cycle in broader relation through '$node' -> '$next'")
                $cycleReported = $true
            } elseif ($ns -eq 0) {
                $stack.Push(@($next, 0))
            }
        } else {
            $state[$node] = 2
        }
    }
}

# Per-gate status is emitted as explicit lines the runner reads, not encoded in the exit code.
# Exit code: 0 = all pass, 1 = at least one of G-H3/G-H6 failed, 2 = unreadable ledger.
$h3 = @($failures | Where-Object { $_ -like "G-H3:*" }).Count
$h6 = @($failures | Where-Object { $_ -like "G-H6:*" }).Count
$h3State = if ($h3 -eq 0) { "pass" } else { "FAIL" }
$h6State = if ($h6 -eq 0) { "pass" } else { "FAIL" }

if ($failures.Count -eq 0) {
    $placed = @($byId.Keys | Where-Object { @($parents[$_]).Count -gt 0 }).Count
    Write-Output ("G-H3/G-H6 - pass: " + $byId.Count + " concept(s), " + $placed + " placed, " + ($byId.Count - $placed) + " top-level with justification, graph acyclic and resolving")
    Write-Output "GATE-STATUS G-H3=pass G-H6=pass"
    exit 0
} else {
    Write-Output ("G-H3/G-H6 - FAIL: " + $failures.Count + " problem(s)")
    foreach ($f in $failures) { Write-Output ("  - " + $f) }
    Write-Output ("GATE-STATUS G-H3=" + $h3State + " G-H6=" + $h6State)
    exit 1
}
