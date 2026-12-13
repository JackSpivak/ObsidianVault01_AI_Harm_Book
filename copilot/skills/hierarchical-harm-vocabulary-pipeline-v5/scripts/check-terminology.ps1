<#
  check-terminology.ps1 - the scoped terminology rule for v5.

  Scope: prose whose subject is HarmCategory or skos:Concept vocabulary.
  Reads a fixed list, not a tree:
    SKILL.md, modules/02-domain-enumerator.md, modules/02b-deliberator.md,
    modules/03-perspective-iterator.md, modules/03a-critic.md,
    modules/03b-hierarchy.md, modules/04-metadata-populator.md,
    modules/05-exporter.md

  Flags the standalone word "class" or "classes".
  Allowed on the same line:
    - "owl:Class"            (the one permitted referent)
    - "<!-- terminology-ok -->"  (a model-layer line, marked deliberately)
  Excluded: everything between "<!-- terminology-check:off -->" and
            "<!-- terminology-check:on -->", which is where the rule is stated.

  Identifiers are not flagged: a CamelCase or snake_case token has no word
  boundary at "class", so editorialUpperClass and
  editorial_upper_class_exemptions never match. The check governs prose.

  Exit: 0 clean, 1 hits, 2 unreadable file.
#>
[CmdletBinding()]
param(
    [string]$SkillRoot = ''
)

$ErrorActionPreference = 'Stop'

if (-not $SkillRoot) {
    $SkillRoot = Split-Path -Parent $PSScriptRoot
    if (-not $SkillRoot) { $SkillRoot = Split-Path -Parent (Split-Path -Parent $PSCommandPath) }
}

$files = @(
    'SKILL.md',
    'modules/02-domain-enumerator.md',
    'modules/02b-deliberator.md',
    'modules/03-perspective-iterator.md',
    'modules/03a-critic.md',
    'modules/03b-hierarchy.md',
    'modules/04-metadata-populator.md',
    'modules/05-exporter.md'
)

$pattern = [regex]'(?i)\bclass(es)?\b'
$hits = New-Object System.Collections.ArrayList
$missing = New-Object System.Collections.ArrayList

foreach ($rel in $files) {
    $path = Join-Path $SkillRoot $rel
    if (-not (Test-Path -LiteralPath $path)) { [void]$missing.Add($rel); continue }

    $lines = Get-Content -LiteralPath $path
    $inBlock = $false
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $line = [string]$lines[$i]

        if ($line -like '*terminology-check:off*') { $inBlock = $true; continue }
        if ($line -like '*terminology-check:on*')  { $inBlock = $false; continue }
        if ($inBlock) { continue }

        if ($line -like '*owl:Class*') { continue }
        if ($line -like '*terminology-ok*') { continue }

        if ($pattern.IsMatch($line)) {
            $text = $line.Trim()
            if ($text.Length -gt 160) { $text = $text.Substring(0, 157) + '...' }
            [void]$hits.Add([pscustomobject]@{ File = $rel; Line = $i + 1; Text = $text })
        }
    }
}

if ($missing.Count -gt 0) {
    Write-Output 'terminology - cannot read:'
    foreach ($m in $missing) { Write-Output ('  ' + $m) }
    exit 2
}

Write-Output ('terminology - ' + $files.Count + ' files, ' + $hits.Count + ' hit(s)')

if ($hits.Count -eq 0) {
    Write-Output 'PASS: no unflagged class in vocabulary prose.'
    exit 0
}

foreach ($h in $hits) {
    Write-Output ('  ' + $h.File + ':' + $h.Line + '  ' + $h.Text)
}
Write-Output 'FAIL: write HarmCategory, or broader/narrower/top HarmCategory. Reserve class for owl:Class.'
exit 1
