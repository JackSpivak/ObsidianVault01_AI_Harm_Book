# SessionStart hook: report idea notes waiting to be filed by bookmark-index-maintainer.
# Prints one line when notes are marked "bookmark: ready" (or legacy "unfiled"); prints nothing otherwise.
$root = Join-Path $PSScriptRoot "..\.."
$skip = '\\(\.obsidian|\.git|\.trash|copilot|Templates|FileClasses)\\'
$ready = @()
$drafts = 0
Get-ChildItem -LiteralPath $root -Recurse -Filter *.md -File | Where-Object { $_.FullName -notmatch $skip } | ForEach-Object {
    $head = Get-Content -LiteralPath $_.FullName -TotalCount 15 -Encoding UTF8
    if ($head -match '^bookmark:\s*(ready|unfiled)\s*$') { $ready += $_.BaseName }
    elseif ($head -match '^bookmark:\s*draft\s*$') { $drafts++ }
}
if ($ready.Count -gt 0) {
    "Bookmark inbox: $($ready.Count) note(s) ready to file ($($ready -join '; ')); $drafts draft(s) left alone. Mention this once and offer a sweep (bookmark-index-maintainer); don't file without approval."
}

# Kind-marker validator: prints only on violations, silent otherwise.
# (1) A note marked kind_status: confirmed must carry a Confirmation section with a quote.
# (2) A kind value must be one of the four allowed values.
$allowedKinds = @('ontology','book','core-compass','method')
$unrecorded = @()
$badKind = @()
Get-ChildItem -LiteralPath $root -Recurse -Filter *.md -File | Where-Object { $_.FullName -notmatch $skip } | ForEach-Object {
    $text = Get-Content -LiteralPath $_.FullName -Raw -Encoding UTF8
    if ($text -notmatch '(?m)^---') { return }
    $fm = if ($text -match '(?s)^---\r?\n(.*?)\r?\n---') { $matches[1] } else { '' }
    $status = if ($fm -match '(?m)^kind_status:\s*(\S+)') { $matches[1] } else { '' }
    $kind   = if ($fm -match '(?m)^kind:\s*(\S+)') { $matches[1] } else { '' }
    if ($status -eq 'confirmed' -and $text -notmatch '(?m)^##\s+Confirmation') { $unrecorded += $_.BaseName }
    if ($kind -ne '' -and $allowedKinds -notcontains $kind) { $badKind += "$($_.BaseName) ($kind)" }
}
if ($unrecorded.Count -gt 0) {
    "Kind validator: $($unrecorded.Count) confirmed note(s) have no Confirmation record ($($unrecorded -join '; ')). Report to the author; do not treat them as confirmed."
}
if ($badKind.Count -gt 0) {
    "Kind validator: $($badKind.Count) note(s) have a kind outside the four allowed values ($($badKind -join '; '))."
}
