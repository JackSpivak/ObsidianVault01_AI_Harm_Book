<#
.SYNOPSIS
    Gates G-H3 (placement), G-H5 (parent citation), G-H6 (acyclic/resolving) for 03b-hierarchy (v5).

.DESCRIPTION
    Reads a pipeline ledger and checks the concept graph only:
      G-H3  every concept is either placed (non-empty broader_ids) or top-level
            with a non-empty top_concept_justification.
      G-H5  every parent (a concept named by another concept's broader_ids)
            has a source_member_id resolving to ledger.roster[].id and a
            non-empty source_text. (v5: 1B editorial-node exemption removed.)
      G-H6  every broader_ids entry resolves to an existing concept id, and the
            broader relation has no cycle (a self-loop counts as a cycle).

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
    Write-Output ("G-H3/G-H5/G-H6 - cannot read ledger: " + $_.Exception.Message)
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
            } elseif ($ns -eq 0) {
                $stack.Push(@($next, 0))
            }
        } else {
            $state[$node] = 2
        }
    }
}

# G-H5: every parent cites a council member and a text.
$rosterIds = @{}
foreach ($m in (Get-Array $ledger "roster")) {
    $mid = [string]$m.id
    if (-not [string]::IsNullOrWhiteSpace($mid)) { $rosterIds[$mid] = $true }
}

$hasChildren = @{}
foreach ($id in $parents.Keys) {
    foreach ($p in @($parents[$id])) { $hasChildren[[string]$p] = $true }
}

foreach ($id in ($hasChildren.Keys | Sort-Object)) {
    $c = $byId[$id]
    $member = if ($c.PSObject.Properties.Name -contains "source_member_id") { [string]$c.source_member_id } else { "" }
    if ([string]::IsNullOrWhiteSpace($member)) {
        $failures.Add("G-H5: parent '$id' has no source_member_id, so its grouping is uncited")
    } elseif (-not $rosterIds.ContainsKey($member)) {
        $failures.Add("G-H5: parent '$id' cites source_member_id '$member', which is not in ledger.roster")
    }

    $text = if ($c.PSObject.Properties.Name -contains "source_text") { [string]$c.source_text } else { "" }
    if ([string]::IsNullOrWhiteSpace($text)) {
        $failures.Add("G-H5: parent '$id' has no source_text naming the grouping")
    }
}

$h3 = @($failures | Where-Object { $_ -like "G-H3:*" }).Count
$h5 = @($failures | Where-Object { $_ -like "G-H5:*" }).Count
$h6 = @($failures | Where-Object { $_ -like "G-H6:*" }).Count
$h3State = if ($h3 -eq 0) { "pass" } else { "FAIL" }
$h5State = if ($h5 -eq 0) { "pass" } else { "FAIL" }
$h6State = if ($h6 -eq 0) { "pass" } else { "FAIL" }

if ($failures.Count -eq 0) {
    $placed = @($byId.Keys | Where-Object { @($parents[$_]).Count -gt 0 }).Count
    Write-Output ("G-H3/G-H5/G-H6 - pass: " + $byId.Count + " concept(s), " + $placed + " placed, " + $hasChildren.Count + " parent(s) cited and resolving, " + ($byId.Count - $placed) + " top-level with justification, graph acyclic")
    Write-Output "GATE-STATUS G-H3=pass G-H5=pass G-H6=pass"
    exit 0
} else {
    Write-Output ("G-H3/G-H5/G-H6 - FAIL: " + $failures.Count + " problem(s)")
    foreach ($f in $failures) { Write-Output ("  - " + $f) }
    Write-Output ("GATE-STATUS G-H3=" + $h3State + " G-H5=" + $h5State + " G-H6=" + $h6State)
    exit 1
}
