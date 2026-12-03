<#
  VAULT MIGRATION - REHEARSAL (READ ONLY)

  Companion to:
    00_Admin_and_Decisions/Architecture_Master_Plan - Engine and Writers Room Separation.md

  This script moves nothing, renames nothing, edits no note and creates no
  folder. It checks that the vault still matches the approved plan, prints
  what the real run would do, and writes _Migration_Rehearsal_Report.txt at
  the vault root.

  Run it through "CHECK - Migration Rehearsal.cmd" or the Desktop shortcut.
  Never run this by double-clicking the .ps1 itself (Windows opens Notepad).
#>

$ErrorActionPreference = 'Stop'
$vault = $PSScriptRoot
if (-not $vault) { $vault = (Get-Location).Path }
Set-Location $vault

$script:Fails = 0
$script:Warns = 0
$script:Lines = New-Object System.Collections.Generic.List[string]

function Write-Line {
    param([string]$Tag, [string]$Text, [string]$Color)
    $line = '[{0}] {1}' -f $Tag.PadRight(5), $Text
    Write-Host $line -ForegroundColor $Color
    $script:Lines.Add($line)
}
function Pass { param([string]$Text) Write-Line 'PASS' $Text 'Green' }
function Note { param([string]$Text) Write-Line 'INFO' $Text 'Gray' }
function Warn {
    param([string]$Text)
    $script:Warns++
    Write-Line 'WARN' $Text 'Yellow'
}
function Fail {
    param([string]$Text)
    $script:Fails++
    Write-Line 'FAIL' $Text 'Red'
}
function Section {
    param([string]$Text)
    Write-Host ''
    Write-Host ('-- ' + $Text) -ForegroundColor Cyan
    $script:Lines.Add('')
    $script:Lines.Add('-- ' + $Text)
}
function Get-FolderSignature {
    param([string]$Path, [object[]]$Files)
    $parts = $Files | Sort-Object Name | ForEach-Object { $_.Name + '|' + $_.Length }
    $text = [string]::Join("`n", $parts)
    $sha = [System.Security.Cryptography.SHA256]::Create()
    try {
        $bytes = $sha.ComputeHash([System.Text.Encoding]::UTF8.GetBytes($text))
    }
    finally { $sha.Dispose() }
    return (-join ($bytes[0..5] | ForEach-Object { $_.ToString('x2') }))
}

try { Clear-Host } catch { }

$banner = @(
    '=============================================',
    ' VAULT MIGRATION - REHEARSAL (READ ONLY)',
    ' Nothing is moved, renamed or edited.',
    '=============================================',
    (' Vault: ' + $vault),
    (' When:  ' + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'))
)
foreach ($b in $banner) {
    Write-Host $b -ForegroundColor Cyan
    $script:Lines.Add($b)
}

Section '0. Vault root'
if ((Test-Path -LiteralPath '.obsidian') -and (Test-Path -LiteralPath 'CLAUDE.md')) {
    Pass 'Recognised the vault root (.obsidian and CLAUDE.md found)'
} else {
    Fail 'Not a vault root: .obsidian or CLAUDE.md is missing. Use the shortcut; do not copy the script elsewhere.'
}

if ($script:Fails -gt 0) {
    Section 'Result'
    Write-Host 'ABORTED - wrong folder. Nothing was moved.' -ForegroundColor Red
    $script:Lines.Add('ABORTED - wrong folder. Nothing was moved.')
    $out = Join-Path $vault '_Migration_Rehearsal_Report.txt'
    $script:Lines | Set-Content -LiteralPath $out -Encoding UTF8
    Write-Host ('Report written: ' + $out)
    exit 1
}

Section '1. Source folders (what the plan expects to find)'
$expected = [ordered]@{
    '02_Ideas Topics Concepts\Harm Ontology'                                  = 37
    '02_Ideas Topics Concepts\Harm Ontology\Harm Ontology v0.03.01'           = 13
    '02_Ideas Topics Concepts\Harm Ontology\ontology'                         = 9
    '02_Ideas Topics Concepts\Harm Ontology\ontology\scripts'                 = 7
    '02_Ideas Topics Concepts\Harm Ontology\ontology\tests'                   = 2
    '02_Ideas Topics Concepts\Harm Ontology\ontology\tests\nonce'             = 13
    '02_Ideas Topics Concepts\Harm Ontology\ontology\tests\three_layer_mini'  = 6
    '02_Ideas Topics Concepts\Harm Ontology\ontology\tests\editor_first_mini' = 3
    '02_Ideas Topics Concepts\Harm Ontology\Perspective Scopes'               = 9
}

$plannedFiles = 0
$plannedBytes = 0
$allNames = New-Object System.Collections.Generic.List[string]

foreach ($rel in $expected.Keys) {
    $want = $expected[$rel]
    if (-not (Test-Path -LiteralPath $rel)) {
        Fail ('Missing folder: ' + $rel)
        continue
    }
    $files = @(Get-ChildItem -LiteralPath $rel -File -Force | Where-Object { $_.Name -ne '__pycache__' })
    $n = $files.Count
    $bytes = ($files | Measure-Object -Property Length -Sum).Sum
    if ($null -eq $bytes) { $bytes = 0 }
    $sig = Get-FolderSignature -Path $rel -Files $files
    $plannedFiles += $n
    $plannedBytes += $bytes
    foreach ($f in $files) { $allNames.Add($f.Name) }

    $label = $rel -replace '^02_Ideas Topics Concepts\\', ''
    $size = '{0,8:N0} KB' -f ($bytes / 1kb)
    $text = '{0}  {1,3}/{2,-3} files {3}  fp {4}' -f $label.PadRight(58), $n, $want, $size, $sig
    if ($n -eq $want) {
        Pass $text
    } else {
        Fail ($text + '  << count changed since planning')
    }
}

Section '2. Filename collisions'
$dups = @($allNames | Group-Object | Where-Object { $_.Count -gt 1 })
if ($dups.Count -eq 0) {
    Pass 'No filename appears in two source folders, so no move can overwrite another'
} else {
    $names = ($dups | ForEach-Object { $_.Name + ' x' + $_.Count }) -join ', '
    Note ($dups.Count.ToString() + ' filename(s) occur in more than one source folder: ' + $names)
    Note 'Fine as long as each lands in a different target folder; the manifest will prove it.'
}

Section '3. Critical files named in the plan'
$critical = @(
    'Interdisciplinary Harm Ontology.ttl',
    'Interdisciplinary_Harm_Ontology_Compendium.md',
    'Process Working with AI LLM - Problems and Fixes.md',
    '02_Ideas Topics Concepts\Harm Ontology\_Harm Ontology Bookmark Index.md',
    '02_Ideas Topics Concepts\Harm Ontology\_Harm Ontology v0.03.1 Bookmark Index.md',
    '02_Ideas Topics Concepts\Harm Ontology\Harm Ontology v0.03.01\_Harm Ontology v0.03.01 Bookmark Index.md',
    '02_Ideas Topics Concepts\Harm Ontology\Harm Ontology v0.03.01\Harm Ontology v0.03.01 Draft Model.md',
    '02_Ideas Topics Concepts\Harm Ontology\Harm Ontology v0.03.01\*Feature Roadmap and Change Ledger.md',
    '02_Ideas Topics Concepts\Harm Ontology\Harm Ontology v0.03.01\Harm Ontology v0.03.01 Design Notes - Harmfulness, Imagined Harm and Causal Chains.md',
    '02_Ideas Topics Concepts\Harm Ontology\Harm Ontology v0.03.01\Harm Ontology v0.03.01 Design Guide - Vision, Principles, Commitments, Rationale.md',
    '02_Ideas Topics Concepts\Harm Ontology\ontology\Interdisciplinary Harm Ontology v1.ttl',
    '02_Ideas Topics Concepts\Harm Ontology\ontology\Harm Ontology Migration Plan.md',
    '02_Ideas Topics Concepts\Harm Ontology\ontology\Harm Ontology Crosswalk - Pilot Meta-Category V.md',
    '02_Ideas Topics Concepts\Harm Ontology\ontology\scripts\inventory.py',
    '02_Ideas Topics Concepts\Harm Ontology\ontology\scripts\validate_ttl.py',
    '02_Ideas Topics Concepts\Harm Ontology\ontology\scripts\inventory_v1_v2a.csv',
    '02_Ideas Topics Concepts\Harm Ontology\ontology\tests\nonce\KEY - do not load for the test.csv',
    '02_Ideas Topics Concepts\Harm Ontology\ontology\tests\nonce\Interdisciplinary Harm Ontology v1 - NONCE A (names coded, narrative kept).ttl',
    '02_Ideas Topics Concepts\Harm Ontology\HO-000 Harm as Perspective-Relative Assessment.md',
    '02_Ideas Topics Concepts\Harm Ontology\HO-002 Ontology Stress-Test Suite.md',
    '02_Ideas Topics Concepts\Harm Ontology\PerspectiveStructure 0.01.md',
    '02_Ideas Topics Concepts\Harm Ontology\PerspectiveStructure Proposal Draft 3.1.md',
    '02_Ideas Topics Concepts\Harm Ontology\Harm Ontology v3 Design Notes - Assessment Architecture and Core Realizations.md'
)
$missing = @($critical | Where-Object { -not (Test-Path -Path $_) })
if ($missing.Count -eq 0) {
    Pass ('All ' + $critical.Count + ' critical files present')
} else {
    Fail (($critical.Count - $missing.Count).ToString() + ' of ' + $critical.Count + ' critical files present')
    foreach ($m in $missing) { Fail ('Missing: ' + $m) }
}

Section '4. Target folders (must not exist yet)'
$targets = @(
    '01_Harm_Ontology_Engine',
    '01_Harm_Ontology_Engine\v0.01.00',
    '01_Harm_Ontology_Engine\v0.03.01',
    '02_Book_Development',
    '03_Ideas_and_Inquiries',
    '04_Resources'
)
$existing = @($targets | Where-Object { Test-Path -LiteralPath $_ })
if ($existing.Count -eq 0) {
    Pass 'None of the new tier folders exist yet, so nothing can collide'
} else {
    foreach ($e in $existing) { Warn ('Already exists: ' + $e + ' - the real run would merge into it') }
}

Section '5. Git (the rollback point)'
$head = $null
try { $head = (git rev-parse --short HEAD 2>$null) } catch { $head = $null }
if ($head) {
    $branch = (git rev-parse --abbrev-ref HEAD 2>$null)
    Pass ('Repository on ' + $branch + ' at ' + $head)
    $dirty = @(git status --porcelain 2>$null | Where-Object { $_ -ne '' })
    if ($dirty.Count -eq 0) {
        Pass 'Working tree clean'
    } else {
        Warn ($dirty.Count.ToString() + ' uncommitted change(s); the real run takes its own checkpoint commit first')
    }
} else {
    Warn 'No git repository detected at the vault root; rollback would have no checkpoint'
}

Section '6. What the real run would do'
Note 'Move 119 files per the manifest: 99 from the nine engine folders, 16 from the Writers Room, 4 other vault-root files'
Note 'Delete 3: the absorbed v0.03.1 index stub, the Writers Room .gitkeep, and the junk agent import once confirmed'
Note ('Source size: ' + ('{0:N1} MB' -f ($plannedBytes / 1mb)) + ' (engine folders only)')
Note 'Create 01_Harm_Ontology_Engine (v0.01.00, v0.03.01, shared folders)'
Note 'Create 02_Book_Development, 03_Ideas_and_Inquiries, 04_Resources'
Note 'Rename 8 notes; the old names stay as aliases so existing links resolve'
Note 'Take one checkpoint commit and record its hash in the execution log'

Section '7. Relocation manifest'
$manifestCsv = Join-Path $vault '_Migration_Manifest.csv'
if (-not (Test-Path -LiteralPath $manifestCsv)) {
    Warn 'No _Migration_Manifest.csv yet; run _Build_Manifest.ps1 to generate it'
} else {
    $m = @(Import-Csv -LiteralPath $manifestCsv)
    $moves = @($m | Where-Object { $_.Action -ne 'Delete' })
    $deletes = @($m | Where-Object { $_.Action -eq 'Delete' })
    $note = '{0} rows: {1} moves, {2} deletes' -f $m.Count, $moves.Count, $deletes.Count
    if ($m.Count -eq 122 -and $moves.Count -eq 119) {
        Pass ($note + ' (matches the approved manifest)')
    } else {
        Warn ($note + ' - approved manifest was 122 rows / 119 moves; regenerate and re-approve if this changed on purpose')
    }

    $gone = @($moves | Where-Object { -not (Test-Path -LiteralPath $_.Source) })
    if ($gone.Count -eq 0) {
        Pass 'Every manifest source file still exists'
    } else {
        Fail ($gone.Count.ToString() + ' manifest source(s) have disappeared: ' + (($gone | ForEach-Object { Split-Path $_.Source -Leaf }) -join ', '))
    }

    $destFolders = @($moves | ForEach-Object { $_.Destination } | Sort-Object -Unique)
    $taken = @($destFolders | Where-Object { Test-Path -LiteralPath $_ })
    if ($taken.Count -eq 0) {
        Pass ('None of the ' + $destFolders.Count + ' destination folders exists yet')
    } else {
        foreach ($t in $taken) { Warn ('Destination already exists: ' + $t + ' - the real run would merge into it') }
    }

    $csvTime = (Get-Item -LiteralPath $manifestCsv).LastWriteTime
    $newer = @(Get-ChildItem -Path '02_Ideas Topics Concepts\Harm Ontology' -Recurse -File |
        Where-Object { $_.LastWriteTime -gt $csvTime })
    if ($newer.Count -eq 0) {
        Pass ('Manifest is newer than every source file (built ' + $csvTime.ToString('HH:mm') + ')')
    } else {
        Warn ($newer.Count.ToString() + ' file(s) changed after the manifest was built; regenerate it so the row count and notes stay true')
    }
}

Section 'Result'
if ($script:Fails -eq 0) {
    $verdict = 'READY - 0 failures, ' + $script:Warns + ' warning(s). Nothing was moved.'
    Write-Host $verdict -ForegroundColor Green
} else {
    $verdict = 'NOT READY - ' + $script:Fails + ' failure(s), ' + $script:Warns + ' warning(s). Nothing was moved.'
    Write-Host $verdict -ForegroundColor Red
}
$script:Lines.Add('')
$script:Lines.Add($verdict)

$reportPath = Join-Path $vault '_Migration_Rehearsal_Report.txt'
$script:Lines | Set-Content -LiteralPath $reportPath -Encoding UTF8
Write-Host ''
Write-Host ('Report written: ' + $reportPath)

if ($script:Fails -gt 0) { exit 1 }
exit 0
