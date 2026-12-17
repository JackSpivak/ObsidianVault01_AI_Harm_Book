<#
.SYNOPSIS
    Computes the v5.1 lexical flags (setback_present, value_present, remedy_marker) and the mechanical
    clause_function for each inventory row. Single source of the lexicon for SKILL 2b / module 02a.
.DESCRIPTION
    Reads the v5.1 rows from a ledger (or a bare JSON array of rows) and writes the flags back.
    The lexicon below is the authority; SKILL 2b names this script as the source of the term lists.
    Matching is case-insensitive whole-word-prefix matching on the excerpt (or the note when the excerpt
    is empty). Rows whose clause_function trigger applies (setback AND remedy) get clause_function = $null; the LLM
    judgement (module 02a Step 3) fills it.
.PARAMETER InPath
    Path to a ledger JSON (object with raw_inventory) or a JSON array of inventory rows.
.PARAMETER OutPath
    Where to write the result (same shape as input). Must not be the vault ledger unless intended.
.EXAMPLE
    powershell -NoProfile -ExecutionPolicy Bypass -File classify-lexical-flags.ps1 in.json out.json
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory=$true, Position=0)][string]$InPath,
  [Parameter(Mandatory=$true, Position=1)][string]$OutPath
)
$ErrorActionPreference = 'Stop'

# ---- Lexicon (SKILL 2b is the definition; these are the term lists) ----
$SetbackTerms = @('destroy','damage','loss','losses','mortality','injur','displac','impair','diminish','deprive','disrupt','set back','harm','undermine','exposure','vulnerab','die','death','kill','ruin')
$ValueTerms   = @('lives','life','health','livelihood','asset','service','development','well-being','wellbeing','property','economic','social','heritage','capacity','infrastructure','education','school','hospital')
$RemedyTerms  = @('reduc','prevent','avoid','protect','build','increas','aim','target','strengthen','ensur','enhanc','invest','promot')

function Test-Terms([string]$text,[string[]]$terms){
  foreach($t in $terms){ if($text -match ('(?i)\b' + [regex]::Escape($t))){ return $true } }
  return $false
}

$raw = [System.IO.File]::ReadAllText($InPath) | ConvertFrom-Json
$isLedger = ($raw.PSObject.Properties.Name -contains 'raw_inventory')
$rows = if($isLedger){ @($raw.raw_inventory) } else { @($raw) }

$out = New-Object System.Collections.Generic.List[object]
foreach($r in $rows){
  if([string]$r.scan_schema_version -ne 'v5.1'){ $out.Add($r); continue }
  $text = [string]$r.excerpt_or_passage_pointer
  if([string]::IsNullOrWhiteSpace($text)){ $text = [string]$r.note }
  $s = Test-Terms $text $SetbackTerms
  $v = Test-Terms $text $ValueTerms
  $m = Test-Terms $text $RemedyTerms
  $r | Add-Member -NotePropertyName setback_present -NotePropertyValue ($(if($s){'yes'}else{'no'})) -Force
  $r | Add-Member -NotePropertyName value_present   -NotePropertyValue ($(if($v){'yes'}else{'no'})) -Force
  $r | Add-Member -NotePropertyName remedy_marker   -NotePropertyValue ($(if($m){'yes'}else{'no'})) -Force
  if($s -and $m){
    # clause_function trigger: judged by module 02a Step 3 (subagent). Left null here.
    $r | Add-Member -NotePropertyName clause_function -NotePropertyValue $null -Force
  } elseif($s){
    $r | Add-Member -NotePropertyName clause_function -NotePropertyValue 'harm_occurring' -Force
  } else {
    $r | Add-Member -NotePropertyName clause_function -NotePropertyValue 'no_harm_claim' -Force
  }
  $out.Add($r)
}

if($isLedger){ $raw.raw_inventory = @($out); $raw | ConvertTo-Json -Depth 60 | Set-Content -LiteralPath $OutPath -Encoding UTF8 }
else { $out | ConvertTo-Json -Depth 20 | Set-Content -LiteralPath $OutPath -Encoding UTF8 }

$trig = @($out | Where-Object { $_.setback_present -eq 'yes' -and $_.remedy_marker -eq 'yes' }).Count
Write-Output ("classify-lexical-flags: rows={0}; clause_function-trigger rows={1}; written {2}" -f $out.Count,$trig,$OutPath)
