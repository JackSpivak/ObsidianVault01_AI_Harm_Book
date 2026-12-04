# SessionStart hook. Two jobs, both silent unless there is something to report.
# (1) Idea notes waiting to be filed by bookmark-index-maintainer.
# (2) Kind confirmations, per the two routes in 00_Admin_and_Decisions/FileClasses/Idea.md:
#     route 1 a per-note instruction, route 2 a classify table in 00_Admin_and_Decisions/Classify_Tables/.

$root = Join-Path $PSScriptRoot "..\.."
$skip = '\\(\.obsidian|\.git|\.trash|copilot|Templates|FileClasses)\\'
$allowedKinds = @('ontology', 'book', 'core-compass', 'method')
$tableDir = Join-Path $root "00_Admin_and_Decisions\Classify_Tables"

function Get-Field($frontmatter, $key) {
    if ($frontmatter -match "(?m)^$key\s*:\s*(.*)$") { return $Matches[1].Trim().Trim('"') }
    return ''
}

function Get-RosterHash($artifactText) {
    if ($artifactText -notmatch '(?s)```roster\r?\n(.*?)\r?\n```') { return $null }
    $lines = $Matches[1] -split "\r?\n" | Where-Object { $_ -ne '' }
    $join = ($lines -join "`n")
    $bytes = [System.Text.Encoding]::UTF8.GetBytes($join)
    $sha = [System.Security.Cryptography.SHA256]::Create()
    $hex = ($sha.ComputeHash($bytes) | ForEach-Object { $_.ToString("x2") }) -join ''
    return @{ Hash = $hex.Substring(0, 12); Rows = $lines }
}

# --- (1) filing inbox -------------------------------------------------------
$ready = @()
$drafts = 0
$notes = @()
$files = Get-ChildItem -LiteralPath $root -Recurse -Filter *.md -File | Where-Object { $_.FullName -notmatch $skip }

foreach ($file in $files) {
    $head = Get-Content -LiteralPath $file.FullName -TotalCount 25 -Encoding UTF8
    if ($head -match '^bookmark:\s*(ready|unfiled)\s*$') { $ready += $file.BaseName }
    elseif ($head -match '^bookmark:\s*draft\s*$') { $drafts++ }
    if ($head -match '^kind_status:') { $notes += $file }
}

if ($ready.Count -gt 0) {
    "Bookmark inbox: $($ready.Count) note(s) ready to file ($($ready -join '; ')); $drafts draft(s) left alone. Mention this once and offer a sweep (bookmark-index-maintainer); don't file without approval."
}

# --- (2) kind confirmations -------------------------------------------------
# Table artifacts first: load, verify hash, expose roster.
$tables = @{}
if (Test-Path -LiteralPath $tableDir) {
    foreach ($file in Get-ChildItem -LiteralPath $tableDir -Filter '*.md' -File) {
        $text = Get-Content -LiteralPath $file.FullName -Raw -Encoding UTF8
        if ($text -notmatch '(?s)^---\r?\n(.*?)\r?\n---') { continue }
        $fm = $Matches[1]
        $id = Get-Field $fm 'table_id'
        if (-not $id) { continue }
        $entry = @{ Path = $file.FullName; Status = (Get-Field $fm 'status'); Declared = (Get-Field $fm 'hash'); Roster = @{}; Ok = $true }
        $declared = $entry.Declared -replace '^sha256:', ''
        $computed = Get-RosterHash $text
        if ($null -eq $computed) { $entry.Ok = $false }
        elseif ($computed.Hash -ne $declared) { $entry.Ok = $false }
        else {
            foreach ($line in $computed.Rows) {
                $parts = $line -split '\|', 2
                if ($parts.Count -eq 2) { $entry.Roster[$parts[0].Trim()] = $parts[1].Trim() }
            }
        }
        $tables[$id] = $entry
        if (-not $entry.Ok) {
            "Kind validator: classify table $id does not match its declared hash ($($entry.Declared)); treat it as superseded and reissue. Do not confirm from it."
        }
    }
}

$unrecorded = @()
$badKind = @()
$badSource = @()
$stale = @()

foreach ($file in $notes) {
    $text = Get-Content -LiteralPath $file.FullName -Raw -Encoding UTF8
    if ($text -notmatch '(?s)^---\r?\n(.*?)\r?\n---') { continue }
    $fm = $Matches[1]
    $status = Get-Field $fm 'kind_status'
    $kind = Get-Field $fm 'kind'
    $source = Get-Field $fm 'confirmation_source'

    if ($kind -ne '' -and $allowedKinds -notcontains $kind) { $badKind += "$($file.BaseName) ($kind)" }
    if ($status -ne 'confirmed') { continue }

    # A confirmed note needs a Confirmation section and a non-empty quote.
    $hasSection = $text -match '(?m)^##\s+Confirmation'
    $quote = ''
    if ($text -match '(?m)^\s*-\s*\*\*Author''s words:\*\*\s*(.*)$') { $quote = $Matches[1].Trim().Trim('"').Trim() }
    if (-not $hasSection -or $quote -eq '' -or $quote -eq '-') { $unrecorded += $file.BaseName; continue }

    # A roster keys on the note's filename at confirmation time. Filing renames the
    # file, so a confirmed note records that filename in confirmation_row. Fall back
    # to the current basename, then to any alias, for records made before the field.
    $rowKey = Get-Field $fm 'confirmation_row'
    if ($rowKey -eq '') { $rowKey = $file.BaseName }

    if ($source -match '^CT-') {
        if (-not $tables.ContainsKey($source)) { $badSource += "$($file.BaseName) -> $source (artifact missing)"; continue }
        $table = $tables[$source]
        if ($table.Status -ne 'confirmed') { $badSource += "$($file.BaseName) -> $source (table is '$($table.Status)', not confirmed)"; continue }
        if (-not $table.Roster.ContainsKey($rowKey)) {
            $aliasLines = @()
            if ($fm -match '(?ms)^aliases:[ \t]*\r?\n((?:[ \t]+-[ \t]*.*(?:\r?\n|$))*)') {
                $aliasLines = ($Matches[1] -split "\r?\n" | ForEach-Object { ($_ -replace '^[ \t]+-[ \t]*', '').Trim() } | Where-Object { $_ -ne '' })
            }
            foreach ($a in $aliasLines) { if ($table.Roster.ContainsKey($a)) { $rowKey = $a; break } }
        }
        if (-not $table.Roster.ContainsKey($rowKey)) { $badSource += "$($file.BaseName) -> $source (row '$rowKey' absent from roster)"; continue }
        if ($table.Roster[$rowKey] -ne $kind) { $stale += "$($file.BaseName) (roster row '$rowKey' says $($table.Roster[$rowKey]), note says $kind)" }
    }
    elseif ($source -ne '' -and $source -ne 'per-note') {
        $badSource += "$($file.BaseName) -> '$source' (unknown route)"
    }
}

if ($unrecorded.Count -gt 0) {
    "Kind validator: $($unrecorded.Count) confirmed note(s) have no usable Confirmation record - a section plus a non-empty verbatim quote ($($unrecorded -join '; ')). Report to the author; do not treat them as confirmed, and do not write a quote for them."
}
if ($badKind.Count -gt 0) {
    "Kind validator: $($badKind.Count) note(s) have a kind outside the four allowed values ($($badKind -join '; '))."
}
if ($badSource.Count -gt 0) {
    "Kind validator: $($badSource.Count) confirmed note(s) cite a confirmation source that does not hold ($($badSource -join '; ')). Report to the author."
}
if ($stale.Count -gt 0) {
    "Kind validator: $($stale.Count) note(s) drifted from the table that confirmed them ($($stale -join '; ')). The confirmation is stale: revert them to provisional and reissue the table."
}
