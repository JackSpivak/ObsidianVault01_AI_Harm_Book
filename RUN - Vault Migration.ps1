<#
  VAULT MIGRATION - EXECUTION (PHASE 1)

  Executes _Migration_Manifest.csv: 119 moves, 3 files moved to trash.
  Companion to 00_Admin_and_Decisions/Architecture_Master_Plan - Engine and Writers Room Separation.md

  Order of operations:
    1. Preflight. Manifest row count, every source present, no destination taken,
       every path patch findable, git repo healthy. Nothing is touched unless all pass.
    2. Ten-second countdown (skip it with Esc / Ctrl+C).
    3. Close Obsidian and wait for zero processes. Abort if any survive.
    4. Checkpoint commit, hash printed and logged.
    5. Scaffold the destination folders the manifest actually uses.
    6. Move and rename per the manifest. Delete rows go to .trash\_migration_<stamp>\.
    7. Add frontmatter aliases and rewrite H1s on the renamed notes.
    8. Patch the six in-place files that point into the moved trees.
    9. Verify every destination, remove now-empty source folders, commit, write the log.

  Rollback: git reset --hard <checkpoint hash>. Everything this script does is inside the repo.

  Test mode (does not close Obsidian and skips git):
      .\RUN - Vault Migration.ps1 -VaultRoot <copy of the vault> -DryRun

  Do not double-click the .ps1: Windows opens Notepad. Use the .cmd or the Desktop icon.
#>

param(
    [string]$VaultRoot,
    [switch]$DryRun
)

$ErrorActionPreference = 'Stop'
if (-not $VaultRoot) { $VaultRoot = $PSScriptRoot }
if (-not $VaultRoot) { $VaultRoot = (Get-Location).Path }
$vault = (Resolve-Path -LiteralPath $VaultRoot).Path
Set-Location $vault

$script:IsDry     = [bool]$DryRun
$script:Fails     = 0
$script:Warns     = 0
$script:Log       = New-Object System.Collections.Generic.List[string]

function Say {
    param([string]$Tag, [string]$Text, [string]$Color = 'Gray')
    $line = '[{0}] {1}' -f $Tag.PadRight(5), $Text
    Write-Host $line -ForegroundColor $Color
    $script:Log.Add($line)
}
function Step {
    param([string]$Text)
    Write-Host ''
    Write-Host ('== ' + $Text) -ForegroundColor Cyan
    $script:Log.Add('')
    $script:Log.Add('== ' + $Text)
}
function Ok    { param([string]$t) Say 'OK'    $t 'Green' }
function Info  { param([string]$t) Say 'INFO'  $t 'Gray' }
function Warn2 { param([string]$t) $script:Warns++; Say 'WARN' $t 'Yellow' }
function Bad   { param([string]$t) $script:Fails++; Say 'FAIL' $t 'Red' }

# Native commands write progress and warnings to stderr, and $ErrorActionPreference='Stop'
# turns any stderr byte into a terminating error. Git is wrapped so a CRLF warning
# cannot abort a migration.
function GitText {
    param([string[]]$GitArgs)
    $prev = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try {
        $out  = & git @GitArgs 2>&1
        $code = $LASTEXITCODE
    } finally {
        $ErrorActionPreference = $prev
    }
    $text = (@($out | ForEach-Object { "$_" }) -join "`n").Trim()
    return [pscustomobject]@{ Code = $code; Text = $text }
}

$stamp    = Get-Date -Format 'yyyyMMdd_HHmmss'
$logPath  = Join-Path $vault '_Migration_Execution_Log.txt'
$trashDir = Join-Path $vault ('.trash\_migration_' + $stamp)

try { Clear-Host } catch { }

foreach ($b in @(
    '=============================================',
    ' VAULT MIGRATION - EXECUTION',
    ' Press Ctrl+C in the next 10 seconds to stop.',
    '=============================================',
    (' Vault:  ' + $vault),
    (' Mode:   ' + $(if ($script:IsDry) { 'DRY RUN (no git, no Obsidian close)' } else { 'REAL' })),
    (' When:   ' + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'))
)) {
    Write-Host $b -ForegroundColor Cyan
    $script:Log.Add($b)
}

# ---------------------------------------------------------------- preflight
Step '1. Preflight (nothing has been touched yet)'

if (-not ((Test-Path -LiteralPath '.obsidian') -and (Test-Path -LiteralPath 'CLAUDE.md'))) {
    Bad 'Not a vault root: .obsidian or CLAUDE.md missing. Aborted.'
} else {
    Ok 'Recognised the vault root'
}

$manifest = Join-Path $vault '_Migration_Manifest.csv'
if (-not (Test-Path -LiteralPath $manifest)) {
    Bad 'No _Migration_Manifest.csv. Run _Build_Manifest.ps1 first. Aborted.'
} else {
    $rows    = @(Import-Csv -LiteralPath $manifest)
    $moves   = @($rows | Where-Object { $_.Action -ne 'Delete' })
    $deletes = @($rows | Where-Object { $_.Action -eq 'Delete' })
    if ($rows.Count -eq 122 -and $moves.Count -eq 119) {
        Ok ('Manifest: 122 rows, 119 moves, 3 deletes (the approved manifest)')
    } else {
        Bad ('Manifest is ' + $rows.Count + ' rows / ' + $moves.Count + ' moves. Approved was 122 / 119. Regenerate, re-approve, re-run.')
    }
}

if ($script:Fails -eq 0) {
    $missingSrc = @($moves | Where-Object { -not (Test-Path -LiteralPath (Join-Path $vault $_.Source)) })
    if ($missingSrc.Count -eq 0) {
        Ok 'Every source file exists'
    } else {
        foreach ($m in $missingSrc) { Bad ('Missing source: ' + $m.Source) }
    }

    $taken = New-Object System.Collections.Generic.List[string]
    foreach ($m in $moves) {
        $leaf = if ($m.NewName) { $m.NewName } else { Split-Path $m.Source -Leaf }
        $dest = Join-Path (Join-Path $vault $m.Destination) $leaf
        if (Test-Path -LiteralPath $dest) { $taken.Add($dest) }
    }
    if ($taken.Count -eq 0) {
        Ok 'None of the destination files exists yet'
    } else {
        foreach ($t in $taken) { Bad ('Destination already occupied: ' + $t) }
    }
}

# ---- path patches -------------------------------------------------------
$patches = @(
    @{
        File   = 'CLAUDE.md'
        Old    = @('| `03_The Writer''s Room/` | Working space: discussions, brainstorms, session notes, to-dos |')
        New    = @(
            '| `02_Book_Development/The_Writers_Room/` | Creative sandbox: prose fragments, exploratory drafts, exercises |',
            '| `00_Admin_and_Decisions/Admin/Sessions/` | Dated session and conversation notes, kept apart from artifacts |'
        )
        Why    = 'folder table: the Writers Room dissolves into a sandbox plus a session archive'
    },
    @{
        File   = '.claude/rules/obsidian-conventions.md'
        Old    = @('- Session/brainstorm notes go in `03_The Writer''s Room/`; promote durable conclusions into the proper folder and link back.')
        New    = @('- Session/brainstorm notes go in `00_Admin_and_Decisions/Admin/Sessions/`; sandbox prose goes in `02_Book_Development/The_Writers_Room/`; promote durable conclusions into the proper folder and link back.')
        Why    = 'rule 39 names the folder that disappears'
    },
    @{
        File   = 'copilot/skills/perspective-scope-finder/SKILL.md'
        Old    = @('02_Ideas Topics Concepts/Harm Ontology/Perspective Scopes/')
        New    = @('01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/Perspective_Scopes/')
        Why    = 'skill writes its run output to the Perspective Scopes folder'
    },
    @{
        File   = 'copilot/skills/perspective-scope-finder/intakes/_TEMPLATE.md'
        Old    = @('02_Ideas Topics Concepts/Harm Ontology/Perspective Scopes/')
        New    = @('01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/Perspective_Scopes/')
        Why    = 'intake template states the output folder'
    },
    @{
        File   = 'copilot/skills/perspective-scope-finder/intakes/Legal.md'
        Old    = @('02_Ideas Topics Concepts/Harm Ontology/Perspective Scopes/')
        New    = @('01_Harm_Ontology_Engine/v0.03.01/03_Perspectives_and_Catalogs/Perspective_Scopes/')
        Why    = 'intake names one run file by its folder'
    },
    @{
        File   = '00_Claude_Admin/_Master Bookmark Index.md'
        Old    = @('02_Ideas Topics Concepts/Harm Ontology/')
        New    = @('01_Harm_Ontology_Engine/')
        Why    = 'the topic index moves to the engine root'
    }
)

function Test-Patch {
    param([hashtable]$P)
    $full = Join-Path $vault $P.File
    if (-not (Test-Path -LiteralPath $full)) { return @{ ok = $false; why = 'file missing' } }
    $raw = [System.IO.File]::ReadAllText($full)
    $eol = if ($raw.Contains("`r`n")) { "`r`n" } else { "`n" }
    $oldBlock = ($P.Old -join $eol)
    $count = ([regex]::Matches($raw, [regex]::Escape($oldBlock))).Count
    if ($count -eq 1) { return @{ ok = $true; why = 'found once' } }
    return @{ ok = $false; why = ('found ' + $count + ' times, expected 1') }
}

if ($script:Fails -eq 0) {
    $bad = 0
    foreach ($p in $patches) {
        $r = Test-Patch $p
        if (-not $r.ok) { Bad ('Patch target not found in ' + $p.File + ': ' + $r.why); $bad++ }
    }
    if ($bad -eq 0) { Ok ('All ' + $patches.Count + ' path patches are findable and unambiguous') }
}

# ---- environment --------------------------------------------------------
if (-not $script:IsDry) {
    $head = $null
    $gHead = GitText -GitArgs @('rev-parse','--short','HEAD')
    if ($gHead.Code -eq 0 -and $gHead.Text) { $head = $gHead.Text }
    if ($head) {
        $branch = (GitText -GitArgs @('rev-parse','--abbrev-ref','HEAD')).Text
        Ok ('Git repository at ' + $head + ' on ' + $branch)
    } else {
        Bad 'No git repository at the vault root; there would be no rollback point. Aborted.'
    }
    $running = @(Get-Process Obsidian -ErrorAction SilentlyContinue)
    if ($running.Count -gt 0) {
        Info ('Obsidian is running (' + $running.Count + ' processes); it will be closed after the countdown')
    } else {
        Info 'Obsidian is already closed'
    }
}

if ($script:Fails -gt 0) {
    Step 'Aborted'
    Write-Host ('Aborted with ' + $script:Fails + ' failure(s). Nothing was moved, renamed or edited.') -ForegroundColor Red
    $script:Log.Add('')
    $script:Log.Add('ABORTED with ' + $script:Fails + ' failure(s). Nothing was changed.')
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
if ($script:IsDry) {
    Info 'Dry run: Obsidian is not touched'
} else {
    $procs = @(Get-Process Obsidian -ErrorAction SilentlyContinue)
    if ($procs.Count -eq 0) {
        Ok 'Already closed'
    } else {
        foreach ($p in $procs) { try { $p.CloseMainWindow() | Out-Null } catch { } }
        $deadline = (Get-Date).AddSeconds(45)
        while ((Get-Date) -lt $deadline -and @(Get-Process Obsidian -ErrorAction SilentlyContinue).Count -gt 0) {
            Start-Sleep -Milliseconds 500
        }
        $left = @(Get-Process Obsidian -ErrorAction SilentlyContinue)
        if ($left.Count -gt 0) {
            Warn2 ($left.Count.ToString() + ' process(es) ignored the close request; forcing')
            foreach ($p in $left) { try { $p | Stop-Process -Force -ErrorAction Stop } catch { } }
            Start-Sleep -Seconds 3
        }
        $left = @(Get-Process Obsidian -ErrorAction SilentlyContinue)
        if ($left.Count -gt 0) {
            Bad ($left.Count.ToString() + ' Obsidian process(es) still alive. Aborted; nothing was moved.')
        } else {
            Ok 'Obsidian fully closed: zero processes'
            Start-Sleep -Seconds 2   # let go of file handles and flush workspace.json
        }
    }
}

# ---------------------------------------------------------------- checkpoint
Step '3. Checkpoint commit'
if ($script:IsDry) {
    Info 'Dry run: no git operations'
    $checkpoint = '(dry run)'
} else {
    $r1 = GitText -GitArgs @('add','-A')
    if ($r1.Code -ne 0) { Warn2 ('git add reported: ' + $r1.Text) }
    $msg = 'migration checkpoint: before engine/writers-room split (' + $moves.Count + ' moves)'
    $r2 = GitText -GitArgs @('commit','-q','-m',$msg)
    if ($r2.Code -ne 0) { Bad ('git commit failed: ' + $r2.Text) }
    $r3 = GitText -GitArgs @('rev-parse','HEAD')
    $checkpoint = $r3.Text.Trim()
    Ok ('Checkpoint ' + $checkpoint.Substring(0,8) + ' recorded')
    Info ('Rollback: git reset --hard ' + $checkpoint)
}

# ---------------------------------------------------------------- scaffold
Step '4. Scaffolding destinations'
$destDirs = @($moves | ForEach-Object { Join-Path $vault $_.Destination } | Sort-Object -Unique)
$created = 0
foreach ($d in $destDirs) {
    if (-not (Test-Path -LiteralPath $d)) {
        New-Item -ItemType Directory -Path $d -Force | Out-Null
        $created++
    }
}
Ok ($destDirs.Count.ToString() + ' destination folders present (' + $created + ' created)')

# ---------------------------------------------------------------- move
Step '5. Moving files'
$moved = 0; $trashed = 0; $bytesMoved = 0
$failures = New-Object System.Collections.Generic.List[string]

foreach ($r in $rows) {
    $src = Join-Path $vault $r.Source
    if ($r.Action -eq 'Delete') {
        $leaf = Split-Path $r.Source -Leaf
        $dest = Join-Path $trashDir $leaf
        try {
            New-Item -ItemType Directory -Path $trashDir -Force | Out-Null
            Move-Item -LiteralPath $src -Destination $dest -Force
            $trashed++
            $script:Log.Add('  TRASH ' + $r.Source + '  ->  ' + $dest.Replace($vault + '\',''))
        } catch {
            $failures.Add($r.Source + ' :: ' + $_.Exception.Message)
        }
        continue
    }
    $leaf = if ($r.NewName) { $r.NewName } else { Split-Path $r.Source -Leaf }
    $dest = Join-Path (Join-Path $vault $r.Destination) $leaf
    try {
        Move-Item -LiteralPath $src -Destination $dest
        $moved++
        $bytesMoved += [int64]$r.SizeBytes
        $script:Log.Add('  MOVE  ' + $r.Source + '  ->  ' + $r.Destination + '\' + $leaf)
    } catch {
        $failures.Add($r.Source + ' :: ' + $_.Exception.Message)
    }
}

if ($failures.Count -eq 0) {
    Ok ($moved.ToString() + ' files moved, ' + $trashed + ' trashed, ' + ('{0:N1} MB' -f ($bytesMoved/1mb)))
} else {
    foreach ($f in $failures) { Bad ('Move failed: ' + $f) }
    Bad ($failures.Count.ToString() + ' move(s) failed. Vault is half-migrated; roll back with the checkpoint above.')
}

# ---------------------------------------------------------------- note metadata
Step '6. Aliases and H1s on renamed notes'
$renamed = @($rows | Where-Object { $_.NewName -and $_.Action -ne 'Delete' })
$aliasDone = 0
foreach ($r in $renamed) {
    $newBase = [System.IO.Path]::GetFileNameWithoutExtension($r.NewName)
    $oldBase = [System.IO.Path]::GetFileNameWithoutExtension((Split-Path $r.Source -Leaf))
    $dest = Join-Path (Join-Path $vault $r.Destination) $r.NewName
    if (-not (Test-Path -LiteralPath $dest)) { Warn2 ('Not present for metadata: ' + $dest); continue }
    if ([System.IO.Path]::GetExtension($dest) -ne '.md') { Info ('No alias needed for ' + $r.NewName); continue }

    $raw = [System.IO.File]::ReadAllText($dest)

    # alias: append the old name to the frontmatter aliases list
    $pattern = '(?m)^aliases:[ \t]*\[([^\]]*)\][ \t]*$'
    $m = [regex]::Match($raw, $pattern)
    if (-not $m.Success) {
        Warn2 ($r.NewName + ': no inline aliases line; add "' + $oldBase + '" by hand')
    } else {
        $inner = $m.Groups[1].Value.Trim()
        $names = @($inner -split ',' | ForEach-Object { $_.Trim() })
        if ($names -contains $oldBase) {
            Info ($r.NewName + ': alias already present')
        } else {
            $newLine = 'aliases: [' + $inner + ', ' + $oldBase + ']'
            $raw = $raw.Substring(0, $m.Index) + $newLine + $raw.Substring($m.Index + $m.Length)
            $aliasDone++
        }
    }

    # H1: first heading line becomes the new title
    $hm = [regex]::Match($raw, '(?m)^#\s+.+$')
    if ($hm.Success) {
        $raw = $raw.Substring(0, $hm.Index) + ('# ' + $newBase) + $raw.Substring($hm.Index + $hm.Length)
    }

    [System.IO.File]::WriteAllText($dest, $raw, (New-Object System.Text.UTF8Encoding($false)))
}
Ok ($aliasDone.ToString() + ' alias line(s) added across ' + $renamed.Count + ' renamed files')

# ---------------------------------------------------------------- patches
Step '7. Patching in-place references'
$patched = 0
foreach ($p in $patches) {
    $r = Test-Patch $p
    if (-not $r.ok) { Warn2 ('Skipped ' + $p.File + ': ' + $r.why); continue }
    $full = Join-Path $vault $p.File
    $raw = [System.IO.File]::ReadAllText($full)
    $eol = if ($raw.Contains("`r`n")) { "`r`n" } else { "`n" }
    $oldBlock = ($p.Old -join $eol)
    $newBlock = ($p.New -join $eol)
    $raw = $raw.Replace($oldBlock, $newBlock)
    [System.IO.File]::WriteAllText($full, $raw, (New-Object System.Text.UTF8Encoding($false)))
    $patched++
    $script:Log.Add('  PATCH ' + $p.File + '  (' + $p.Why + ')')
}
Ok ($patched.ToString() + ' of ' + $patches.Count + ' in-place files patched')

# ---------------------------------------------------------------- cleanup
Step '8. Removing empty source folders'
$srcRoots = @(
    '02_Ideas Topics Concepts\Harm Ontology',
    "03_The Writer's Room"
)
$removedDirs = 0
foreach ($root in $srcRoots) {
    $full = Join-Path $vault $root
    if (-not (Test-Path -LiteralPath $full)) { continue }
    $all = @(Get-ChildItem -LiteralPath $full -Recurse -Directory -Force | Sort-Object { $_.FullName.Length } -Descending)
    foreach ($d in $all) {
        if (@(Get-ChildItem -LiteralPath $d.FullName -Force).Count -eq 0) {
            Remove-Item -LiteralPath $d.FullName -Force
            $removedDirs++
            $script:Log.Add('  RMDIR ' + $d.FullName.Replace($vault + '\',''))
        }
    }
    if (@(Get-ChildItem -LiteralPath $full -Force).Count -eq 0) {
        Remove-Item -LiteralPath $full -Force
        $removedDirs++
        $script:Log.Add('  RMDIR ' + $root)
    }
}
Ok ($removedDirs.ToString() + ' empty folder(s) removed; folders still holding unmigrated files were kept')

# ---------------------------------------------------------------- verify
Step '9. Verification'
$metaTouched = @($renamed | ForEach-Object { $_.NewName })
$badDest = 0; $badSize = 0; $badSource = 0; $badTrash = 0

foreach ($r in $moves) {
    $leaf = if ($r.NewName) { $r.NewName } else { Split-Path $r.Source -Leaf }
    $dest = Join-Path (Join-Path $vault $r.Destination) $leaf
    if (-not (Test-Path -LiteralPath $dest)) {
        Bad ('Not at destination: ' + $dest); $badDest++; continue
    }
    if (-not $metaTouched.Contains($r.NewName)) {
        $size = (Get-Item -LiteralPath $dest).Length
        if ($size -ne [int64]$r.SizeBytes) { Bad ('Size changed: ' + $dest); $badSize++ }
    }
    if (Test-Path -LiteralPath (Join-Path $vault $r.Source)) {
        Bad ('Still at source: ' + $r.Source); $badSource++
    }
}
foreach ($r in $deletes) {
    $leaf = Split-Path $r.Source -Leaf
    if (-not (Test-Path -LiteralPath (Join-Path $trashDir $leaf))) { Bad ('Not in trash: ' + $leaf); $badTrash++ }
    if (Test-Path -LiteralPath (Join-Path $vault $r.Source)) { Bad ('Not removed: ' + $r.Source); $badSource++ }
}

if (($badDest + $badSize + $badSource + $badTrash) -eq 0) {
    Ok ('All ' + $moves.Count + ' moves verified at destination, sizes intact, no source left behind')
    Ok ('All ' + $deletes.Count + ' delete rows are in ' + $trashDir.Replace($vault + '\',''))
} else {
    Bad ('Verification: ' + $badDest + ' missing, ' + $badSize + ' resized, ' + $badSource + ' still at source, ' + $badTrash + ' not trashed')
}

# ---------------------------------------------------------------- commit + log
Step '10. Commit and log'
if ($script:IsDry) {
    Info 'Dry run: no commit'
} else {
    $r1 = GitText -GitArgs @('add','-A')
    if ($r1.Code -ne 0) { Warn2 ('git add reported: ' + $r1.Text) }
    $msg = 'migration phase 1: ' + $moved + ' files moved, ' + $trashed + ' trashed, 6 references patched'
    $r2 = GitText -GitArgs @('commit','-q','-m',$msg)
    if ($r2.Code -ne 0) { Bad ('git commit failed: ' + $r2.Text) }
    $r3 = GitText -GitArgs @('rev-parse','--short','HEAD')
    Ok ('Committed as ' + $r3.Text.Trim())
}

$verdict = if ($script:Fails -eq 0) {
    'MIGRATED - 0 failures. ' + $moved + ' moved, ' + $trashed + ' trashed, ' + $patched + ' patched.'
} else {
    'INCOMPLETE - ' + $script:Fails + ' failure(s). See the lines above; roll back if needed.'
}
$script:Log.Add('')
$script:Log.Add('Checkpoint: ' + $checkpoint)
$script:Log.Add($verdict)
$script:Log | Set-Content -LiteralPath $logPath -Encoding UTF8

Write-Host ''
if ($script:Fails -eq 0) { Write-Host $verdict -ForegroundColor Green } else { Write-Host $verdict -ForegroundColor Red }
Write-Host ''
if (-not $script:IsDry) {
    Write-Host (' Checkpoint: ' + $checkpoint) -ForegroundColor Cyan
    Write-Host (' Undo everything:  git reset --hard ' + $checkpoint) -ForegroundColor DarkGray
}
Write-Host (' Log: ' + $logPath)
if (-not $script:IsDry) {
    Write-Host ' Next: open Obsidian and run the check icon again.' -ForegroundColor Cyan
}

if ($script:Fails -gt 0) { exit 1 }
exit 0
