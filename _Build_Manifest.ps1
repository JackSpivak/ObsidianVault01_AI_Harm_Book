<#
  Builds the row-per-file relocation manifest for the vault migration.
  READ ONLY: moves nothing. Writes _Migration_Manifest.csv at the vault root.

  Scope: tables C, C3 and F of
    00_Admin_and_Decisions/Architecture_Master_Plan - Engine and Writers Room Separation.md
  plus the three decided vault-root files. Table B (_Unfiled Ideas, other topic
  folders) is not in scope: it is still unapproved.
#>

$ErrorActionPreference = 'Stop'
$vault = $PSScriptRoot
if (-not $vault) { $vault = (Get-Location).Path }
Set-Location $vault

$emdash = [char]0x2014
$srcHo   = '02_Ideas Topics Concepts\Harm Ontology'
$dstEng  = '01_Harm_Ontology_Engine'
$v1      = '01_Harm_Ontology_Engine\v0.01.00'
$v3      = '01_Harm_Ontology_Engine\v0.03.01'

$rows = New-Object System.Collections.Generic.List[object]
$unmapped = New-Object System.Collections.Generic.List[string]

function Add-Row {
    param(
        [string]$Source,
        [string]$Action,
        [string]$Destination,
        [string]$NewName = '',
        [string]$Status = 'Approved',
        [string]$Note = ''
    )
    $item = Get-Item -LiteralPath $Source -ErrorAction SilentlyContinue
    $relSource = $Source
    if ($item) { $relSource = $item.FullName.Substring($vault.Length + 1) }
    $rows.Add([pscustomobject]@{
        Source      = $relSource
        SizeBytes   = if ($item) { $item.Length } else { 0 }
        Action      = $Action
        Destination = $Destination
        NewName     = $NewName
        Status      = $Status
        Note        = $Note
    })
}

function Map-HoRoot {
    param([string]$path, [string]$name)

    if ($name -eq '_Harm Ontology Bookmark Index.md') {
        Add-Row $path 'Move' $dstEng '' 'Approved' 'Topic index: belongs at the engine root, stays maintained'
        return
    }
    if ($name -eq '_Harm Ontology v0.03.1 Bookmark Index.md') {
        Add-Row $path 'Delete' '' '' 'Approved' 'Redirect-only stub; alias carried by the v0.03.01 index'
        return
    }
    if ($name -eq 'Harm Ontology v3 Design Notes - Assessment Architecture and Core Realizations.md') {
        Add-Row $path 'Move+Rename' "$v3\00_Design_Notes" 'Harm Ontology v0.03.01 Design Notes - Part 1 - Assessment Architecture and Core Realizations.md' 'Approved' 'Rename set: Part 1'
        return
    }
    if ($name -eq 'Harm Ontology v3 Test Summary.md') {
        Add-Row $path 'Move' "$v3\06_Testing_and_Stress_Tests\02_Test_Results_and_Runlogs\_Legacy" '' 'Approved' 'v3-era legacy results'
        return
    }
    if ($name -like 'PerspectiveStructure 0.01*') {
        Add-Row $path 'Move+Rename' "$v3\03_Perspectives_and_Catalogs\PerspectiveStructure" 'PerspectiveStructure (original).md' 'Approved' 'Rename set; alias keeps PerspectiveStructure 0.01'
        return
    }
    if ($name -like 'PerspectiveStructure Proposal Draft 3.1*') {
        Add-Row $path 'Move+Rename' "$v3\03_Perspectives_and_Catalogs\PerspectiveStructure" 'PerspectiveStructure (revised).md' 'Approved' 'Rename set; aliases keep 3.1 and 0.02'
        return
    }
    if ($name -like 'v-0.01 *Council Review*') {
        Add-Row $path 'Move' "$v3\03_Perspectives_and_Catalogs\Council_Reviews" '' 'Approved' 'Dated review record; filename unchanged'
        return
    }
    if ($name -eq 'HO-II.d.3 Hub and Spoke Pattern.md') {
        Add-Row $path 'Move' "$v3\03_Perspectives_and_Catalogs" '' 'Approved' 'Perspective material, not the judging layer'
        return
    }
    if ($name -like 'HO-III.*') {
        Add-Row $path 'Move' "$v3\03_Perspectives_and_Catalogs" '' 'Approved' 'HO-III meta layer'
        return
    }
    if ($name -like 'HO-II.*') {
        Add-Row $path 'Move' "$v3\02_Judging_Layer" '' 'Approved' 'HO-II judging layer'
        return
    }
    if ($name -like 'HO-I.*' -or $name -like 'HO-0*' -or $name -like 'HO-premise*') {
        Add-Row $path 'Move' "$v3\01_Core_Model" '' 'Approved' 'HO-I core model / framing essay'
        return
    }
    if ($name -eq 'Vocabulary Crosswalk - Concept Hubs and Discipline Schemes.md' -or
        $name -eq 'Integral Altitude Scale.md' -or
        $name -like 'Harm Ontology - Explanations from 2026-11-19*') {
        Add-Row $path 'Move' "$v3\03_Perspectives_and_Catalogs" '' 'Approved' 'Vocabulary and perspective reference'
        return
    }
    if ($name -eq 'Classes and Concepts - How Elements Are Represented.md') {
        Add-Row $path 'Move' "$v3\01_Core_Model" '' 'Approved' 'Representation guide for the core model'
        return
    }
    $unmapped.Add($path)
}

function Map-V3Folder {
    param([string]$path, [string]$name)

    if ($name -eq '_Harm Ontology v0.03.01 Bookmark Index.md') {
        Add-Row $path 'Move' $v3 '' 'Approved' 'Iteration index for the active release'
        return
    }
    if ($name -eq 'Harm Ontology v0.03.01 Draft Model.md') {
        Add-Row $path 'Move' $v3 '' 'Approved' 'Spans all layers; stays at the release root'
        return
    }
    if ($name -like 'Harm Ontology v0.03.01 Design Guide*') {
        Add-Row $path 'Move' "$v3\00_Design_Notes" '' 'Approved' 'Design guide'
        return
    }
    if ($name -eq 'Harm Ontology v0.03.01 Design Notes - Harmfulness, Imagined Harm and Causal Chains.md') {
        Add-Row $path 'Move+Rename' "$v3\00_Design_Notes" 'Harm Ontology v0.03.01 Design Notes - Part 2 - Harmfulness, Imagined Harm and Causal Chains.md' 'Approved' 'Rename set: Part 2'
        return
    }
    if ($name -like 'Design Note -*' -or $name -like 'Design Idea -*') {
        Add-Row $path 'Move' "$v3\00_Design_Notes" '' 'Approved' 'Design discussion, not a layer'
        return
    }
    if ($name -like '*Feature Roadmap*') {
        Add-Row $path 'Move+Rename' "$dstEng\_Indexes_and_Ledgers" "v0.03.01 $emdash Feature Roadmap and Change Ledger.md" 'Approved' 'Rename set; em dash is U+2014, as in the original. Tree line 57 puts the roadmap at engine level'
        return
    }
    if ($name -like 'Model Structure Test Note*') {
        Add-Row $path 'Move' "$v3\06_Testing_and_Stress_Tests\01_Test_Proposals_and_Plans" '' 'Approved' 'Test method and coverage matrix'
        return
    }
    if ($name -like 'Harm Categories Causal Chain Methodology*') {
        Add-Row $path 'Move' "$v3\00_Methods\Causal_Chain_Methodology" '' 'Approved' 'Method notes; index status stays Scratch'
        return
    }
    if ($name -like '*.bak') {
        Add-Row $path 'Move' "$v3\06_Testing_and_Stress_Tests\03_Test_Corpus_and_Artifacts" '' 'Approved' 'Non-note scratch; extension keeps it out of the graph'
        return
    }
    $unmapped.Add($path)
}

function Map-OntologyRoot {
    param([string]$path, [string]$name)

    if ($name -eq 'Interdisciplinary Harm Ontology v1.ttl') {
        Add-Row $path 'Move+Rename' "$v1\05_Schema_and_Technical" 'Interdisciplinary Harm Ontology v1.0.3.ttl' 'Approved' 'Canonical v1; renamed to its versionInfo'
        return
    }
    if ($name -eq 'Harm Ontology Migration Plan.md') {
        Add-Row $path 'Move' "$v1\05_Schema_and_Technical" '' 'Approved' 'v1 to v3 migration plan'
        return
    }
    if ($name -eq 'Harm Ontology Crosswalk - Pilot Meta-Category V.md') {
        Add-Row $path 'Move' "$v1\01_Core_Model" '' 'Approved' 'v1 Meta-Category V crosswalk pilot'
        return
    }
    if ($name -like 'Harm Ontology v3*') {
        Add-Row $path 'Move' "$v3\05_Schema_and_Technical\_Superseded_v3_Drafts" '' 'Approved' 'Superseded v3-lineage draft'
        return
    }
    $unmapped.Add($path)
}

function Map-Scripts {
    param([string]$path, [string]$name)

    if ($name -in @('inventory.py', 'inventory_v1_v2a.csv', 'validate_ttl.py', 'README.md.txt')) {
        Add-Row $path 'Move' "$v1\05_Schema_and_Technical" '' 'Approved' 'v1 inventory and validator'
        return
    }
    if ($name -in @('build_three_layer_mini.py', 'build_editor_first_mini.py', 'toy_status.py')) {
        Add-Row $path 'Move' "$v3\05_Schema_and_Technical\_Scripts" '' 'Approved' 'v3 build tooling'
        return
    }
    $unmapped.Add($path)
}

function Map-Nonce {
    param([string]$path, [string]$name)

    if ($name -eq 'Nonce Test - Structured Prompt.md' -or $name -eq 'Nonce Test - Structured Prompt - Baseline and Control.md') {
        Add-Row $path 'Move' "$v1\06_Testing_and_Stress_Tests\01_Test_Proposals_and_Plans" '' 'Approved' 'Nonce protocol'
        return
    }
    if ($name -like 'Nonce Test -*' -or $name -eq 'NONCE build report.txt') {
        Add-Row $path 'Move' "$v1\06_Testing_and_Stress_Tests\02_Test_Results_and_Runlogs" '' 'Approved' 'Nonce result or run log'
        return
    }
    if ($name -like '*.ttl' -or $name -like 'KEY*') {
        Add-Row $path 'Move' "$v1\06_Testing_and_Stress_Tests\03_Test_Corpus_and_Artifacts" '' 'Approved' 'Generated v1 test variant or answer key'
        return
    }
    $unmapped.Add($path)
}

# --- source folders -------------------------------------------------------
foreach ($f in Get-ChildItem -LiteralPath $srcHo -File) { Map-HoRoot $f.FullName $f.Name }

$v3src = Join-Path $srcHo 'Harm Ontology v0.03.01'
foreach ($f in Get-ChildItem -LiteralPath $v3src -File) { Map-V3Folder $f.FullName $f.Name }

foreach ($f in Get-ChildItem -LiteralPath (Join-Path $srcHo 'ontology') -File) { Map-OntologyRoot $f.FullName $f.Name }

foreach ($f in Get-ChildItem -LiteralPath (Join-Path $srcHo 'ontology\scripts') -File) { Map-Scripts $f.FullName $f.Name }

foreach ($f in Get-ChildItem -LiteralPath (Join-Path $srcHo 'ontology\tests') -File) {
    Add-Row $f.FullName 'Move' "$v3\06_Testing_and_Stress_Tests\03_Test_Corpus_and_Artifacts" '' 'Approved' 'v3-era toy ledger'
}

foreach ($f in Get-ChildItem -LiteralPath (Join-Path $srcHo 'ontology\tests\nonce') -File) { Map-Nonce $f.FullName $f.Name }

foreach ($sub in @('three_layer_mini', 'editor_first_mini')) {
    $p = Join-Path $srcHo "ontology\tests\$sub"
    foreach ($f in Get-ChildItem -LiteralPath $p -File) {
        Add-Row $f.FullName 'Move' "$v3\06_Testing_and_Stress_Tests\03_Test_Corpus_and_Artifacts\$sub" '' 'Approved' 'v3 three-layer build output'
    }
}

foreach ($f in Get-ChildItem -LiteralPath (Join-Path $srcHo 'Perspective Scopes') -File) {
    Add-Row $f.FullName 'Move' "$v3\03_Perspectives_and_Catalogs\Perspective_Scopes" '' 'Approved' 'Perspective scope runs'
}

# --- Writer's Room (table C, per-file decisions) --------------------------
$wr = "03_The Writer's Room"
$sessions = '00_Admin_and_Decisions\Admin\Sessions'
$essays   = '02_Book_Development\The_Writers_Room\Exploratory_Essays'
$cMap = [ordered]@{
    '2026-11-14 Harm Ontology Redesign.md'                                     = $sessions
    '2026-11-18 Harm Ontology v3 Toy Case Results.md'                          = "$v3\06_Testing_and_Stress_Tests\02_Test_Results_and_Runlogs"
    '2026-11-20 Harm Ontology Sample Review and Methodology.md'                = $sessions
    '2026-11-21 Harm Ontology Searchlight and Gap Session.md'                  = $sessions
    '2026-11-22 Harm Ontology Ledger and Assessment Session.md'                = $sessions
    '2026-11-24 Harm Ontology Common Schema and DUL Alignment Session.md'      = $sessions
    '2026-11-25 Nonce Test Session.md'                                        = $sessions
    '2026-11-27 Uncategorized Brain Dump Fragments.md'                        = '03_Ideas_and_Inquiries\Braindumps'
    '2026-11-28 Harm Ontology Membership and Vocabulary Session.md'            = $sessions
    '2026-11-29 Exploration of Care as Foundational Principle.md'              = $essays
    'Handoff - Exploration of Care as Foundational Principle.md'               = $essays
    'Handoff - Harm Ontology.md'                                              = "$dstEng\_Indexes_and_Ledgers"
    'Handoff - Perspective Vocabulary and v3 Follow-ups.md'                    = "$v3\03_Perspectives_and_Catalogs"
    'Handoff - PerspectiveStructure 0.02.md'                                  = "$v3\03_Perspectives_and_Catalogs"
    'Structured Inquiry Synthesis - Real-World Situation Representation.md'    = '02_Book_Development\Case_Studies_and_Scenarios'
    'The Architecture of Care - Navigating Webs of Harm in the Rise of AI.md'  = $essays
}
if (Test-Path -LiteralPath $wr) {
    foreach ($f in Get-ChildItem -LiteralPath $wr -File -Force) {
        if ($f.Name -eq '.gitkeep') {
            Add-Row $f.FullName 'Delete' '' '' 'Approved' 'Placeholder; the folder is absorbed into 02_Book_Development'
            continue
        }
        if ($f.Name -eq 'Handoff - PerspectiveStructure 0.02.md') {
            Add-Row $f.FullName 'Move+Rename' "$v3\03_Perspectives_and_Catalogs" 'Handoff - PerspectiveStructure (revised).md' 'Approved' 'Rename set; alias keeps Handoff - PerspectiveStructure 0.02'
            continue
        }
        if ($cMap.Contains($f.Name)) {
            Add-Row $f.FullName 'Move' $cMap[$f.Name] '' 'Approved' 'Table C per-file decision'
            continue
        }
        $unmapped.Add($f.FullName)
    }
} else {
    $unmapped.Add($wr + '  (folder missing)')
}

# --- vault root files -----------------------------------------------------
Add-Row 'Interdisciplinary Harm Ontology.ttl' 'Move+Rename' "$v1\05_Schema_and_Technical\_Pre_Repair" 'Interdisciplinary Harm Ontology v1.0 (original prefixes).ttl' 'Approved' '2026-11-14 pre-repair original; never loaded'
Add-Row 'Interdisciplinary_Harm_Ontology_Compendium.md' 'Move' "$v1\01_Core_Model" '' 'Approved' 'Readable compendium of the v1 model'
Add-Row 'Process Working with AI LLM - Problems and Fixes.md' 'Move' "$v3\00_Methods" '' 'Proposed' 'Procedure, not admin; seed-list item'
Add-Row 'Claude_philosophers.md' 'Move' '04_Resources' '' 'Proposed' 'Reference material'
Add-Row 'Welcome.md' 'Move' '00_Admin_and_Decisions\Admin' '' 'Pending' 'Decision not taken'
Add-Row 'agent__new_junk_conversation_test_bookmarking[[agent__new_junk_conversation_test_bookmarking@20261109_143045.md' 'Delete' '' '' 'Pending' 'Junk import; confirm deletion'

# --- validation -----------------------------------------------------------
$problems = New-Object System.Collections.Generic.List[string]

if ($unmapped.Count -gt 0) {
    foreach ($u in $unmapped) { $problems.Add('UNMAPPED: ' + $u) }
}

$dupes = $rows | Where-Object { $_.Action -ne 'Delete' } |
    Group-Object { ($_.Destination + '\' + $(if ($_.NewName) { $_.NewName } else { Split-Path $_.Source -Leaf })).ToLower() } |
    Where-Object { $_.Count -gt 1 }
foreach ($d in $dupes) { $problems.Add('DUPLICATE TARGET: ' + $d.Name + ' <- ' + ($d.Group.Source -join ' | ')) }

$missing = @($rows | Where-Object { $_.Action -ne 'Delete' -and -not (Test-Path -LiteralPath $_.Source) })
foreach ($m in $missing) { $problems.Add('MISSING SOURCE: ' + $m.Source) }

# --- output ---------------------------------------------------------------
$csv = Join-Path $vault '_Migration_Manifest.csv'
$rows | Select-Object Source, SizeBytes, Action, Destination, NewName, Status, Note |
    Sort-Object Destination, Source |
    Export-Csv -LiteralPath $csv -NoTypeInformation -Encoding UTF8

$moves = @($rows | Where-Object { $_.Action -ne 'Delete' })
$bytes = ($moves | Measure-Object -Property SizeBytes -Sum).Sum

function Esc { param([string]$t) $t -replace '\[', '\[' -replace '\]', '\]' }

$md = Join-Path $vault '_Migration_Manifest.md'
$mdLines = New-Object System.Collections.Generic.List[string]
$mdLines.Add('# Relocation manifest - generated, do not edit by hand')
$mdLines.Add('')
$mdLines.Add('Generated by `_Build_Manifest.ps1` from the tables in [[Architecture_Master_Plan - Engine and Writers Room Separation]].')
$mdLines.Add('To change it, change a table there and re-run the script. Editing this note is pointless: the next run overwrites it.')
$mdLines.Add('')
$mdLines.Add(('- **{0} rows** - {1} moves, {2} deletes, {3:N1} MB' -f $rows.Count, $moves.Count, ($rows.Count - $moves.Count), ($bytes / 1mb)))
$mdLines.Add(('- Verdict: **{0}**' -f $(if ($problems.Count -eq 0) { 'CLEAN - every file mapped, no duplicate targets, no missing sources' } else { 'PROBLEMS: ' + $problems.Count + ' (listed at the end)' })))
$mdLines.Add(('- Scope: plan tables **C, C3, D and F** only â€” the approved set. Table A / B (`00_Claude_Admin`, `01_Core Compass`, `_Unfiled Ideas`, `Book Development`, the research folders) is **not** included and not approved.'))
$mdLines.Add(('- This note and `_Migration_Manifest.csv` are working artifacts; delete both after Phase 5 verification.'))
$mdLines.Add('')
$mdLines.Add('| Destination | Files |')
$mdLines.Add('|---|---:|')
foreach ($g in ($rows | Where-Object { $_.Action -ne 'Delete' } | Group-Object Destination | Sort-Object Name)) {
    $mdLines.Add(('| `{0}` | {1} |' -f (Esc $g.Name), $g.Count))
}
$mdLines.Add('')

foreach ($g in ($rows | Group-Object Destination | Sort-Object Name)) {
    $head = if ($g.Name) { $g.Name } else { '(no destination)' }
    $mdLines.Add(('## {0}' -f $head))
    $mdLines.Add('')
    $mdLines.Add('| Old file | Action | New name | Status | Note |')
    $mdLines.Add('|---|---|---|---|---|')
    foreach ($r in ($g.Group | Sort-Object { Split-Path $_.Source -Leaf })) {
        $leaf = Esc (Split-Path $r.Source -Leaf)
        $new  = if ($r.NewName) { Esc $r.NewName } else { '' }
        $mdLines.Add(('| {0} | {1} | {2} | {3} | {4} |' -f $leaf, $r.Action, $new, $r.Status, $r.Note))
    }
    $mdLines.Add('')
}

if ($problems.Count -gt 0) {
    $mdLines.Add('## Problems')
    $mdLines.Add('')
    foreach ($p in $problems) { $mdLines.Add('- ' + (Esc $p)) }
    $mdLines.Add('')
}

$mdLines | Set-Content -LiteralPath $md -Encoding UTF8

Write-Host ''
Write-Host 'MIGRATION MANIFEST' -ForegroundColor Cyan
Write-Host ('Rows:     ' + $rows.Count + '  (move ' + $moves.Count + ', delete ' + ($rows.Count - $moves.Count) + ')')
Write-Host ('Size:     ' + ('{0:N1} MB' -f ($bytes / 1mb)))
Write-Host ('CSV:      ' + $csv)
Write-Host ('Readable: ' + $md)
Write-Host ''

Write-Host 'By destination:' -ForegroundColor Cyan
$rows | Where-Object { $_.Action -ne 'Delete' } | Group-Object Destination |
    Sort-Object Name | ForEach-Object {
        Write-Host ('  {0,4}  {1}' -f $_.Count, ($_.Name -replace '^01_Harm_Ontology_Engine\\', 'ENG\'))
    }

Write-Host ''
if ($problems.Count -eq 0) {
    Write-Host 'CLEAN - every file mapped, no duplicate targets, no missing sources.' -ForegroundColor Green
} else {
    Write-Host ('PROBLEMS: ' + $problems.Count) -ForegroundColor Red
    $problems | ForEach-Object { Write-Host ('  ' + $_) -ForegroundColor Red }
}

Write-Host ''
Write-Host 'Nothing was moved. Review the CSV, then the manifest gets approved or corrected.' -ForegroundColor Gray
if ($problems.Count -gt 0) { exit 1 }
exit 0
