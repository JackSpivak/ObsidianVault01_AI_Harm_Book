<#
  VAULT MIGRATION - PASS 3a (BOOK DEVELOPMENT IDEAS)

  Executes _Migration_Manifest_Pass3a.csv: 22 moves.
    20 files -> 02_Book_Development\Book Ideas
     2 files (BK-010, BK-011) -> 01_Harm_Ontology_Engine\Ontology Ideas
  Not included: the rest of 02_Ideas Topics Concepts (pass 3b and later).

  Same discipline as passes 1 and 2: preflight first, Obsidian closed,
  checkpoint commit, move, patch, verify, commit, log. Nothing moves unless
  every preflight passes.

  Rollback: git reset --hard <checkpoint hash> (printed and logged).
  Do not double-click this .ps1; use the .cmd.
  Use -DryRun to run the preflight only (touches nothing).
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

function GitText {
    param([string[]]$GitArgs)
    $prev = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try { $out = & git @GitArgs 2>&1; $code = $LASTEXITCODE }
    finally { $ErrorActionPreference = $prev }
    [pscustomobject]@{ Code = $code; Text = ((@($out | ForEach-Object { "$_" }) -join "`n").Trim()) }
}

$logPath = Join-Path $vault '_Migration_Execution_Log_Pass3a.txt'

try { Clear-Host } catch { }
foreach ($b in @(
    '=============================================',
    ' VAULT MIGRATION - PASS 3a (BOOK IDEAS)',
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

$manifest = Join-Path $vault '_Migration_Manifest_Pass3a.csv'
$rows = @(); $moves = @()
if (-not (Test-Path -LiteralPath $manifest)) {
    Bad 'No _Migration_Manifest_Pass3a.csv.'
} else {
    $rows  = @(Import-Csv -LiteralPath $manifest)
    $moves = @($rows | Where-Object { $_.Action -eq 'Move' })
    $toBook = @($moves | Where-Object { $_.Destination -eq '02_Book_Development\Book Ideas' })
    $toOnt  = @($moves | Where-Object { $_.Destination -eq '01_Harm_Ontology_Engine\Ontology Ideas' })
    if ($rows.Count -eq 22 -and $moves.Count -eq 22 -and $toBook.Count -eq 20 -and $toOnt.Count -eq 2) {
        Ok 'Pass 3a manifest: 22 moves (20 to Book Ideas, 2 to Ontology Ideas)'
    } else {
        Bad ('Manifest is ' + $rows.Count + ' rows (' + $toBook.Count + ' book / ' + $toOnt.Count + ' ontology); approved was 22 (20 / 2).')
    }
    $unapproved = @($rows | Where-Object { $_.Status -ne 'Approved' })
    if ($unapproved.Count -eq 0) { Ok 'Every manifest row is Approved' }
    else { Bad ($unapproved.Count.ToString() + ' manifest row(s) are not marked Approved') }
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

    # The source folder must hold exactly the manifest files, nothing else.
    $srcDir = Join-Path $vault '02_Ideas Topics Concepts\Book Development'
    $onDisk = @(Get-ChildItem -LiteralPath $srcDir -Recurse -File -Force)
    if ($onDisk.Count -eq $moves.Count) { Ok ('Source folder holds exactly ' + $onDisk.Count + ' files, all in the manifest') }
    else { Bad ('Source folder holds ' + $onDisk.Count + ' files but the manifest has ' + $moves.Count + '. Regenerate and re-approve.') }
}

# ---- in-place patches -------------------------------------------------------
# One exact line each; must match exactly once. Chat transcripts under
# copilot\copilot-conversations are history and are NOT patched.
$patches = @(
    @{ File = '00_Claude_Admin\_Master Bookmark Index.md';
       Old  = 'Pages live in `02_Ideas Topics Concepts/Book Development/`.';
       New  = 'Pages live in `02_Book_Development/Book Ideas/` (BK-010 and BK-011 in `01_Harm_Ontology_Engine/Ontology Ideas/`).';
       Why  = 'master index: where BK pages live' }
)
function Test-Patch {
    param([hashtable]$P)
    $full = Join-Path $vault $P.File
    if (-not (Test-Path -LiteralPath $full)) { return @{ ok = $false; why = 'file missing' } }
    $raw = [System.IO.File]::ReadAllText($full)
    $expect = if ($P.ContainsKey('Expect')) { [int]$P.Expect } else { 1 }
    $n = ([regex]::Matches($raw, [regex]::Escape($P.Old))).Count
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

if ($script:IsDry) {
    Step 'Dry run complete'
    Write-Host 'Preflight passed. Nothing was touched.' -ForegroundColor Green
    $script:Log | Set-Content -LiteralPath $logPath -Encoding UTF8
    exit 0
}

# ---------------------------------------------------------------- countdown
Write-Host ''
for ($i = 10; $i -ge 1; $i--) {
    Write-Host ("`r  Starting in {0,2}s   (Ctrl+C to cancel)  " -f $i) -NoNewline -ForegroundColor Yellow
    Start-Sleep -Seconds 1
}
Write-Host "`r  Starting now.                                   " -ForegroundColor Yellow

# ---------------------------------------------------------------- close Obsidian
Step '2. Closing Obsidian'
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
if ($script:Fails -gt 0) { $script:Log | Set-Content -LiteralPath $logPath -Encoding UTF8; exit 1 }

# ---------------------------------------------------------------- checkpoint
Step '3. Checkpoint commit'
$a = GitText -GitArgs @('add','-A')
if ($a.Code -ne 0) { Warn2 ('git add: ' + $a.Text) }
$c = GitText -GitArgs @('commit','-q','-m','migration pass 3a checkpoint: before book-ideas moves (22 moves)')
$checkpoint = (GitText -GitArgs @('rev-parse','HEAD')).Text.Trim()
Ok ('Checkpoint ' + $checkpoint.Substring(0,8) + ' recorded')
Info ('Rollback: git reset --hard ' + $checkpoint)

# ---------------------------------------------------------------- scaffold
Step '4. Scaffolding destinations'
$destDirs = @($moves | ForEach-Object { Join-Path $vault $_.Destination } | Sort-Object -Unique)
$made = 0
foreach ($d in $destDirs) { if (-not (Test-Path -LiteralPath $d)) { New-Item -ItemType Directory -Path $d -Force | Out-Null; $made++ } }
Ok ($destDirs.Count.ToString() + ' destination folders present (' + $made + ' created)')

# ---------------------------------------------------------------- move
Step '5. Moving files'
$moved = 0; $bytes = 0
$failures = New-Object System.Collections.Generic.List[string]
foreach ($r in $moves) {
    $src = Join-Path $vault $r.Source
    try {
        $leaf = if ($r.NewName) { $r.NewName } else { Split-Path $r.Source -Leaf }
        $dest = Join-Path (Join-Path $vault $r.Destination) $leaf
        Move-Item -LiteralPath $src -Destination $dest
        $moved++; $bytes += [int64]$r.SizeBytes
        $script:Log.Add('  MOVE  ' + $r.Source + '  ->  ' + $r.Destination + '\' + $leaf)
    } catch { $failures.Add($r.Source + ' :: ' + $_.Exception.Message) }
}
if ($failures.Count -eq 0) { Ok ($moved.ToString() + ' files moved, ' + ('{0:N2} MB' -f ($bytes/1mb))) }
else {
    foreach ($f in $failures) { Bad ('Move failed: ' + $f) }
    Bad ($failures.Count.ToString() + ' move(s) failed. Roll back with the checkpoint above.')
}

# ---------------------------------------------------------------- patches
Step '6. Patching in-place references'
$patched = 0
foreach ($p in $patches) {
    $r = Test-Patch $p
    if (-not $r.ok) { Bad ('Patch not applied to ' + $p.File + ': ' + $r.why); continue }
    $full = Join-Path $vault $p.File
    $raw = [System.IO.File]::ReadAllText($full)
    $raw = $raw.Replace($p.Old, $p.New)
    [System.IO.File]::WriteAllText($full, $raw, (New-Object System.Text.UTF8Encoding($false)))
    $patched++
    $script:Log.Add('  PATCH ' + $p.File + '  (' + $p.Why + ')')
}
Ok ($patched.ToString() + ' of ' + $patches.Count + ' in-place files patched')

# ---------------------------------------------------------------- cleanup
Step '7. Removing the empty source folder'
$srcDir = Join-Path $vault '02_Ideas Topics Concepts\Book Development'
if (Test-Path -LiteralPath $srcDir) {
    if (@(Get-ChildItem -LiteralPath $srcDir -Force).Count -eq 0) { Remove-Item -LiteralPath $srcDir -Force; Ok 'Removed 02_Ideas Topics Concepts\Book Development' }
    else { Warn2 'Kept Book Development: it still holds files' }
}

# ---------------------------------------------------------------- verify
Step '8. Verification'
$bad = 0
foreach ($r in $moves) {
    $leaf = if ($r.NewName) { $r.NewName } else { Split-Path $r.Source -Leaf }
    $dest = Join-Path (Join-Path $vault $r.Destination) $leaf
    if (-not (Test-Path -LiteralPath $dest)) { Bad ('Not at destination: ' + $dest); $bad++ }
    elseif ((Get-Item -LiteralPath $dest).Length -ne [int64]$r.SizeBytes) { Bad ('Size changed: ' + $dest); $bad++ }
    if (Test-Path -LiteralPath (Join-Path $vault $r.Source)) { Bad ('Still at source: ' + $r.Source); $bad++ }
}
if ($bad -eq 0) { Ok ('All ' + $moves.Count + ' moves verified; no source left behind') }

# ---------------------------------------------------------------- commit + log
Step '9. Commit and log'
$a = GitText -GitArgs @('add','-A')
if ($a.Code -ne 0) { Warn2 ('git add: ' + $a.Text) }
$c = GitText -GitArgs @('commit','-q','-m',('migration pass 3a: ' + $moved + ' book-idea files moved, ' + $patched + ' references patched'))
if ($c.Code -ne 0) { Bad ('git commit failed: ' + $c.Text) }
Ok ('Committed as ' + (GitText -GitArgs @('rev-parse','--short','HEAD')).Text)

$verdict = if ($script:Fails -eq 0) { 'MIGRATED - 0 failures. ' + $moved + ' moved, ' + $patched + ' patched.' }
           else { 'INCOMPLETE - ' + $script:Fails + ' failure(s). See above; roll back if needed.' }
$script:Log.Add(''); $script:Log.Add('Checkpoint: ' + $checkpoint); $script:Log.Add($verdict)
$script:Log | Set-Content -LiteralPath $logPath -Encoding UTF8

Write-Host ''
if ($script:Fails -eq 0) { Write-Host $verdict -ForegroundColor Green } else { Write-Host $verdict -ForegroundColor Red }
Write-Host (' Checkpoint: ' + $checkpoint) -ForegroundColor Cyan
Write-Host (' Undo everything:  git reset --hard ' + $checkpoint) -ForegroundColor DarkGray
Write-Host (' Log: ' + $logPath)
if ($script:Fails -gt 0) { exit 1 }
exit 0
