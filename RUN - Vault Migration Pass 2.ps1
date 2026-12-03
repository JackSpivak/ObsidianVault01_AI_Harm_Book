<#
  VAULT MIGRATION - PASS 2 (BOOK DEVELOPMENT)

  Executes _Migration_Manifest_Pass2.csv: 21 moves, 4 .gitkeep deletes.
  Folders: 04_Outline, 05_Manuscript, 06_Worldbuilding, 07_Characters, 01_Core Compass.
  Not included (undecided): 08_Resources, 00_Claude_Admin, 99_Imported Chat Test.

  Same discipline as pass 1: preflight first, Obsidian closed, checkpoint commit,
  move, patch, verify, commit, log. Nothing moves unless every preflight passes.

  Rollback: git reset --hard <checkpoint hash> (printed and logged).
  Do not double-click this .ps1; use the .cmd or the Desktop icon.
#>

param([string]$VaultRoot, [switch]$DryRun)

$ErrorActionPreference = 'Stop'
if (-not $VaultRoot) { $VaultRoot = $PSScriptRoot }
if (-not $VaultRoot) { $VaultRoot = (Get-Location).Path }
$vault = (Resolve-Path -LiteralPath $VaultRoot).Path
Set-Location $vault

$script:IsDry = [bool]$DryRun
$script:Fails = 0
$script:Warns = 0
$script:Log   = New-Object System.Collections.Generic.List[string]

function Say {
    param([string]$Tag, [string]$Text, [string]$Color = 'Gray')
    $line = '[{0}] {1}' -f $Tag.PadRight(5), $Text
    Write-Host $line -ForegroundColor $Color
    $script:Log.Add($line)
}
function Step { param([string]$Text) Write-Host ''; Write-Host ('== ' + $Text) -ForegroundColor Cyan; $script:Log.Add(''); $script:Log.Add('== ' + $Text) }
function Ok    { param([string]$t) Say 'OK'   $t 'Green' }
function Info  { param([string]$t) Say 'INFO' $t 'Gray' }
function Warn2 { param([string]$t) $script:Warns++; Say 'WARN' $t 'Yellow' }
function Bad   { param([string]$t) $script:Fails++; Say 'FAIL' $t 'Red' }

# Git output on stderr (CRLF notices) must not abort a migration.
function GitText {
    param([string[]]$GitArgs)
    $prev = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try { $out = & git @GitArgs 2>&1; $code = $LASTEXITCODE }
    finally { $ErrorActionPreference = $prev }
    [pscustomobject]@{ Code = $code; Text = ((@($out | ForEach-Object { "$_" }) -join "`n").Trim()) }
}

$stamp    = Get-Date -Format 'yyyyMMdd_HHmmss'
$logPath  = Join-Path $vault '_Migration_Execution_Log_Pass2.txt'
$trashDir = Join-Path $vault ('.trash\_migration_pass2_' + $stamp)

try { Clear-Host } catch { }
foreach ($b in @(
    '=============================================',
    ' VAULT MIGRATION - PASS 2 (BOOK DEVELOPMENT)',
    ' Press Ctrl+C in the next 10 seconds to stop.',
    '=============================================',
    (' Vault:  ' + $vault),
    (' Mode:   ' + $(if ($script:IsDry) { 'DRY RUN' } else { 'REAL' })),
    (' When:   ' + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'))
)) { Write-Host $b -ForegroundColor Cyan; $script:Log.Add($b) }

# ---------------------------------------------------------------- preflight
Step '1. Preflight (nothing has been touched yet)'

if (-not ((Test-Path -LiteralPath '.obsidian') -and (Test-Path -LiteralPath 'CLAUDE.md'))) {
    Bad 'Not a vault root. Aborted.'
} else { Ok 'Recognised the vault root' }

$manifest = Join-Path $vault '_Migration_Manifest_Pass2.csv'
if (-not (Test-Path -LiteralPath $manifest)) {
    Bad 'No _Migration_Manifest_Pass2.csv. Run _Build_Manifest_Pass2.ps1 first.'
    $rows = @(); $moves = @(); $deletes = @()
} else {
    $rows    = @(Import-Csv -LiteralPath $manifest)
    $moves   = @($rows | Where-Object { $_.Action -ne 'Delete' })
    $deletes = @($rows | Where-Object { $_.Action -eq 'Delete' })
    if ($rows.Count -eq 25 -and $moves.Count -eq 21) {
        Ok 'Pass 2 manifest: 25 rows, 21 moves, 4 deletes (the approved manifest)'
    } else {
        Bad ('Manifest is ' + $rows.Count + ' rows / ' + $moves.Count + ' moves; approved was 25 / 21. Regenerate and re-approve.')
    }
}

if ($script:Fails -eq 0) {
    $missing = @($rows | Where-Object { -not (Test-Path -LiteralPath (Join-Path $vault $_.Source)) })
    if ($missing.Count -eq 0) { Ok 'Every source file exists' }
    else { foreach ($m in $missing) { Bad ('Missing source: ' + $m.Source) } }

    $occupied = New-Object System.Collections.Generic.List[string]
    foreach ($m in $moves) {
        $leaf = if ($m.NewName) { $m.NewName } else { Split-Path $m.Source -Leaf }
        $dest = Join-Path (Join-Path $vault $m.Destination) $leaf
        if (Test-Path -LiteralPath $dest) { $occupied.Add($dest) }
    }
    if ($occupied.Count -eq 0) { Ok 'No destination file exists yet' }
    else { foreach ($o in $occupied) { Bad ('Destination occupied: ' + $o) } }
}

# ---- in-place patches (six live references) --------------------------------
# The Writers Room essay's "Created:" provenance lines are NOT patched: they
# record where a note was born, not a link that must resolve.
# Each patch is ONE exact line, so no multi-line join can fail to match.
# Every patch must match exactly once in its file.
# The Writers Room essay's "Created:" provenance lines are NOT patched: they
# record where a note was born, not a link that must resolve.
$patches = @(
    @{ File = 'CLAUDE.md';
       Old  = '| `05_Manuscript/` | Actual book text — chapters/scenes |';
       New  = '| `02_Book_Development/Chapters/` | Actual book text - chapters/scenes |';
       Why  = 'folder table: Chapters' },
    @{ File = 'CLAUDE.md';
       Old  = '| `07_Characters/` | One note per character |';
       New  = '| `02_Book_Development/Characters/` | One note per character |';
       Why  = 'folder table: Characters' },
    @{ File = 'CLAUDE.md';
       Old  = '| `06_Worldbuilding/` | Settings, organizations, technologies, history, rules of the world |';
       New  = '| `02_Book_Development/Worldbuilding/` | Settings, organizations, technologies, history, rules of the world |';
       Why  = 'folder table: Worldbuilding' },
    @{ File = 'CLAUDE.md';
       Old  = '| `04_Outline/` | Structure: acts, chapter order, plot/argument arcs |';
       New  = '| `02_Book_Development/Outlines_and_Structure/` | Structure: acts, chapter order, plot/argument arcs |';
       Why  = 'folder table: Outline' },
    @{ File = '01_Core Compass - Vision, Questions, Frameworks\CoreCompass Status.base';
       Old  = '        - file.inFolder("01_Core Compass - Vision, Questions, Frameworks")';
       New  = '        - file.inFolder("02_Book_Development/Outlines_and_Structure/Core_Compass")';
       Expect = 2; Why  = 'dashboard filter, Compass notes' },
    @{ File = '01_Core Compass - Vision, Questions, Frameworks\CoreCompass Status.base';
       Old  = '        - ''!file.inFolder("01_Core Compass - Vision, Questions, Frameworks/Templates")''';
       New  = '        - ''!file.inFolder("02_Book_Development/Outlines_and_Structure/Core_Compass/Templates")''';
       Expect = 2; Why  = 'dashboard filter, exclude Templates' },
    @{ File = '00_Claude_Admin\FileClasses\CoreCompass.md';
       Old  = 'in [[01_Core Compass - Vision, Questions, Frameworks/]]';
       New  = 'in [[02_Book_Development/Outlines_and_Structure/Core_Compass/]]';
       Why  = 'FileClass scope link' },
    @{ File = '01_Core Compass - Vision, Questions, Frameworks\Templates\Template - Core Compass Idea.md';
       Old  = 'in [[01_Core Compass - Vision, Questions, Frameworks/]]';
       New  = 'in [[02_Book_Development/Outlines_and_Structure/Core_Compass/]]';
       Why  = 'template scope link' },
    @{ File = '01_Core Compass - Vision, Questions, Frameworks\Framework - Core Idea Competency Questions (CICQ).md';
       Old  = 'in [[01_Core Compass - Vision, Questions, Frameworks/]] rather than';
       New  = 'in [[02_Book_Development/Outlines_and_Structure/Core_Compass/]] rather than';
       Why  = 'scope sentence' },
    @{ File = '01_Core Compass - Vision, Questions, Frameworks\Framework - Core Idea Competency Questions (CICQ).md';
       Old  = '- Governing folder: [[01_Core Compass - Vision, Questions, Frameworks/_README]]';
       New  = '- Governing folder: [[02_Book_Development/Outlines_and_Structure/Core_Compass/_README]]';
       Why  = 'governing-folder link' }
)
# Where does a patch target live after the moves? Moved files are followed to
# their destination; everything else stays put. Keyed by the manifest source path.
function Resolve-PatchPath {
    param([string]$File)
    foreach ($r in $rows) {
        if ($r.Action -eq 'Delete') { continue }
        if ($r.Source -eq $File) {
            $leaf = if ($r.NewName) { $r.NewName } else { Split-Path $r.Source -Leaf }
            return ($r.Destination + '\' + $leaf)
        }
    }
    return $File
}
function Test-Patch {
    param([hashtable]$P, [string]$Phase = 'pre')
    $where = if ($Phase -eq 'post') { Resolve-PatchPath $P.File } else { $P.File }
    $full = Join-Path $vault $where
    if (-not (Test-Path -LiteralPath $full)) { return @{ ok = $false; why = 'file missing (is it in the manifest?)' } }
    $raw = [System.IO.File]::ReadAllText($full)
    $patchedPaths += $full
    $eol = if ($raw.Contains("`r`n")) { "`r`n" } else { "`n" }
    $expect = if ($P.ContainsKey('Expect')) { [int]$P.Expect } else { 1 }
    $n = ([regex]::Matches($raw, [regex]::Escape(($P.Old -join $eol)))).Count
    if ($n -eq $expect) { return @{ ok = $true; why = ('found ' + $n) } }
    return @{ ok = $false; why = ('found ' + $n + ' times, expected ' + $expect) }
}

if ($script:Fails -eq 0) {
    $bad = 0
    foreach ($p in $patches) {
        $r = Test-Patch $p
        if (-not $r.ok) { Bad ('Patch target ' + $p.File + ': ' + $r.why); $bad++ }
    }
    if ($bad -eq 0) { Ok ('All ' + $patches.Count + ' patches findable and unambiguous') }
}

# ---- environment ------------------------------------------------------------
if (-not $script:IsDry) {
    $h = GitText -GitArgs @('rev-parse','--short','HEAD')
    if ($h.Code -eq 0 -and $h.Text) {
        Ok ('Git repository at ' + $h.Text + ' on ' + (GitText -GitArgs @('rev-parse','--abbrev-ref','HEAD')).Text)
    } else { Bad 'No git repository; there would be no rollback point.' }

    $running = @(Get-Process Obsidian -ErrorAction SilentlyContinue)
    if ($running.Count -gt 0) { Info ('Obsidian is running (' + $running.Count + ' processes); it will be closed') }
    else { Info 'Obsidian is already closed' }
}

if ($script:Fails -gt 0) {
    Step 'Aborted'
    Write-Host ('Aborted with ' + $script:Fails + ' failure(s). Nothing was moved, renamed or edited.') -ForegroundColor Red
    $script:Log.Add(''); $script:Log.Add('ABORTED with ' + $script:Fails + ' failure(s). Nothing was changed.')
    $script:Log | Set-Content -LiteralPath $logPath -Encoding UTF8
    Write-Host ('Log: ' + $logPath)
    exit 1
}

# ---------------------------------------------------------------- countdown
if (-not $script:IsDry) {
    Write-Host ''
    for ($i = 10; $i -ge 1; $i--) {
        Write-Host ("`r  Starting in {0,2}s   (Ctrl+C to cancel)  " -f $i) -NoNewline -ForegroundColor Yellow
        Start-Sleep -Seconds 1
    }
    Write-Host "`r  Starting now.                                   " -ForegroundColor Yellow
}

# ---------------------------------------------------------------- close Obsidian
Step '2. Closing Obsidian'
if ($script:IsDry) { Info 'Dry run: Obsidian is not touched' }
else {
    $procs = @(Get-Process Obsidian -ErrorAction SilentlyContinue)
    if ($procs.Count -eq 0) { Ok 'Already closed' }
    else {
        foreach ($p in $procs) { try { $p.CloseMainWindow() | Out-Null } catch { } }
        $deadline = (Get-Date).AddSeconds(45)
        while ((Get-Date) -lt $deadline -and @(Get-Process Obsidian -ErrorAction SilentlyContinue).Count -gt 0) { Start-Sleep -Milliseconds 500 }
        $left = @(Get-Process Obsidian -ErrorAction SilentlyContinue)
        if ($left.Count -gt 0) {
            Warn2 ($left.Count.ToString() + ' process(es) ignored the close request; forcing')
            foreach ($p in $left) { try { $p | Stop-Process -Force -ErrorAction Stop } catch { } }
            Start-Sleep -Seconds 3
        }
        if (@(Get-Process Obsidian -ErrorAction SilentlyContinue).Count -gt 0) {
            Bad 'Obsidian still running. Aborted; nothing was moved.'
        } else {
            Ok 'Obsidian fully closed: zero processes'
            Start-Sleep -Seconds 2
        }
    }
}

# ---------------------------------------------------------------- checkpoint
Step '3. Checkpoint commit'
if ($script:IsDry) { Info 'Dry run: no git operations'; $checkpoint = '(dry run)' }
else {
    $a = GitText -GitArgs @('add','-A')
    if ($a.Code -ne 0) { Warn2 ('git add: ' + $a.Text) }
    $c = GitText -GitArgs @('commit','-q','-m','migration pass 2 checkpoint: before book-development moves (21 moves)')
    if ($c.Code -ne 0) { Bad ('git commit failed: ' + $c.Text) }
    $checkpoint = (GitText -GitArgs @('rev-parse','HEAD')).Text.Trim()
    Ok ('Checkpoint ' + $checkpoint.Substring(0,8) + ' recorded')
    Info ('Rollback: git reset --hard ' + $checkpoint)
}
if ($script:Fails -gt 0) { Bad 'Stopping before any move.'; $script:Log | Set-Content -LiteralPath $logPath -Encoding UTF8; exit 1 }

# ---------------------------------------------------------------- scaffold
Step '4. Scaffolding destinations'
$destDirs = @($moves | ForEach-Object { Join-Path $vault $_.Destination } | Sort-Object -Unique)
$made = 0
foreach ($d in $destDirs) { if (-not (Test-Path -LiteralPath $d)) { New-Item -ItemType Directory -Path $d -Force | Out-Null; $made++ } }
Ok ($destDirs.Count.ToString() + ' destination folders present (' + $made + ' created)')

# ---------------------------------------------------------------- move
Step '5. Moving files'
$moved = 0; $trashed = 0; $bytes = 0
$failures = New-Object System.Collections.Generic.List[string]
foreach ($r in $rows) {
    $src = Join-Path $vault $r.Source
    try {
        if ($r.Action -eq 'Delete') {
            New-Item -ItemType Directory -Path $trashDir -Force | Out-Null
            Move-Item -LiteralPath $src -Destination (Join-Path $trashDir (Split-Path $r.Source -Leaf)) -Force
            $trashed++
            $script:Log.Add('  TRASH ' + $r.Source)
        } else {
            $leaf = if ($r.NewName) { $r.NewName } else { Split-Path $r.Source -Leaf }
            $dest = Join-Path (Join-Path $vault $r.Destination) $leaf
            Move-Item -LiteralPath $src -Destination $dest
            $moved++; $bytes += [int64]$r.SizeBytes
            $script:Log.Add('  MOVE  ' + $r.Source + '  ->  ' + $r.Destination + '\' + $leaf)
        }
    } catch { $failures.Add($r.Source + ' :: ' + $_.Exception.Message) }
}
if ($failures.Count -eq 0) { Ok ($moved.ToString() + ' files moved, ' + $trashed + ' placeholders trashed, ' + ('{0:N2} MB' -f ($bytes/1mb))) }
else {
    foreach ($f in $failures) { Bad ('Move failed: ' + $f) }
    Bad ($failures.Count.ToString() + ' move(s) failed. Roll back with the checkpoint above.')
}

# ---------------------------------------------------------------- patches
Step '6. Patching in-place references'
$patched = 0
$patchedPaths = @()
foreach ($p in $patches) {
    $r = Test-Patch $p 'post'
    if (-not $r.ok) { Bad ('Patch not applied to ' + $p.File + ': ' + $r.why); continue }
    $full = Join-Path $vault (Resolve-PatchPath $p.File)
    $raw = [System.IO.File]::ReadAllText($full)
    $patchedPaths += $full
    $eol = if ($raw.Contains("`r`n")) { "`r`n" } else { "`n" }
    $raw = $raw.Replace(($p.Old -join $eol), ($p.New -join $eol))
    [System.IO.File]::WriteAllText($full, $raw, (New-Object System.Text.UTF8Encoding($false)))
    $patched++
    $script:Log.Add('  PATCH ' + $p.File + '  (' + $p.Why + ')')
}
Ok ($patched.ToString() + ' of ' + $patches.Count + ' in-place files patched')

# ---------------------------------------------------------------- cleanup
Step '7. Removing empty source folders'
$removed = 0
foreach ($root in @('04_Outline','05_Manuscript','06_Worldbuilding','07_Characters','01_Core Compass - Vision, Questions, Frameworks')) {
    $full = Join-Path $vault $root
    if (-not (Test-Path -LiteralPath $full)) { continue }
    foreach ($d in @(Get-ChildItem -LiteralPath $full -Recurse -Directory -Force | Sort-Object { $_.FullName.Length } -Descending)) {
        if (@(Get-ChildItem -LiteralPath $d.FullName -Force).Count -eq 0) { Remove-Item -LiteralPath $d.FullName -Force; $removed++ }
    }
    if (@(Get-ChildItem -LiteralPath $full -Force).Count -eq 0) { Remove-Item -LiteralPath $full -Force; $removed++ }
    else { Warn2 ('Kept ' + $root + ': it still holds files') }
}
Ok ($removed.ToString() + ' empty folder(s) removed')

# ---------------------------------------------------------------- verify
Step '8. Verification'
$bad = 0
foreach ($r in $moves) {
    $leaf = if ($r.NewName) { $r.NewName } else { Split-Path $r.Source -Leaf }
    $dest = Join-Path (Join-Path $vault $r.Destination) $leaf
    if (-not (Test-Path -LiteralPath $dest)) { Bad ('Not at destination: ' + $dest); $bad++ }
    elseif (-not ($patchedPaths -contains $dest) -and (Get-Item -LiteralPath $dest).Length -ne [int64]$r.SizeBytes) { Bad ('Size changed: ' + $dest); $bad++ }
    if (Test-Path -LiteralPath (Join-Path $vault $r.Source)) { Bad ('Still at source: ' + $r.Source); $bad++ }
}
if ($bad -eq 0) { Ok ('All ' + $moves.Count + ' moves verified; no source left behind') }
$ncore = @(Get-ChildItem -LiteralPath (Join-Path $vault "02_Book_Development\Outlines_and_Structure\Core_Compass") -File -Recurse -ErrorAction SilentlyContinue).Count
Info ('Core_Compass tree now holds ' + $ncore + ' files (12 top-level + 1 template = 13 notes, plus the .base and _README)')

# ---------------------------------------------------------------- commit + log
Step '9. Commit and log'
if ($script:IsDry) { Info 'Dry run: no commit' }
else {
    $a = GitText -GitArgs @('add','-A')
    if ($a.Code -ne 0) { Warn2 ('git add: ' + $a.Text) }
    $c = GitText -GitArgs @('commit','-q','-m',('migration pass 2: ' + $moved + ' files moved, ' + $trashed + ' placeholders trashed, ' + $patched + ' references patched'))
    if ($c.Code -ne 0) { Bad ('git commit failed: ' + $c.Text) }
    Ok ('Committed as ' + (GitText -GitArgs @('rev-parse','--short','HEAD')).Text)
}

$verdict = if ($script:Fails -eq 0) { 'MIGRATED - 0 failures. ' + $moved + ' moved, ' + $trashed + ' trashed, ' + $patched + ' patched.' }
           else { 'INCOMPLETE - ' + $script:Fails + ' failure(s). See above; roll back if needed.' }
$script:Log.Add(''); $script:Log.Add('Checkpoint: ' + $checkpoint); $script:Log.Add($verdict)
$script:Log | Set-Content -LiteralPath $logPath -Encoding UTF8

Write-Host ''
if ($script:Fails -eq 0) { Write-Host $verdict -ForegroundColor Green } else { Write-Host $verdict -ForegroundColor Red }
if (-not $script:IsDry) { Write-Host (' Checkpoint: ' + $checkpoint) -ForegroundColor Cyan; Write-Host (' Undo everything:  git reset --hard ' + $checkpoint) -ForegroundColor DarkGray }
Write-Host (' Log: ' + $logPath)
if ($script:Fails -gt 0) { exit 1 }
exit 0
